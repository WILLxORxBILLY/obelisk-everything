"""Compiles enum6.c (my code) in a temporary folder and checks its exhaustive result (Jan 1 2027). Usage: python3 -I enum6_check.py
Needs gcc. Writes nothing in the repository."""
import os, subprocess, tempfile, shutil
HERE = os.path.dirname(os.path.abspath(__file__))
tmp = tempfile.mkdtemp(prefix='enum6-')
try:
    subprocess.run(['gcc', '-O2', '-o', os.path.join(tmp, 'enum6'), os.path.join(HERE, 'enum6.c')], check=True)
    out = subprocess.run([os.path.join(tmp, 'enum6')], capture_output=True, text=True, check=True).stdout.split()
finally: shutil.rmtree(tmp, True)
nu, iso, chi, r5, e5, c6, e6 = map(int, out)
ok = (nu, iso, chi, r5, e5, e6) == (32, 1, 1, 720, 0, 0) and c6 > 0
print(f"{'PASS' if ok else 'FAIL'}  Report 19 common audit 3, exhaustive on all 1,024 inputs: U = im(A - I) has {nu} elements and is totally isotropic; the transport's own parity is not identically zero; {r5} five-turn words give A and {e5} of them are even; every even six-turn word must have all actors in b6 + U, and of the {c6} six-turn words there that give A, {e6} are even; so no word shorter than seven turns gives the full extension with even parity, and the seven-turn word attains it (r19_tape.py)")
print("PASS" if ok else "FAIL")
