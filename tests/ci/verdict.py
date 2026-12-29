"""Fail closed on nonzero test status or incomplete REL7/REL9/REL10/REL11/MOV1 evidence."""
import re
import sys
from pathlib import Path


def require(condition, reason):
    if not condition:
        raise SystemExit(reason)


def read(name):
    path = Path("out", name)
    require(path.is_file() and path.stat().st_size, "missing evidence: " + name)
    return path.read_text(errors="replace").replace("\r", "")


BUILDS = {"48": "55", "49": "56", "50": "57", "51": "59"}


def check_chain(line, release):
    # ModContent.keyOf logs active pack IDs and their 16-digit digest prefixes.
    manifest = Path("scenario/tests", "rel" + release, "manifest.txt").read_text()
    actual = re.findall(r"content chain ([^ ]+) \([1-9][0-9]* (?:files|active packs)\)", line)
    require(actual, "missing live content chain for v" + release)
    expected = []
    for row in manifest.splitlines():
        if row.startswith("pack="):
            fields = row.split("|")
            build = fields[0][len("pack="):]
            # ModContent skips packs made for another game build (wrecks-54-1, wrecks-55-1)
            if build not in ("0", BUILDS.get(release, build)):
                continue
            expected.append(fields[2] + ":" + fields[4][:16])
    entries = actual[-1].split(",")
    require(expected and entries == expected,
            "wrong active packs for v" + release)


def rel7(progress):
    def line(label):
        hits = [s for s in progress.splitlines() if "EVIDENCE " + label in s]
        require(hits, "missing REL7 evidence: " + label)
        return hits[-1]

    require("versionName=mod v46 (base 1.5.1)" in line("start version:"), "wrong initial APK")
    check_chain(line("v46 chain:"), "46")
    installed = line("reinstall:").partition("now ")[2]
    require("versionName=mod v47 (base 1.5.1)" in installed and
            re.search(r"versionCode=1054\b", installed), "v47 install not confirmed")
    require(line("prompt after packs").strip().endswith(": 0"), "pack prompt still present")
    xml = read("ui_r47_after.xml")
    require("<hierarchy" in xml and "Update available" not in xml, "invalid final UI dump")
    check_chain(line("chain live:"), "47")
    require("shot r47_flight2 ok" in progress, "missing final flight screenshot marker")


def rel9(progress):
    def line(label):
        hits = [s for s in progress.splitlines() if "EVIDENCE " + label in s]
        require(hits, "missing REL9 evidence: " + label)
        return hits[-1]

    require("versionName=mod v48 (base 1.5.1)" in line("start version:"), "wrong initial APK")
    check_chain(line("v48 chain:"), "48")
    installed = line("reinstall:").partition("now ")[2]
    require("versionName=mod v49 (base 1.5.1)" in installed and
            re.search(r"versionCode=1056\b", installed), "v49 install not confirmed")
    require(line("prompt after packs").strip().endswith(": 0"), "pack prompt still present")
    xml = read("ui_r49_after.xml")
    require("<hierarchy" in xml and "Update available" not in xml, "invalid final UI dump")
    check_chain(line("chain live:"), "49")
    require("shot r49_flight2 ok" in progress, "missing final flight screenshot marker")


def rel10(progress):
    def line(label):
        hits = [s for s in progress.splitlines() if "EVIDENCE " + label in s]
        require(hits, "missing REL10 evidence: " + label)
        return hits[-1]

    require("versionName=mod v49 (base 1.5.1)" in line("start version:"), "wrong initial APK")
    check_chain(line("v49 chain:"), "49")
    installed = line("reinstall:").partition("now ")[2]
    require("versionName=mod v50 (base 1.5.1)" in installed and
            re.search(r"versionCode=1057\b", installed), "v50 install not confirmed")
    require("Launch covers and loading screens" in line("v50 pack page:"), "covers pack not offered")
    require("START" in line("title after packs:"), "title page not reached after the packs")
    require(line("prompt after packs").strip().endswith(": 0"), "pack prompt still present")
    require("<hierarchy" in read("ui_r50_after.xml"), "invalid final UI dump")
    check_chain(line("chain live:"), "50")
    saved = [line("credits " + s + ":").partition(s + ":")[2].split() for s in ("before_v50", "after_packs", "final")]
    require(saved[0] and saved[0] == saved[1] == saved[2], "saved credits changed across the update")
    require("NOTICE BOARD" in line("notices:"), "notice board not reached")
    require(line("in flight").strip().endswith(": 0"), "launch pages still open")
    require("<hierarchy" in read("ui_r50_flight.xml"), "invalid flight UI dump")
    require("shot r50_flight2 ok" in progress, "missing final flight screenshot marker")
    require("NEW GAME VERSION" in line("next version offer:") and "v51" in line("next version offer:"),
            "next game version not offered at start")
    require("START" in line("title after Later:"), "Later did not reach the title")


