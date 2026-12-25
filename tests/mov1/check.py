"""MOV1: judge the collected evidence. `python3 -I tests/mov1/check.py OUT` writes OUT/mov1_checks.txt (PASS/MISS lines).

Pictures: timed screens are compared with the frames of the movie itself, so a still, a slide or a black surface does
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
ENDS = {"prelude": [4.5, 9, 13.5], "recovery": [2.5, 5.5, 8, 11.5, 14.5, 18, 22]}   # ModBriefing's shot times
FPS, TW, TH = 12, 160, 90
HERE = Path(__file__).resolve().parent
out = Path(sys.argv[1])
results = []


def check(name, ok, detail):
    results.append("%s %s: %s" % ("PASS" if ok else "MISS", name, detail))


def note(name, detail):
    """Reported, not judged."""
    results.append("NOTE %s: %s" % (name, detail))


def text(name):
    p = out / name
    return p.read_text(errors="replace").replace("\r", "") if p.is_file() else ""


def movie_frames(name):
    raw = subprocess.run(["ffmpeg", "-v", "error", "-i", str(out / "movies" / name), "-an", "-vf",
                          "fps=%d,scale=%d:%d,format=gray" % (FPS, TW, TH), "-f", "rawvideo", "-"], capture_output=True).stdout
    n = len(raw) // (TW * TH)
    return np.frombuffer(raw[:n * TW * TH], np.uint8).reshape(n, TH, TW).astype(np.float32)


# Small texts of the game at the size MOV1 runs in (1140x540): crops of the v50 run, place of the top left corner.
LABELS = {"boss100": (708, 102), "bounty": (293, 200), "bay": (908, 216), "tutorial": (920, 216), "skip": (970, 22),
          "pre1": (292, 496), "pre2": (207, 496), "pre3": (292, 496), "rec1": (469, 496), "rec2": (339, 496), "rec3": (385, 496),
          "rec4": (321, 496), "rec5": (352, 496), "rec6": (357, 496), "rec7": (354, 496)}


def ink(im, name):
    """The colour of a text alone, so the background does not matter: green sector name, gold Skip, bright caption."""
    b, g, r = [c.astype(np.float32) for c in cv2.split(im)]
    f = g - np.maximum(r, b) if name in ("bay", "tutorial") else np.minimum(r, g) - b if name in ("skip", "bounty") else r - b if name == "boss100" else np.maximum(r, g)
    return np.maximum(f, 0)


def label(im, name, _t={}):
    """How well a text shows at its place, 0..1."""
    if name not in _t:
        _t[name] = ink(cv2.imread(str(HERE / "text" / (name + ".webp"))), name)
    t, (x, y) = _t[name], LABELS[name]
    right = 70 if name in ("bay", "tutorial") else 5   # after Home the radar's label can stand up to 60 px to the right
    a = ink(im[y - 4:y + t.shape[0] + 4, x - 5:x + t.shape[1] + right], name)
    if a.max() < 40:
        return 0.
    return float(cv2.matchTemplate(a, t, cv2.TM_CCOEFF_NORMED).max())


def caption(im, part):
    """Index of the caption line on a picture, or None."""
    k = [label(im, part[:3] + str(i + 1)) for i in range(len(ENDS[part]))]
    return int(np.argmax(k)) if max(k) > .85 else None


def white(im):
    """Share of the picture that is (nearly) white, without the middle: the game's "Slow frames" window is white."""
    w = im.min(2) > 235
    w[w.shape[0] * 17 // 100:w.shape[0] * 83 // 100, w.shape[1] * 17 // 100:w.shape[1] * 78 // 100] = False
    return float(w.mean())


def kind(im):
    if white(im) > .1:
        return "WHITE"
    if im.shape[:2] != (540, 1140):
        return "other"
    if (im[200:440, 470:660].min(2) > 235).mean() > .5:
        return "page"    # the game's "Slow frames" window over the fight
    if label(im, "skip") > .8:
        return "movie"
    t, b = label(im, "tutorial"), label(im, "bay")
    if max(t, b) > .6:
        return "TUTORIAL" if t > b else "fight"
    return "dark" if im[:, :1070].mean() < 14 else "page"   # without the navigation bar; the empty launch page is 0x050b16


def runs_of(frames):
    """[(time, kind)] -> [(kind, first time, last time, pictures)]"""
    res = []
    for t, k in frames:
        if res and res[-1][0] == k:
            res[-1][2] = t
            res[-1][3] += 1
        else:
            res.append([k, t, t, 1])
    return res


def fought(r):
    """The runs end in the fight; the game's own "Slow frames" window (a page) may stand over it."""
    k = [x[0] for x in r]
    return "fight" in k[-1:] or k[-2:] == ["fight", "page"]


def recording(tag):
    """Every frame of a screen recording: (seconds, picture). The recorder writes a frame whenever the screen changes."""
    v = cv2.VideoCapture(str(out / "mov1" / ("rec_%s.mp4" % tag)))
    while True:
        ok, im = v.read()
        if not ok:
            return
        yield v.get(cv2.CAP_PROP_POS_MSEC) / 1000, im


def pictures(tag):
    """The raw screencaps of a part (header: width, height, format, colour space): (time, picture). The raws are
    replaced by JPEGs."""
    for line in text("mov1/shots_%s.idx" % tag).splitlines():
        t, name = line.split()
        raw, jpg = out / "mov1" / name, (out / "mov1" / name).with_suffix(".jpg")
        if raw.is_file():
            b = raw.read_bytes()
            w, h = np.frombuffer(b[:8], np.uint32)
            if len(b) < 16 + w * h * 4:
                continue
            im = cv2.cvtColor(np.frombuffer(b[-int(w * h * 4):], np.uint8).reshape(h, w, 4), cv2.COLOR_RGBA2BGR)
            cv2.imwrite(str(jpg), im, [cv2.IMWRITE_JPEG_QUALITY, 92])
            raw.unlink()
        elif jpg.is_file():
            im = cv2.imread(str(jpg))
        else:
            continue
        yield float(t), im


def screens(tag, box):
    """Times and grey VideoView crops of the screencaps of a part."""
    ts, fr = [], []
    for t, im in pictures(tag):
        h, w = im.shape[:2]
        x0, y0, x1, y1 = box
        crop = cv2.cvtColor(im[round(y0 * h):round(y1 * h), round(x0 * w):round(x1 * w)], cv2.COLOR_BGR2GRAY)
        ts.append(t)
        fr.append(cv2.resize(crop, (TW, TH), interpolation=cv2.INTER_AREA).astype(np.float32))
    return ts, np.array(fr, np.float32).reshape(-1, TH, TW)


def norm(f):
    f = np.array([cv2.GaussianBlur(x, (0, 0), 1.5) for x in f], np.float32)   # thin console lines differ with the scaler
    f = f[:, 14:66, 8:134]   # clear of Skip (top right) and the caption (bottom)
    f = f.reshape(len(f), -1)
    f = f - f.mean(1, keepdims=True)
    return f / (np.linalg.norm(f, axis=1, keepdims=True) + 1e-3)


def hits(tag, box, name):
    """[(time, movie second)] of the screens that show the movie."""
    ts, rec = screens(tag, box)
    movie = movie_frames(name)
    if not len(rec) or not len(movie):
        return []
    c = norm(rec) @ norm(movie).T
    return [(t, int(r.argmax()) / FPS) for t, r in zip(ts, c) if r.max() > .93]


def match(tag, box, name):
    """Screens that show the movie: count, first and last movie second, share in order, movie seconds per real second."""
    hit = hits(tag, box, name)
    if len(hit) < 4:
        return len(hit), None, 0., 0.
    steps = [b[1] - a[1] for a, b in zip(hit, hit[1:])]
    rate = (hit[-1][1] - hit[0][1]) / (hit[-1][0] - hit[0][0])
    return len(hit), (round(hit[0][1], 1), round(hit[-1][1], 1)), sum(s >= -.3 for s in steps) / len(steps), rate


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
    """The movie view (a VideoView in v50, a plain 16:9 view of its own in v51) as shares of the screen."""
    for x in xmls:
        m = next((m for m in re.finditer(r'class="android\.(?:view\.\w+|widget\.VideoView)"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', x)
                  if int(m[4]) - int(m[2]) > 300 and abs((int(m[3]) - int(m[1])) / (int(m[4]) - int(m[2])) - 16 / 9) < .02), None)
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


def captions(tags, box, part, slack=.7):
    """Lines seen over the movie, pictures whose line does not belong to their movie second (SLACK s of play), pictures."""
    cap, off, n = set(), [], 0
    for tag in tags:
        at = dict(hits(tag, box or (.05, 0, .9, 1), MOVIES[part][0]))
        for t, im in pictures(tag):
            if t not in at:
                continue
            i, s = caption(im, part), at[t]
            n += 1
            cap |= {i} - {None}
            starts = [0] + ENDS[part][:-1]
            if i is None or not starts[i] - slack <= s <= ENDS[part][i] + slack:
                off.append((tag, round(s, 1), i is not None and i + 1))
    return sorted(cap), off, n


def show(r, zero):
    return ", ".join("%s %.2f-%.2f (%d)" % (k, a - zero, b - zero, n) for k, a, b, n in r)


def handover(m):
    """v99: the screen between the prelude and the fight, and every start window."""
    film = [(t, kind(im)) for t, im in recording("launch")]
    r = runs_of(film)
    print("launch recording: " + show(r, 0))
    fight = next((x for x in r if x[0] == "fight"), None)
    movie = [x for x in r if x[0] == "movie" and fight and x[2] < fight[1]]
    ok = fight and movie
    gap = [x for x in r if ok and movie[-1][2] <= x[1] < fight[1] and x[0] != "movie"]
    after = [x for x in r if ok and x[1] > fight[1] and x[0] != "fight"]
    check("recording: no tutorial between the prelude and the fight", ok and gap and not any(x[0] == "TUTORIAL" for x in gap + after),
          "after Skip: " + show(gap + [fight], movie[-1][2]) if ok else "no prelude and fight on it: " + show(r, 0))
    if ok:   # ModBriefing.HANDOVER_MS
        hold = fight[1] - movie[-1][2]
        check("the fight opens before the 10 s limit", hold < 10, "%.2f s from the last prelude frame to the first fight frame (warp 0.65 s, limit 10 s)" % hold)
        note("tutorial sector before the emergency card", show([x for x in r if x[0] == "TUTORIAL" and x[1] < movie[0][1]], movie[0][1]) or "none")
    else:
        check("the fight opens before the 10 s limit", False, "not seen")
    for tag in ("full_prelude", "quiet_prelude", "slides_prelude"):
        r = runs_of([(t, kind(im)) for t, im in pictures(tag)])
        a = next((x[1] for x in r if x[0] == "movie"), 0)
        bad = [x for x in r if x[0] == "TUTORIAL" and x[1] > a]
        print(tag + ": " + show(r, a))
        check("no tutorial picture before the fight, " + tag[:-8], a and r[-1][0] == "fight" and not bad, show(r, a))
    # start windows: the recorded cold start and restart, and all screencaps
    peak, n = {}, 0
    for tag in ("launch", "loss"):
        w = [(white(im), t) for t, im in recording(tag)]
        n += len(w)
        peak["recording " + tag] = max(w, default=(1., 0.))
    for idx in sorted((out / "mov1").glob("shots_*.idx")):
        w = [(white(im), t) for t, im in pictures(idx.stem[6:])]
        n += len(w)
        peak[idx.stem[6:]] = max(w, default=(1., 0.))
    r = runs_of([(t, kind(im)) for t, im in recording("loss")])
    print("loss recording: " + show(r, 0))
    lost = [x for x in r if x[0] == "fight"]
    back = [x for x in r if lost and x[0] == "movie" and x[1] > lost[-1][2]]
    top = max(peak.items(), key=lambda x: x[1][0])
    check("no white window at a start", lost and back and top[1][0] < .1, "%d pictures, largest white share %.1f%% (%s, %.2f s); restart: %s" % (
        n, 100 * top[1][0], top[0], top[1][1], show([x for x in r if lost and back and lost[-1][2] <= x[1] <= back[0][1]], lost[-1][2]) if lost and back else show(r, 0)))


def slow(m):
    """v99: the rescue movie while the software decoders are stopped most of the time."""
    name, dur, lines = MOVIES["recovery"]
    # the slowest part counts: some runners play every movie at 0.4x, on others only the starved decoder is slow, or nothing
    runs = [(match(t + "_recovery", (.05, 0, .8921, 1), name), t) for t in ("slow", "quiet", "full")]
    (n, span, order, rate), best = min(runs, key=lambda r: r[0][3] or 9)
    wall = span and rate and (span[1] - span[0]) / rate
    r = runs_of([(t, kind(im)) for t, im in pictures(best + "_recovery")])
    check("slow rescue movie plays to its end", span and rate < .85 and order >= .9 and span[1] >= dur - 2.5 and wall > dur,
          "%s part: %d screens match, movie seconds %s of %.1f in %.1f s, speed %.2fx%s; %s" % (
              best, n, span, dur, wall or 0, rate, "" if rate < .85 else " (this run was not slow: nothing proven)", show(r, r[0][1] if r else 0)))
    cap, off, n = captions(("slow_recovery",), (.05, 0, .8921, 1), "recovery", 2.2)   # the lines follow the sound, a starved picture is up to 2 s behind
    check("slow rescue captions follow the movie", len(cap) >= 5 and not off, "lines %s on %d pictures, out of step: %s" % ([i + 1 for i in cap], n, off))


def slide2():
    """v99: rescue slide 2 is the broken Corvette (ModLaunchArt.lost drawn here with the same numbers), not the debris sheet."""
    src = Path(__file__).resolve().parents[2] / "src/java/fr/testudo/spacecorsair/mod/ModLaunchArt.java"
    code = src.read_text()
    num = lambda s: [float(x) for x in re.findall(r"-?\d*\.?\d+", s)]
    breaks = [np.array(num(g)).reshape(-1, 2) for g in re.findall(r"\{([^{}]+)\}", code.partition("BREAKS = {")[2].partition("};")[0])]
    drift = [num(g) for g in re.findall(r"\{([^{}]+)\}", code.partition("DRIFT = {")[2].partition("};")[0])]
    hull = cv2.resize(cv2.imread(str(src.parents[6] / "work/modart/orig_player_ship_corvette.webp"), cv2.IMREAD_UNCHANGED), (512, 512), interpolation=cv2.INTER_AREA)
    want = np.zeros((768, 768), np.float32)
    seen_ = np.zeros((768, 768), np.float32)
    for xy, (dx, dy, deg) in zip(breaks, drift):
        cut = np.zeros((512, 512), np.uint8)
        cv2.fillPoly(cut, [np.round(xy * 512).astype(np.int32)], 255)
        a = hull[..., 3].astype(np.float32) / 255 * (cut > 0)
        q = cv2.getRotationMatrix2D((384, 384), -deg, 1.)   # Android turns clockwise, OpenCV the other way
        q = q @ np.array([[1, 0, 128], [0, 1, 128], [0, 0, 1.]])
        q[:, 2] += dx, dy
        a, g = [cv2.warpAffine(x, q, (768, 768)) for x in (a, cv2.cvtColor(hull[..., :3], cv2.COLOR_BGR2GRAY).astype(np.float32) * a)]
        want, seen_ = want * (1 - a) + g, np.maximum(seen_, a)
    want, seen_ = [cv2.resize(x, (540, 540), interpolation=cv2.INTER_AREA)[:480] for x in (want, seen_)]   # above the caption
    best = (0., None, 0.)
    for t, im in pictures("slides_recovery"):
        if caption(im, "recovery") != 1:
            continue
        g = cv2.cvtColor(im, cv2.COLOR_BGR2GRAY).astype(np.float32)
        x0 = (1070 - 540) // 2
        on = seen_ > .9
        for dx in range(-8, 9):
            c = g[:480, x0 + dx:x0 + dx + 540]
            k = float(np.corrcoef(c[on], want[on])[0, 1])
            if k > best[0]:
                glow = im[200:280, x0 + 230:x0 + 310].reshape(-1, 3).mean(0)
                best = (k, t, float(glow[2] - glow[0]))
    check("rescue slide 2 is the broken Corvette", best[0] > .85 and best[2] > 40, "match %.3f with the expected drawing, fire glow (red - blue) %.0f" % (best[0], best[2]))


def frozen(m):
    """v99: with the media services stopped, the timed slides take over after 4 s, while the services are still stopped."""
    # 4 s without progress, after the sound already decoded has played and the emulator's screen has stood still for up to 3.5 s
    for tag, name in (("frozen", "media services are frozen"), ("frozen0", "services freeze at the opening"), ("frozendec", "decoders are frozen")):
        a, b = when(m, tag + " stop"), when(m, tag + " go on")
        seen_ = dict(hits(tag + "_prelude", (.05, 0, .8921, 1), MOVIES["prelude"][0]))
        rows = [(round(t - a, 1), caption(im, "prelude"), t in seen_) for t, im in pictures(tag + "_prelude") if a and b and a < t < b and kind(im) == "movie"]
        slides_ = [(t, c) for t, c, hit in rows if not hit and c is not None]
        check("the slides go on while the " + name, slides_ and slides_[0][0] < 9 and slides_[-1][1] >= 1,
              "first slide %s s after the stop, services back after %s s; (time, line, movie picture): %s" % (slides_ and slides_[0][0], a and b and round(b - a, 1), rows))
        for k, x in enumerate(re.findall(r'^"main" prio.*?\n\n', text("mov1_threads_%s.txt" % tag), flags=re.M | re.S)):
            note("UI thread, %s, dump %d" % (tag, k + 1), " < ".join(re.findall(r"^  (?:at|native: #\d+ pc \S+) +(.*)", x, flags=re.M)[:14]))


def compare():
    """The released v50 and the candidate on one runner, and the other recorded hand-overs."""
    gap = {}
    for tag in ("old1", "new1", "old2", "new2"):
        gap[tag], bad, text_ = opening(tag)
        note("hand-over after Skip, " + ("v50 " if tag[0] == "o" else "candidate ") + tag, text_)
        gap[tag + " bad"] = bad
    old, new = [[gap[k + i] for i in "12"] for k in ("old", "new")]
    check("hand-over not slower than in v50", None not in old + new and max(new) <= max(old) + .5 and not gap["new1 bad"] + gap["new2 bad"],
          "last prelude frame to first fight frame: candidate %s s, v50 %s s" % (new, old))
    st = {k: start_state(k) for k in ("launch", "new1", "new2", "early")}
    check("the fight stands still until it is shown", all(x and x[0] > .75 and x[1] > 5 for x in st.values()),
          "first fight frame: boss at 100%% (match), seconds the 7 s bounty line stays: %s" % {k: x and (round(x[0], 2), round(x[1], 1)) for k, x in st.items()})
    note("the same in v50 and after Home", str({k: x and (round(x[0], 2), round(x[1], 1)) for k, x in ((k, start_state(k)) for k in ("old1", "old2", "oldearly", "home", "home0", "flight", "oldhome", "oldflight"))}))
    for tag in ("flight", "oldearly", "oldhome", "oldflight"):
        note("recording " + tag, show(runs_of([(t_, kind(im)) for t_, im in recording(tag)]), 0))
    for tag, name in (("home", "Home during the hand-over"), ("home0", "Home during the warp"), ("early", "Skip right after Begin")):
        g, bad, t = opening(tag)
        r = runs_of([(t_, kind(im)) for t_, im in recording(tag)])
        check(name, fought(r) and not bad, show(r, 0))
    rows = [x.split() for x in text("mov1_left.txt").splitlines()]
    rows = [x for x in rows if len(x) == 5]
    check("closed movies leave no file and no thread", len(rows) >= 9 and not any((x[2], x[4]) != ("0", "0") for x in rows if not x[0].endswith("_still:")),
          ", ".join("%s %s/%s" % (x[0], x[2], x[4]) for x in rows))


def opening(tag):
    """A recorded hand-over: seconds from the last movie frame to the first fight frame, bad frames in it, all runs."""
    r = runs_of([(t, kind(im)) for t, im in recording(tag)])
    fight = next((x for x in r if x[0] == "fight"), None)
    movie = [x for x in r if x[0] == "movie" and fight and x[2] < fight[1]]
    if not movie:
        return None, [x[0] for x in r if x[0] in ("TUTORIAL", "WHITE")], show(r, 0)
    z = movie[-1][2]
    return round(fight[1] - z, 2), [x[0] for x in r if x[0] in ("TUTORIAL", "WHITE") and x[1] > z], show([x for x in r if x[1] >= movie[-1][1]], z)


def start_state(tag):
    """First fight frame of a recording: match of the boss line at 100%, and how long the bounty line (7 s of game time) stays."""
    first, state, last = None, 0., 0.
    for t, im in recording(tag):
        if first is None and kind(im) == "fight":
            first = t
        if first is not None and t - first < .7:   # the first pictures after a dark one are blurred by the recorder
            state = max(state, label(im, "boss100"))
        if first is not None and label(im, "bounty") > .7:
            last = t
        elif last and t - last < 1.5 and kind(im) == "page":
            return state, 7.   # the "Slow frames" window covers the line
    return None if first is None else (state, max(0., last - first))


def lifecycle(m):
    """v99: Home and back, and frozen media services, during the prelude."""
    for tag in ("back", "frozen", "frozen0", "frozendec"):
        r = runs_of([(t, kind(im)) for t, im in pictures(tag + "_prelude")])
        z = when(m, tag + " begin") or 0
        at = [(round(t - z, 1), round(s, 1)) for t, s in hits(tag + "_prelude", (.05, 0, .8921, 1), MOVIES["prelude"][0])]
        ev = {k[len(tag) + 1:]: round(t - z, 1) for k, t in m.items() if k.startswith(tag + " ")}
        check("fight starts after a prelude with " + {"back": "Home and back", "frozen": "frozen media services", "frozen0": "services frozen while it opens", "frozendec": "frozen decoders"}[tag],
              when(m, tag + " fight") and fought(r) and not any(x[0] in ("TUTORIAL", "WHITE") for x in r if x[1] > z),
              "marks %s; movie seconds (time, second) %s; %s" % (ev, at, show(r, z)))


def full(m):
    box = None
    for part, (name, dur, lines) in MOVIES.items():
        tag = "full_" + part
        s = [x for _, x in samples(tag)]
        movie_xml = [x for x in s if 'text="Skip"' in x]
        box = video_box(movie_xml) or box
        runs = [(match(t, box or (.05, 0, .9, 1), name), t) for t in (tag, "quiet_" + part)]
        for (n, span, order, rate), t in runs:
            print("%s: %d screens, movie seconds %s, in order %.0f%%, speed %.2fx" % (t, n, span, order * 100, rate))
        # no speed limit: a slow runner plays slowly, and the page has to wait for it (compare())
        (n, span, order, rate), best = max(runs, key=lambda r: r[0][1][1] - r[0][1][0] if r[0][1] else 0)
        check(part + " movie on screen", span and n >= dur * .4 and span[0] <= 2.5 and span[1] >= dur - 2 and order >= .9,
              "%s part: %d screens match, movie seconds %s of %.1f, in order %.0f%%, speed %.2fx, box %s" % (best, n, span, dur, order * 100, rate, box))
        # the UI tree is sampled every 5 s at best: the captions are read from the pictures, each against the movie second it shows
        cap, off, n = captions(("full_" + part, "quiet_" + part), box, part)
        check(part + " captions over the movie", len(cap) >= len(lines) - 1 and not off, "lines %s of %d on %d pictures of the movie, out of step: %s; UI tree: %s" % (
            [i + 1 for i in cap], len(lines), n, off, [i + 1 for i in seen(movie_xml, lines)]))
        check(part + " Skip button over the movie", any('text="Skip"' in x for x in movie_xml), "%d trees with the movie" % len(movie_xml))
        md = media(tag)
        on = [(t, l) for t, l in md if playing(l)]
        body = "\n".join("\n".join(l) for _, l in on)
        # the movie's own player (VideoView = CONTENT_TYPE_MOVIE, ModMovie = CONTENT_TYPE_MUSIC; the game's own music has none) counted as an active sound source, and an AAC track decoded
        loud = sum(any("android.media.MediaPlayer" in y and "state:started" in y and ("CONTENT_TYPE_MOVIE" in y or "content=CONTENT_TYPE_MUSIC" in y) for y in l) for _, l in on)
        aac = re.search(r"mediaplayer\.audio\.mime=audio/mp4a-latm[^}]*durationMs=%d\d\d[^}]*video/avc" % dur, "".join(text(p.name) for p in sorted(out.glob("mov1_metrics*.txt"))))
        f = re.findall(r"numFramesTotal\((\d+)\), numFramesDropped\((\d+)\)", body)
        check(part + " sound track open", loud >= 3 and aac, "started in %d of %d samples, AAC decoded: %s; video frames (total, dropped) %s" % (loud, len(on), bool(aac), f[-1:]))
        gone = [t for t, l in md if on and t > on[-1][0]]
        left = any(l.startswith("CACHE ") for l in (md[-1][1] if md else ["CACHE none"]))
        check(part + " player released", bool(gone) and not left, "%d samples after the last use, copy left in cache: %s" % (len(gone), left))
    a, b = when(m, "full begin"), when(m, "full fight")
    check("fight starts after the prelude", a and b and 12 <= b - a <= 80, "%s s after Begin" % (a and b and round(b - a, 1)))
    a, b = when(m, "full lost"), when(m, "full restarted")
    check("game restarts by itself after the loss", a and b and not when(m, "full no restart"), "%s s" % (a and b and round(b - a, 1)))


def after(tag, m):
    x = text("ui_%s_after.xml" % tag)
    ok = "<hierarchy" in x and 'package="fr.testudo.spacecorsair"' in x and 'text="Skip"' not in x and not video_box([x])
    block = text("mov1_state.txt").partition("== %s after" % tag)[2].partition("== ")[0]
    pid = re.search(r"^pid (\d+)", block, re.M)
    check(tag + " flight after the rescue", ok and when(m, tag + " restarted") and "spacecorsair" in block and pid and when(m, tag + " end"),
          "pid %s, texts %s" % (pid and pid[1], re.findall(r'text="([^"]+)"', x)[:4]))


def skip(m):
    for part, dur, tap, start in (("prelude", 13.5, "skip tap1", "skip begin"), ("recovery", 22.0, "skip tap2", "skip restarted")):
        md, t = media("skip_" + part), when(m, tap)
        on = [x for x, l in md if playing(l)]
        s = when(m, start)
        good = t and s and on and on[0] < t and on[-1] - t < 4.5 and any(x > on[-1] for x, _ in md) and t - s < dur
        check("Skip ends the " + part, good, "tap %s s in, movie open until %s s after the tap" % (t and s and round(t - s, 1), t and on and round(on[-1] - t, 1)))
    a, b = when(m, "skip tap1"), when(m, "skip fight")
    check("fight starts after Skip", a and b and 0 < b - a < 8, "%s s after the tap" % (a and b and round(b - a, 1)))


def slides(m):
    for part, (name, dur, lines) in MOVIES.items():
        tag = "slides_" + part
        s = [x for _, x in samples(tag)]
        cap = seen([x for x in s if 'text="Skip"' in x], lines)
        md = media(tag)
        none = md and not any(playing(l) or any(y.startswith("CACHE ") for y in l) for _, l in md) and not video_box(s)
        check("no pack: %s slides with captions" % part, len(cap) >= (2 if part == "prelude" else 4) and none, "lines %s, no movie opened: %s" % ([i + 1 for i in cap], bool(none)))
        n = match(tag, (.05, 0, .8921, 1), name)[0]
        check("no pack: %s picture is not the movie" % part, len(text("mov1/shots_%s.idx" % tag).splitlines()) >= 8 and n <= 2, "%d screens match" % n)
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
        im = cv2.resize(im, (1140, 540), interpolation=cv2.INTER_AREA)
        best = (0, "none")
        for name, a in arts.items():
            for side in range(440, 541, 4):
                t = cv2.resize(a, (side, side), interpolation=cv2.INTER_AREA)[:, side // 4:]   # the text column shades the left edge
                best = max(best, (float(cv2.matchTemplate(im[:, 456:], t, cv2.TM_CCOEFF_NORMED).max()), name))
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
    handover(m)
    slow(m)
    slide2()
    lifecycle(m)
    frozen(m)
    compare()
    covers()
    log = text("logcat_live.txt") + text("crash.txt")
    bad = re.findall(r"FATAL EXCEPTION.*|Fatal signal.*|ANR in fr\.testudo.*", log)
    check("no crash or ANR", len(log) > 10000 and not bad, bad[0] if bad else "%d log lines" % log.count("\n"))
    flags = [f for f in text("flags.txt").split() if f.startswith("corsair_")]
    check("no test flag left", "mov" in text("flags.txt") and not flags, str(flags))
    (out / "mov1_checks.txt").write_text("\n".join(results) + "\n")
    print("\n".join(results))


main()
