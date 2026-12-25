#!/usr/bin/env python3
"""Crash-safe test queue (dev tool, not gameplay).

Queue file: one shell command per line. State is journaled to <queue>.state after every
step (atomic rename), so a crash, cap hit or reboot resumes at the first unfinished job.
Usage: queue.py QUEUE [--retry-failed] [--timeout SEC]
"""
import json, os, signal, subprocess, sys, time

def load(p):
    try:
        with open(p) as f: return json.load(f)
    except (OSError, ValueError): return {}

def save(p, s):
    t = p + ".tmp"
    with open(t, "w") as f: json.dump(s, f, indent=1); f.flush(); os.fsync(f.fileno())
    os.replace(t, p)

def main(a):
    if not a: print(__doc__); return 2
    q = a[0]; retry = "--retry-failed" in a
    to = int(a[a.index("--timeout") + 1]) if "--timeout" in a else 900
    jobs = [l.strip() for l in open(q) if l.strip() and not l.strip().startswith("#")]
    sp = q + ".state"; st = load(sp)
    logd = q + ".logs"; os.makedirs(logd, exist_ok=True)
    for i, cmd in enumerate(jobs):
        k = "%d:%s" % (i, cmd); r = st.get(k, {})
        if r.get("status") == "pass" or (r.get("status") == "fail" and not retry): continue
        st[k] = {"status": "running", "start": time.time()}; save(sp, st)
        with open(os.path.join(logd, "%03d.log" % i), "w") as log:
            p = subprocess.Popen(cmd, shell=True, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
            try: rc = p.wait(timeout=to)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)      # the whole job, not only its shell
                p.wait(); rc = -9
        st[k] = {"status": "pass" if rc == 0 else "fail", "rc": rc, "end": time.time()}; save(sp, st)
        print("[%s] %s" % (st[k]["status"], cmd), flush=True)
    bad = [k for k in ("%d:%s" % j for j in enumerate(jobs)) if st.get(k, {}).get("status") != "pass"]
    print("done: %d jobs, %d not passing" % (len(jobs), len(bad))); return 1 if bad else 0

if __name__ == "__main__": sys.exit(main(sys.argv[1:]))
