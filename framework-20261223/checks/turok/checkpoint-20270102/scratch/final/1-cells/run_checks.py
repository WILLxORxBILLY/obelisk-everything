"""Runs every check of the finite ghost model: python3 run_checks.py  (needs numpy, scipy, sympy)."""
import subprocess, sys
for f in ('check_cells_and_words.py', 'check_theorem_and_time.py', 'check_reversal_and_field.py', 'check_real_field.py'):
    print('==', f, flush=True); subprocess.run([sys.executable, f], check=True)
