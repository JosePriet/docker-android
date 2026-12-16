"""Offline pair verdicts, including the GitHub symmetric NAT failure."""
from pathlib import Path
import subprocess
import tempfile

import yaml

here = Path(__file__).resolve().parent
workflow = here.parents[1] / ".github/workflows/netcloud.yml"
assert workflow.read_bytes() == (here / "netcloud.yml").read_bytes()
jobs = yaml.safe_load(workflow.read_text())["jobs"]
assert jobs["verdict"]["needs"] == "peer"
assert "gate.py evidence" in jobs["verdict"]["steps"][-1]["run"]
for job in jobs.values():
    for step in job["steps"]:
        if "run" in step:
            subprocess.run(["bash", "-n", "-c", step["run"]], check=True)

independent, dependent = "endpoint-independent", "per-destination"
ok, blocked = "OK relayed=false", "FAIL no path"


def check(name, a, b, expect, direct=blocked, guest=None, relay="OK relayed=true",
          relay_rc=0, direct_rc=None, missing=False):
    with tempfile.TemporaryDirectory() as tmp:
        for role, mapping in (("host", a), ("guest", b)):
            folder = Path(tmp) / role
            folder.mkdir()
            outcome = guest if role == "guest" and guest else direct
            prefix = "NETCLOUD " + role + " "
            nat = prefix + "direct NAT " + mapping + "\n" if mapping else ""
            (folder / "direct.txt").write_text(nat + prefix + "direct " + outcome + "\n")
            rc = int(outcome != ok) if direct_rc is None else direct_rc
            if not missing:
                (folder / "direct.rc").write_text(str(rc))
            (folder / "relay.txt").write_text(prefix + "relay " + relay + "\n")
            (folder / "relay.rc").write_text(str(relay_rc))
        result = subprocess.run(["python3", "-I", here / "gate.py", tmp], capture_output=True, text=True)
        assert (result.returncode == 0) == expect, (name, result)
        if expect:
            assert ("direct: OK" if direct == ok else "direct: not possible (per-destination NAT)") in result.stdout
        print(name, result.returncode)


check("direct works", independent, independent, True, ok)
check("both independent blocked", independent, independent, False)
check("both per-destination", dependent, dependent, True)
check("only host per-destination", dependent, independent, True)
check("only guest per-destination", independent, dependent, True)
check("no proof", independent, "unknown", False)
check("missing marker", "", dependent, False)
check("missing status", dependent, dependent, False, missing=True)
check("broken lobby", dependent, dependent, False, "FAIL no lobby listed")
check("disagreement", dependent, dependent, False, guest=ok)
check("direct error status", independent, independent, False, ok, direct_rc=2)
check("abnormal exit", dependent, dependent, False, direct_rc=137)
check("relay failure", dependent, dependent, False, relay="FAIL no path")
check("wrong path", dependent, dependent, False, relay="OK relayed=false")
check("relay error status", dependent, dependent, False, relay_rc=1)
print("NAT GATE OK")
