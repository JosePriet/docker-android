"""Combine the two direct probes. Only a measured mapping change excuses no path."""
import sys
from pathlib import Path


def read_peer(root, role):
    directory = root / role

    def result(mode, kind):
        prefix = f"NETCLOUD {role} {mode} "
        rows = [line[len(prefix):] for line in (directory / (mode + ".txt")).read_text().splitlines()
                if line.startswith(prefix)]
        values = [v for v in rows if v.startswith(kind)]
        if len(values) != 1:
            raise SystemExit(f"{role} {mode} missing or conflicting evidence")
        return values[0]

    def rc(mode):
        return (directory / (mode + ".rc")).read_text().strip()

    if rc("relay") != "0" or result("relay", ("OK", "FAIL")) != "OK relayed=true":
        raise SystemExit(f"{role} relay failed")
    nat = result("direct", "NAT ")[4:]
    if nat not in ("endpoint-independent", "per-destination", "unknown"):
        raise SystemExit(f"{role} invalid NAT evidence")
    outcome = result("direct", ("OK", "FAIL"))
    print(f"{role} NAT {nat}, direct {outcome}, relay OK")
    if outcome == "OK relayed=false" and rc("direct") == "0":
        return nat, True
    if outcome == "FAIL no path" and rc("direct") == "1":
        return nat, False
    raise SystemExit(f"{role} unexpected direct failure or exit status")


def main(root):
    peers = [read_peer(root, role) for role in ("host", "guest")]
    if all(ok for _, ok in peers):
        print("direct: OK")
    elif all(not ok for _, ok in peers) and any(nat == "per-destination" for nat, _ in peers):
        print("direct: not possible (per-destination NAT)")
    else:
        raise SystemExit("direct connection required or inconsistent peer results")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
