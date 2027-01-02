#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 cert.py
python3 replay.py
python3 - <<'PY'
from fractions import Fraction as Q
from pathlib import Path
# Replay's streaming coverage test must reject an overlapping leaf.
src=Path('replay.py').read_text()
p=src.rindex('\nscan()')
d={}
exec(src[:p],d)
import io
mesh=Path('mesh.csv').read_text().splitlines(True)
d['open']=lambda f: io.StringIO(''.join(mesh[:2]+mesh[1:2]))
try:d['scan']()
except AssertionError: print("PASS duplicate box rejected")
else:raise SystemExit("FAILED negative control")
# Pin first-order versus second-order cost at a W mark with m=0.
q=Q(1,2)
for x in [Q(1,10),Q(1,100),Q(1,1000)]:
    H=Q(280626,1000000)
    G=H-Q(46,1000)
    bare=H*x*x/(3*G)
    h=Q(999,1000)*x
    lit=q*h+Q(68,100)*h*h
    assert 0<bare<Q(42,100)*x*x<lit
    print("W, m=0, d",x,"raw",bare,"envelope",Q(42,100)*x*x,"endpoint",lit)
# An exact signed increment with a negative row payment.
e=Q(-1,100)
a=Q(54,1000)
b=Q(46,1000)
k=Q(1,3)
assert -k*e+(k+a)*e==a*e < -b*e
print("PASS sign-sensitive debit and incident-contact controls")
PY
python3 obstruction.py
lean -j1 Angular.lean
