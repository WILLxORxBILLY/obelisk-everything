# SPDX-License-Identifier: MIT
"""Tracker #28: C12 start 1 under the tent, run to completion with the fixed package (timing only;
the protocol rerun under v4 is separate). Writes c12_1_tent-output.json beside this file."""
import json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import run_protocol as P   # noqa: E402
m = P.load_package()
w0, c0 = time.time(), time.process_time()
res = P.job_C12(m, 0, "tent")
out = {"wall": time.time() - w0, "cpu": time.process_time() - c0, "status": res["status"], "time": res["time"],
       "steps": res["steps"], "initial": res["initial"], "final": res["final"], "max_increase": res["max_increase"],
       "landed": res["landed"], "blobs": {k: P.blob_id(os.path.join(P.PKG, k))[:12] for k in P.PINS}}
json.dump(out, open(os.path.join(HERE, "c12_1_tent-output.json"), "w"), indent=1)
print(json.dumps(out))
