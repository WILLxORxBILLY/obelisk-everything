"""Compiles enum5.c (my code) in a temporary folder and checks its exhaustive count (Jan 1 2027). Usage: python3 -I enum5_check.py
Needs gcc. Writes nothing in the repository."""
import os, subprocess, tempfile, shutil
HERE = os.path.dirname(os.path.abspath(__file__))
tmp = tempfile.mkdtemp(prefix='enum5-')
try:
    subprocess.run(['gcc', '-O2', '-o', os.path.join(tmp, 'enum5'), os.path.join(HERE, 'enum5.c')], check=True)
    out = subprocess.run([os.path.join(tmp, 'enum5')], capture_output=True, text=True, check=True).stdout.split()
finally: shutil.rmtree(tmp, True)
bases, realize, all_even, par63 = map(int, out)
ok = (bases, realize, all_even, par63) == (9999360, 720, 0, 720)
print(f"{'PASS' if ok else 'FAIL'}  Report 19 common audit 3, exhaustive: of the {bases} ordered bases of the displacement space U, exactly {realize} five-turn words reproduce the clean transport (the six sets, found without Blueprint's equality case); {par63} of them have moved parity mask 63 and {all_even} have even parity on every clean input, so five turns cannot repair the parity and six are necessary (and suffice, r19_tape.py)")
print("PASS" if ok else "FAIL")
