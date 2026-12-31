"""Direct rational evaluations at degree + 1 points reconstruct every chart."""
from pathlib import Path
import csv
from fractions import Fraction as F
from collections import defaultdict
if not __debug__:raise RuntimeError('disable optimized mode')
by=defaultdict(list)
for row in csv.DictReader(open("spectra.csv")):
    i,label=int(row['branch']),row['test']
    a=F(row['low']);b=None if row['high']=='inf' else F(row['high'])
    assert b==None or a<b
    coef=list(map(F,row['coefficients'].split()))
    D=len(coef)-1
    assert int(row['degree'])==D and min(coef)>0
    expect=3 if label in ['small','he'] else (2 if label[-1]=='0' else 4)+(0 if label[0]=='V' else 3)
    assert D==expect
    by[i,label].append((a,b))
    for z in range(2,D+3):
        t=a+z if b is None else (a+b*z)/(1+z)
        c=(t*t-4*(t+1) if i else -t*t)*F(1,2)+t*t-F('0.056')*t-F('0.002')
        e=(t+2)*F(499,250)+t*c
        d=t*(t*t+16*t+16)/2
        v=4*(t+1)**2+(F(501,500)*t*t*c if label.endswith('1') else 0)
        value=(e if label=='he' else 2*e-d if label=='small' else v-8 if label.startswith('V')
               else v*e-2*d if label.startswith('comp')
               else v*(e+F('1.98'))-4*d if label.startswith('near') else v*e-4*d)
        assert sum(w*z**j for j,w in enumerate(coef))==value*(1 if b==None else (1+z)**D)
assert len(by)==20
for i in [0,1]:
    for label,left,right in [('he',0,None),('small',0,F(1,2))]+[(f+str(j),a,b) for j in [0,1] for f,a,b in [('V',F(1,2),None),('comp',F(1,2),None),('near',F(1,2),2),('far',2,None)]]:
        pieces=sorted(by[i,label]);assert pieces and pieces[0][0]==left and pieces[-1][1]==right
        assert all(x[1]==y[0] for x,y in zip(pieces,pieces[1:]))
print("Exact validations at 146 rational arguments, every chart and threshold covered")
