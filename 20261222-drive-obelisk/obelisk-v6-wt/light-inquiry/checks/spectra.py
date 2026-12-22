"""Exact arithmetic against six rows of the CIE 1931 2 degree observer.
CIE (2019), DOI 10.25039/CIE.DS.xvudnb9b. Supply the official CSV as the
optional argument to verify its MD5 and compare the six source rows.
Usage: python3 checks/spectra.py [CIE_xyz_1931_2deg.csv]
"""
from fractions import Fraction as F
from pathlib import Path
import csv, hashlib, io, sys, math, json

DATA = """420,0.134380000000,0.0040000000000,0.645600000000
460,0.290800000000,0.0600000000000,1.669200000000
500,0.004900000000,0.3230000000000,0.272000000000
540,0.290400000000,0.9540000000000,0.020300000000
580,0.916300000000,0.8700000000000,0.001650001000
630,0.642400000000,0.2650000000000,0.000049999990"""
def read(data):
    return {int(row[0]):list(map(F,row[1:])) for row in csv.reader(io.StringIO(data)) if row}
rows = read(DATA)
if len(sys.argv)>1:
    b=Path(sys.argv[1]).read_bytes()
    assert hashlib.md5(b).hexdigest()=='17cca777db64b17170f06f67ce9d3ab7'
    full=read(b.decode())
    assert all(full[i]==rows[i] for i in rows)

def det(a):
    if not a: return F(1)
    return sum((-1)**j*x*det([r[:j]+r[j+1:] for r in a[1:]]) for j,x in enumerate(a[0]))

# Energy in each line is the variable. Assume vacuum wavelength labels.
a=[list(r) for r in zip(*[[1,w]+rows[w] for w in rows])]
d=[(-1)**j*det([r[:j]+r[j+1:] for r in a]) for j in range(6)]
assert all(d) and sum(d)==0
scale=sum(max(0,x) for x in d)
p,q=[[max(F(0),s*x)/scale for x in d] for s in [1,-1]]
def measure(v): return [sum(x*y for x,y in zip(r,v)) for r in a]
assert measure(p)==measure(q) and sum(p)==1 and all(x*y==0 for x,y in zip(p,q))
def line_entropy(v): return -sum(float(x)*math.log2(float(x)) for x in v if x)
def report(v):
    return dict(fraction=[str(x) for x in v],share=list(map(float,v)),energy_weighted_line_entropy_bits=line_entropy(v))
print(json.dumps(dict(wavelength_nm=list(rows),A=report(p),B=report(q),common_E_lambdaXYZ=list(map(float,measure(p))),exact_equality=True),indent=2))
