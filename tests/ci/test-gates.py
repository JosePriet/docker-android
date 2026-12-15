"""Offline dry run with a local producer and artifact directory. No adb or network."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

import yaml

root = Path(__file__).resolve().parents[2]
workflows = root / ".github/workflows"
emulator = yaml.safe_load((workflows / "emulator-test.yml").read_text())["jobs"]["run"]["steps"]
net = yaml.safe_load((workflows / "netcloud.yml").read_text())
assert (workflows / "netcloud.yml").read_bytes() == (root / "tests/netcloud/netcloud.yml").read_bytes()
upload = next(i for i, step in enumerate(emulator) if "upload-artifact" in step.get("uses", ""))
runner = next(s for s in emulator if "android-emulator-runner" in s.get("uses", ""))
assert "bash tests/ci/capture.sh" in runner["with"]["script"]
assert emulator[upload]["if"] == emulator[-1]["if"] == "always()"
assert upload < len(emulator)-1 and "verdict.py" in emulator[-1]["run"]
assert net["env"]["CANDIDATE_SHA"] == "${{ inputs.candidate_sha || github.sha }}"


def simulate(tmp, case, rc, expected):
    wd = tmp / case
    tests = wd / "scenario/tests"
    tests.mkdir(parents=True)
    for rev, pack in (("46", "stages-1"), ("47", "stages-3")):
        (tests / ("rel" + rev)).mkdir()
        (tests / ("rel" + rev) / "manifest.txt").write_text("pack=0|1|" + pack + "|test|" + "a"*64 + "|1\n")
    script = """echo Success >out/install.txt
echo 'logcat' >out/logcat_live.txt
echo '<hierarchy/>' >out/ui_r47_after.xml
cat >out/progress.txt <<'LOG'
EVIDENCE start version: versionName=mod v46 (base 1.5.1)
EVIDENCE v46 chain: content chain stages-1:aaaaaaaaaaaaaaaa (1 files)
EVIDENCE reinstall: before x after y now versionCode=1054 versionName=mod v47 (base 1.5.1)
EVIDENCE chain live: content chain stages-3:aaaaaaaaaaaaaaaa (2 files)
EVIDENCE prompt after packs (expect none): 0
shot r47_flight2 ok
done; errors: 0 lines
LOG
"""
    if case == "no-marker":
        script = script.replace("shot r47_flight2 ok", "")
    if case == "wrong-chain":
        script = script.replace("stages-3:", "stages-1:")
    if case == "crash":
        script += "echo 'FATAL EXCEPTION: main' >>out/logcat_live.txt\n"
    if case == "gone":
        script += "echo 'EMULATOR GONE' >>out/progress.txt\n"
    script += "sleep 10\n" if case == "timeout" else "exit %d\n" % rc
    (tests / "run.sh").write_text(script)
    # Exercise real GNU timeout, shortening only the 1800-second fixture deadline.
    wrapper = wd / "timeout"
    wrapper.write_text('#!/bin/bash\nshift 2\nexec /usr/bin/timeout 1 "$@"\n')
    wrapper.chmod(0o755)
    env = dict(os.environ, STAGE="REL7", PATH=str(wd) + ":" + os.environ["PATH"])
    subprocess.run(["bash", root / "tests/ci/capture.sh", "sc46rel"], cwd=wd, env=env, check=True)
    assert (wd / "out/test.exit").read_text().strip() == str(rc)
    if case == "no-status":
        (wd / "out/test.exit").unlink()
    shutil.copytree(wd / "out", wd / "artifact")
    assert (wd / "artifact/progress.txt").is_file()
    verdict = subprocess.run(["python3", root / "tests/ci/verdict.py", "REL7"], cwd=wd,
                             capture_output=True, text=True)
    print(case, "artifact retained, verdict", verdict.returncode, (verdict.stdout + verdict.stderr).strip())
    assert verdict.returncode == expected


with tempfile.TemporaryDirectory() as d:
    tmp = Path(d)
    simulate(tmp, "pass", 0, 0)
    for case in ("no-marker", "wrong-chain", "crash", "gone", "no-status"):
        simulate(tmp, case, 0, 1)
    simulate(tmp, "failure", 17, 1)
    simulate(tmp, "timeout", 124, 1)

    head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=root, text=True).strip()
    for name in ("peer", "selfrelay"):
        steps = net["jobs"][name]["steps"]
        assert steps[0]["with"]["ref"] == "${{ env.CANDIDATE_SHA }}"
        verify = steps[1]["run"]
        for candidate in (head, "0"*40, "sc-mod-workspace"):
            env = dict(os.environ, CANDIDATE_SHA=candidate, GITHUB_STEP_SUMMARY=str(tmp / "summary"))
            result = subprocess.run(["bash", "-c", verify], cwd=root, env=env)
            assert (result.returncode == 0) == (candidate == head)
        print(name, "exact revision accepted, wrong SHA and branch name refused")
print("CI GATES OK")
