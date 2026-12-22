# SPDX-License-Identifier: MIT
"""Tracker #28: rerun C0 and C11 (outcomes known from v3) on the fixed package and compare bit for bit."""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import run_protocol as P   # noqa: E402
V3 = os.path.join(os.path.dirname(HERE), "out")
for jid in ["C0"] + [f"C11-{d}" for d in P.DR]:
    new = json.loads(json.dumps(P.run_job(jid, V3)))
    old = P.read_json(os.path.join(V3, jid + ".json"))["result"]
    print(jid, "identical" if json.dumps(old, sort_keys=True) == json.dumps(new, sort_keys=True) else "DIFFERS", flush=True)
