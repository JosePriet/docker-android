# Runner handoff

Run `python3 -I tests/ci/export-runner.py out/runner` on the game candidate
after integrating the NetCloud changes. The output directory must be new.
Review its two workflow files and two test scripts together for the
`emulator-tests` branch. The exporter makes no commit, push or dispatch.

The emulator matrix exercises REL7, the released v46 to v47 upgrade. It
does not attest a newer candidate. An additional release scenario needs
its own required evidence in verdict.py. Dispatch NetCloud on the runner
branch with the full game candidate commit. The workspace workflow can
also run on its triggering game commit. Ignore older jobs using NETCLOUD_REF.

Run both `python3 -I tests/ci/test-gates.py` and
`python3 -I tests/ci/test-export.py` before handoff.
