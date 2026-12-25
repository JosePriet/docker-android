"""MOV1: judge the collected evidence. `python3 -I tests/mov1/check.py OUT` writes OUT/mov1_checks.txt (PASS/MISS lines).

Pictures: every recording is compared with the movie itself, frame by frame, so a still, a slide or a black surface does
not count as playback. Text: the UI tree sampled on the device. Sound: the media services' own dumps.
"""
import re
import subprocess
import sys
from pathlib import Path

import cv2
import numpy as np

PRE = ["Distress call detected", "AMBUSH", "Corvette exiting warp"]
REC = [("Hull breach", "Reaver reinforcements"), "The Corsair is lost", "Escape pod", "Genesis Salvage recovered",
       "Demoted", "Savings seized", "Back to your first ship"]
MOVIES = {"prelude": ("prologue_prelude.mp4", 13.5, PRE), "recovery": ("genesis_recovery.mp4", 22.0, REC)}
FPS, TW, TH = 4, 160, 90
out = Path(sys.argv[1])
results = []


def check(name, ok, detail):
    results.append("%s %s: %s" % ("PASS" if ok else "MISS", name, detail))


def text(name):
    p = out / name
    return p.read_text(errors="replace").replace("\r", "") if p.is_file() else ""


def frames(path, crop=None):
    """4 fps grey frames; crop = VideoView box as fractions of the screen."""
    if not Path(path).is_file():
        return np.zeros((0, TH, TW), np.float32)
    vf = "fps=%d" % FPS
    if crop:
        x0, y0, x1, y1 = crop
        vf += ",crop=iw*%f:ih*%f:iw*%f:ih*%f" % (x1 - x0, y1 - y0, x0, y0)
    raw = subprocess.run(["ffmpeg", "-v", "error", "-i", str(path), "-an", "-vf", vf + ",scale=%d:%d,format=gray" % (TW, TH),
                          "-f", "rawvideo", "-"], capture_output=True).stdout
    n = len(raw) // (TW * TH)
    return np.frombuffer(raw[:n * TW * TH], np.uint8).reshape(n, TH, TW).astype(np.float32)


def norm(f):
    f = f[:, 14:66, 8:134]   # clear of Skip (top right) and the caption (bottom)
    f = f.reshape(len(f), -1)
    f = f - f.mean(1, keepdims=True)
    return f / (np.linalg.norm(f, axis=1, keepdims=True) + 1e-3)


