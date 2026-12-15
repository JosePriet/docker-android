"""Exercise the runner's actual shell commands offline with a local REL7 producer."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import yaml

root = Path(__file__).resolve().parents[2]
workflow = yaml.safe_load((root / ".github/workflows/emulator-test.yml").read_text())
job = workflow["jobs"]["run"]
steps = job["steps"]
matrix = job["strategy"]["matrix"]["include"][0]
runner = next(s for s in steps if "android-emulator-runner" in s.get("uses", ""))
artifact = next(s for s in steps if "actions/upload-artifact" in s.get("uses", ""))
verdict = steps[-1]
assert artifact["if"] == verdict["if"] == "always()"
assert not verdict.get("continue-on-error") and not job.get("continue-on-error")
assert steps.index(runner) < steps.index(artifact) < steps.index(verdict)


def command(s):
    for name in ("stage", "game"):
        s = s.replace("${{ matrix." + name + " }}", matrix[name])
    return ["bash", "-eo", "pipefail", "-c", s]


with tempfile.TemporaryDirectory() as tmp:
    wd = Path(tmp)
    shutil.copytree(root / "tests/ci", wd / "tests/ci")
    tests = wd / "scenario/tests"
    tests.mkdir(parents=True)
    (tests / "run.sh").write_text("echo fixture >out/progress.txt\nexit 17\n")
    subprocess.run(command(runner["with"]["script"]), cwd=wd, check=True)
    shutil.copytree(wd / artifact["with"]["path"], wd / "artifact")
    assert (wd / "artifact/test.exit").read_text().strip() == "17"
    assert (wd / "artifact/progress.txt").read_text().strip() == "fixture"
    result = subprocess.run(command(verdict["run"]), cwd=wd, capture_output=True, text=True)
    assert result.returncode == 1 and "emulator test exit 17" in result.stderr, result
    print("B12 OK: scenario 17, artifact retained, workflow verdict 1")
