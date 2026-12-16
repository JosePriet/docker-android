"""Fail closed on nonzero test status or incomplete REL7 evidence."""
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


BUILDS = {"46": "53", "47": "54", "48": "55"}


def check_chain(line, release):
    # ModContent.keyOf logs active pack IDs and their 16-digit digest prefixes.
    manifest = Path("scenario/tests", "rel" + release, "manifest.txt").read_text()
    actual = re.findall(r"content chain ([^ ]+) \([1-9][0-9]* files\)", line)
    require(actual, "missing live content chain for v" + release)
    expected = []
    for row in manifest.splitlines():
        if row.startswith("pack="):
            fields = row.split("|")
            build = fields[0][len("pack="):]
            # packs for another game build are skipped by ModContent (v48: wrecks-54-1 is build 54 only)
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


def rel8(progress):
    def line(label):
        hits = [s for s in progress.splitlines() if "EVIDENCE " + label in s]
        require(hits, "missing REL8 evidence: " + label)
        return hits[-1]

    require("versionName=mod v47 (base 1.5.1)" in line("start version:"), "wrong initial APK")
    check_chain(line("v47 chain:"), "47")
    installed = line("reinstall:").partition("now ")[2]
    require("versionName=mod v48 (base 1.5.1)" in installed and
            re.search(r"versionCode=1055\b", installed), "v48 install not confirmed")
    require(line("prompt after packs").strip().endswith(": 0"), "pack prompt still present")
    xml = read("ui_r48_after.xml")
    require("<hierarchy" in xml and "Update available" not in xml, "invalid final UI dump")
    check_chain(line("chain live:"), "48")
    require("shot r48_flight2 ok" in progress, "missing final flight screenshot marker")


def main(stage):
    status = read("test.exit").strip()
    require(status == "0", "emulator test exit " + status)
    require(stage in ("REL7", "REL8"), "missing scenario validator for " + stage)
    progress = read("progress.txt")
    require("done; errors:" in progress, "scenario did not finish")
    require(not re.search(r"EMULATOR GONE|\bFAIL(?:ED)?\b", progress), "emulator or test failure")
    require(re.search(r"^Success$", read("install.txt"), re.M), "initial installation failed")
    log = read("logcat_live.txt")
    require(not re.search(r"FATAL EXCEPTION|Fatal signal|ANR in fr\.testudo\.spacecorsair|"
                          r"java\.lang\.(?:VerifyError|OutOfMemoryError|NoSuchMethodError|NoSuchFieldError)", log),
            "runtime failure in logcat")
    (rel7 if stage == "REL7" else rel8)(progress)
    print("EMULATOR " + stage + " OK")


if __name__ == "__main__":
    main(sys.argv[1])