def match(rec, movie):
    """(seconds of the movie seen on screen, span first..last, share of steps in order)."""
    if not len(rec) or not len(movie):
        return 0, None, 0.
    c = norm(rec) @ norm(movie).T
    hit = [(i, int(r.argmax())) for i, r in enumerate(c) if r.max() > .93]
    if len(hit) < 4:
        return len({j // FPS for _, j in hit}), None, 0.
    steps = [b[1] - a[1] for a, b in zip(hit, hit[1:])]
    order = sum(s >= -1 for s in steps) / len(steps)
    return len({j // FPS for _, j in hit}), (hit[0][1] / FPS, hit[-1][1] / FPS), order


def marks():
    m = {}
    for line in text("mov1_marks.txt").splitlines():
        t, _, name = line.partition(" ")
        try:
            m[name] = float(t)
        except ValueError:
            pass
    return m


def when(m, prefix):
    return next((t for k, t in m.items() if k.startswith(prefix)), None)


def samples(tag):
    """UI samples: (time, xml)."""
    res = []
    for line in text("mov1/ui_%s.idx" % tag).splitlines():
        p = line.split()
        if len(p) == 4 and p[3] == "ok":
            res.append((float(p[1]), text("mov1/" + p[2])))
    return res


def media(tag):
    """Media samples: (time, lines)."""
    res = []
    for block in re.split(r"^T ", text("mov1/media_%s.txt" % tag), flags=re.M)[1:]:
        lines = block.splitlines()
        res.append((float(lines[0].split()[0]), lines))
    return res


def playing(lines):
    return any(l.startswith("MP ") and "mission-" in l for l in lines)


def video_box(xmls):
    for x in xmls:
        m = re.search(r'class="android\.widget\.VideoView"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', x)
        r = (list(re.finditer(r"(\d{3,4})x(\d{3,4})", text("mov1_size.txt"))) or [None])[-1]   # the whole screen: the dialog leaves out the navigation bar
        if m and r:
            h, w = sorted(map(int, r.groups()))
            a = list(map(int, m.groups()))
            return a[0] / w, a[1] / h, a[2] / w, a[3] / h
    return None


def seen(xmls, lines):
    got = []
    for i, want in enumerate(lines):
        want = (want,) if isinstance(want, str) else want
        if any(w in x for w in want for x in xmls):
            got.append(i)
    return got


def full(m):
    box = None
    for part, (name, dur, lines) in MOVIES.items():
        tag = "full_" + part
        s = [x for _, x in samples(tag)]
        movie_xml = [x for x in s if "android.widget.VideoView" in x]
        box = video_box(movie_xml) or box
        sec, span, order = match(frames(out / "mov1" / ("rec_%s.mp4" % tag), box or (.0789, 0, .9211, 1)), frames(out / "movies" / name))
        check(part + " movie on screen", sec >= dur * .8 and span and span[0] <= 2 and span[1] >= dur - 1.5 and order >= .9,
              "%d of %.1f s matched, span %s, in order %.0f%%, box %s" % (sec, dur, span, order * 100, box))
        cap = seen(movie_xml, lines)
        check(part + " captions over the movie", len(cap) >= (2 if part == "prelude" else 4), "lines %s of %d" % ([i + 1 for i in cap], len(lines)))
        check(part + " Skip button over the movie", any('text="Skip"' in x for x in movie_xml), "%d trees with the movie" % len(movie_xml))
        md = media(tag)
        on = [(t, l) for t, l in md if playing(l)]
        body = "\n".join("\n".join(l) for _, l in on)
        # the movie's own player (VideoView = CONTENT_TYPE_MOVIE) counted as an active sound source, and an AAC track decoded
        loud = sum(any("android.media.MediaPlayer" in y and "state:started" in y and "CONTENT_TYPE_MOVIE" in y for y in l) for _, l in on)
        aac = re.search(r"mediaplayer\.audio\.mime=audio/mp4a-latm[^}]*durationMs=%d\d\d[^}]*video/avc" % dur, text("mov1_metrics_full.txt"))
        f = re.findall(r"numFramesTotal\((\d+)\), numFramesDropped\((\d+)\)", body)
        check(part + " sound track open", loud >= 3 and aac, "started in %d of %d samples, AAC decoded: %s; video frames (total, dropped) %s" % (loud, len(on), bool(aac), f[-1:]))
        gone = [t for t, l in md if on and t > on[-1][0]]
        left = any(l.startswith("CACHE ") for l in (md[-1][1] if md else ["CACHE none"]))
        check(part + " player released", bool(gone) and not left, "%d samples after the last use, copy left in cache: %s" % (len(gone), left))
    a, b = when(m, "full begin"), when(m, "full fight")
    check("fight starts after the prelude", a and b and 12 <= b - a <= 40, "%s s after Begin" % (a and b and round(b - a, 1)))
    a, b = when(m, "full lost"), when(m, "full restarted")
    check("game restarts by itself after the loss", a and b and not when(m, "full no restart"), "%s s" % (a and b and round(b - a, 1)))


def after(tag, m):
    x = text("ui_%s_after.xml" % tag)
    ok = "<hierarchy" in x and 'package="fr.testudo.spacecorsair"' in x and 'text="Skip"' not in x and "VideoView" not in x
    block = text("mov1_state.txt").partition("== %s after" % tag)[2].partition("== ")[0]
    pid = re.search(r"^pid (\d+)", block, re.M)
    check(tag + " flight after the rescue", ok and when(m, tag + " restarted") and "spacecorsair" in block and pid and when(m, tag + " end"),
          "pid %s, texts %s" % (pid and pid[1], re.findall(r'text="([^"]+)"', x)[:4]))


def skip(m):
    for part, dur, tap, start in (("prelude", 13.5, "skip tap1", "skip begin"), ("recovery", 22.0, "skip tap2", "skip restarted")):
        md, t = media("skip_" + part), when(m, tap)
        on = [x for x, l in md if playing(l)]
        s = when(m, start)
        good = t and s and on and on[0] < t and on[-1] - t < 2.5 and any(x > on[-1] for x, _ in md) and t - s < dur
        check("Skip ends the " + part, good, "tap %s s in, movie open until %s s after the tap" % (t and s and round(t - s, 1), t and on and round(on[-1] - t, 1)))
    a, b = when(m, "skip begin"), when(m, "skip fight")
    check("fight starts after Skip", a and b and b - a < 13, "%s s after Begin" % (a and b and round(b - a, 1)))


def slides(m):
    for part, (name, dur, lines) in MOVIES.items():
        tag = "slides_" + part
        s = [x for _, x in samples(tag)]
        cap = seen([x for x in s if 'text="Skip"' in x], lines)
        md = media(tag)
        none = md and not any(playing(l) or any(y.startswith("CACHE ") for y in l) for _, l in md) and not any("VideoView" in x for x in s)
        check("no pack: %s slides with captions" % part, len(cap) >= (2 if part == "prelude" else 4) and none, "lines %s, no movie opened: %s" % ([i + 1 for i in cap], bool(none)))
        sec, _, _ = match(frames(out / "mov1" / ("rec_%s.mp4" % tag), (.0789, 0, .9211, 1)), frames(out / "movies" / name))
        check("no pack: %s picture is not the movie" % part, md and sec <= 2, "%d s matched" % sec)
    a, b = when(m, "slides begin"), when(m, "slides fight")
    check("no pack: fight starts after the slides", a and b and 12 <= b - a <= 40, "%s s after Begin" % (a and b and round(b - a, 1)))


def covers():
    seen_, info = 0, []
    arts = {p.stem: cv2.imread(str(p), 0) for p in (Path(__file__).parent / "covers").glob("*.webp")}
    for k in (1, 2):
        x = text("ui_covers_%d.xml" % k)
        shot = next(iter(out.glob("*_covers_%d.png" % k)), None)
        im = cv2.imread(str(shot), 0) if shot else None
        if im is None:
            info.append("no shot %d" % k)
            continue
        h, w = im.shape
        side = min(h, w // 2)
        cx = w * 3 // 4
        right = cv2.resize(im[(h - side) // 2:(h + side) // 2, cx - side // 2:cx + side // 2], (128, 128), interpolation=cv2.INTER_AREA)[:, 24:].astype(np.float32)
        best = max((float(np.corrcoef(right.ravel(), cv2.resize(a, (128, 128), interpolation=cv2.INTER_AREA)[:, 24:].astype(np.float32).ravel())[0, 1]), n) for n, a in arts.items())
        ok = best[0] > .9 and "2.5D" in x
        seen_ += ok
        info.append("%s %.3f" % (best[1], best[0]))
    check("angle images in Change cover", seen_ == 2 and len({i.split()[0] for i in info}) == 2, ", ".join(info))


def main():
    m = marks()
    full(m)
    after("full", m)
    skip(m)
    after("skip", m)
    slides(m)
    after("slides", m)
    covers()
    log = text("logcat_live.txt") + text("crash.txt")
    bad = re.findall(r"FATAL EXCEPTION.*|Fatal signal.*|ANR in fr\.testudo.*", log)
    check("no crash or ANR", len(log) > 10000 and not bad, bad[0] if bad else "%d log lines" % log.count("\n"))
    flags = [f for f in text("flags.txt").split() if f.startswith("corsair_")]
    check("no test flag left", "mov" in text("flags.txt") and not flags, str(flags))
    (out / "mov1_checks.txt").write_text("\n".join(results) + "\n")
    print("\n".join(results))


main()
