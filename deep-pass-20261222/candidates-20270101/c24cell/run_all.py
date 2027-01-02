"""Reruns every check in this folder and rewrites its .log file. Run: python3 run_all.py"""
import os, subprocess, sys, time
here = os.path.dirname(os.path.abspath(__file__))
scripts = ["c1_geometry_equivalences.py", "c2_thresholds.py", "c3_min_cardinality.py", "c4_outcome_determinism.py",
           "c5_frame_hierarchy.py", "c6_two_qubit.py", "draw_figure.py", "make_results.py"]
bad = 0
for s in scripts:
    t0 = time.time()
    with open(os.path.join(here, s.replace(".py", ".log")), "w") as fh:
        r = subprocess.run([sys.executable, "-I", os.path.join(here, s)], cwd=here, stdout=fh, stderr=subprocess.STDOUT)
    print(f"{s}: exit {r.returncode} ({time.time()-t0:.0f}s)")
    bad += r.returncode != 0
sys.exit(1 if bad else 0)