def rel11(progress):
    def line(label):
        hits = [s for s in progress.splitlines() if "EVIDENCE " + label in s]
        require(hits, "missing REL11 evidence: " + label)
        return hits[-1]

    require("versionName=mod v50 (base 1.5.1)" in line("start version:"), "wrong initial APK")
    check_chain(line("v50 chain:"), "50")
    require("NEW GAME VERSION" in line("v51 offer:") and "v51" in line("v51 offer:"), "v51 not offered at start")
    installed = line("reinstall:").partition("now ")[2]
    require("versionName=mod v51 (base 1.5.1)" in installed and
            re.search(r"versionCode=1059\b", installed), "v51 install not confirmed")
    require("Covers, ship angles and story movies" in line("v51 pack page:"), "covers pack not offered")
    require("START" in line("title after packs:"), "title page not reached after the packs")
    require(line("prompt after packs").strip().endswith(": 0"), "pack prompt still present")
    require("<hierarchy" in read("ui_r51_after.xml"), "invalid final UI dump")
    check_chain(line("chain live:"), "51")
    saved = [line("credits " + s + ":").partition(s + ":")[2].split() for s in ("before_v51", "after_packs", "final")]
    require(saved[0] and saved[0] == saved[1] == saved[2], "saved credits changed across the update")
    require("NOTICE BOARD" in line("notices:"), "notice board not reached")
    require(line("in flight").strip().endswith(": 0"), "launch pages still open")
    require("<hierarchy" in read("ui_r51_flight.xml"), "invalid flight UI dump")
    require("shot r51_flight2 ok" in progress, "missing final flight screenshot marker")
    for step in ("prelude movie open", "Skip closed the movie", "fight started"):
        require("EVIDENCE new player: " + step in progress, "new player: no " + step)


MOV1 = """prelude movie on screen|prelude captions over the movie|prelude Skip button over the movie
prelude sound track open|prelude player released|recovery movie on screen|recovery captions over the movie
recovery Skip button over the movie|recovery sound track open|recovery player released|fight starts after the prelude
game restarts by itself after the loss|full flight after the rescue|Skip ends the prelude|Skip ends the recovery
fight starts after Skip|skip flight after the rescue|no pack: prelude slides with captions
no pack: prelude picture is not the movie|no pack: recovery slides with captions
no pack: recovery picture is not the movie|no pack: fight starts after the slides|slides flight after the rescue
angle images in Change cover|no crash or ANR|no test flag left
recording: no tutorial between the prelude and the fight|the fight opens before the 10 s limit
no tutorial picture before the fight, full|no tutorial picture before the fight, quiet
no tutorial picture before the fight, slides|no white window at a start|slow rescue movie plays to its end
slow rescue captions follow the movie|rescue slide 2 is the broken Corvette
fight starts after a prelude with Home and back|the slides go on while the media services are frozen|the slides go on while the services freeze at the opening
the slides go on while the decoders are frozen|fight starts after a prelude with services frozen while it opens|fight starts after a prelude with frozen decoders
fight starts after a prelude with frozen media services|hand-over not slower than in v50
the fight stands still until it is shown|Home during the hand-over|Home during the warp|Skip right after Begin
closed movies leave no file and no thread""".replace("\n", "|").split("|")


def mov1(progress):
    # tests/mov1/check.py judged the recordings and dumps; every named check must be there and pass.
    require("versionName=mod v51 (base 1.5.1)" in read("install.txt") and
            re.search(r"versionCode=1059\b", read("install.txt")), "wrong APK")
    require("same as the candidate" in read("mov1_apk.txt"), "the runner built something else than the candidate")
    require("scenario MOV1 complete" in progress, "scenario stopped early")
    lines = read("mov1_checks.txt").splitlines()
    print("\n".join(lines))
    missed = [n for n in MOV1 if not any(s.startswith("PASS " + n + ":") for s in lines)]
    require(not missed and not any(s.startswith("MISS") for s in lines), "MOV1 not proven: " + "; ".join(missed))


def main(stage):
    status = read("test.exit").strip()
    require(status == "0", "emulator test exit " + status)
    require(stage in ("REL7", "REL9", "REL10", "REL11", "MOV1"), "missing scenario validator for " + stage)
    progress = read("progress.txt")
    require("done; errors:" in progress, "scenario did not finish")
    require(not re.search(r"EMULATOR GONE|\bFAIL(?:ED)?\b", progress), "emulator or test failure")
    require(re.search(r"^Success$", read("install.txt"), re.M), "initial installation failed")
    log = read("logcat_live.txt")
    require(not re.search(r"FATAL EXCEPTION|Fatal signal|ANR in fr\.testudo\.spacecorsair|"
                          r"java\.lang\.(?:VerifyError|OutOfMemoryError|NoSuchMethodError|NoSuchFieldError)", log),
            "runtime failure in logcat")
    {"REL7": rel7, "REL9": rel9, "REL10": rel10, "REL11": rel11, "MOV1": mov1}[stage](progress)
    print("EMULATOR " + stage + " OK")


if __name__ == "__main__":
    main(sys.argv[1])
