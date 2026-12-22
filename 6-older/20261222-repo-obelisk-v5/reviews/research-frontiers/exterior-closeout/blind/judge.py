import hashlib,json,sys
from pathlib import Path
from math import sqrt
import numpy as np
from numpy.polynomial.legendre import leggauss
from gram import PAIRS, overlap
here=Path(__file__).resolve().parent
key=(here/'sealed/key.json').read_bytes()
assert hashlib.sha256(key).hexdigest()==(here/'public/commitment.txt').read_text().strip()
rows=json.loads(key)['rows']
# Integrate the actual squared six-profile field in the cap, independently of the decoder.
s=np.array([6,7,8,9])/16
means=np.array([float(overlap(p,p)) for p in PAIRS])
gram=np.array([[float(overlap(p,q)) for q in PAIRS] for p in PAIRS])/np.sqrt(np.outer(means,means))
B=np.zeros((8,6))
for j,(i,k) in enumerate(PAIRS): B[i,j]=B[k+4,j]=1
def cap(c):
    t,w=leggauss(8); total=0.
    for u,wu in zip(t,w):
        L=9/32
        depth=L+(u+1)/64
        # The remaining radial region has zero field at these depths.
        a,b=2*L-depth,depth
        for v,wv in zip(t,w):
            r=(a+b)/2+v*(b-a)/2
            amp=0.
            for coef,(i,j),mass in zip(c,PAIRS,means):
                amp+=coef*sum(max(0.,1-(abs(r-h)+abs(depth-h))/(s[j]-s[i])) for h in (s[i],s[j]))/sqrt(mass)
            total+=wu*wv/64*(b-a)/2*r*amp**2
    return total
def decode_coef(c):return min(1.85149884,abs(c))**2/972
tag=sys.argv[1]
pred=json.loads((here/f'public/{tag}-predictions.json').read_text())
powers=json.loads((here/f'sealed/{tag}-nominal.json').read_text())
from decimal import Decimal as D
errors=[]; worst=[];truths=[]
for row,val,(p,m) in zip(rows,pred,powers):
    c=np.array(row['coeff']);truth=cap(c);truths.append(truth)
    assert abs(c@gram@c-1)<3e-14 and abs(truth-c[2]**2/972)<2e-16
    center=float((D(p)-D(m))/D('0.0002'))
    grid=[center-.01,center+.01]
    if abs(center)<.01:grid.append(0.)
    errors.append(abs(float(val)-truth))
    worst.append(max(abs(decode_coef(z)-truth) for z in grid))
for group in [1,2]:
    i,j=[i for i,r in enumerate(rows) if r['pair']==group]
    assert np.max(abs(B@(np.array(rows[i]['coeff'])-np.array(rows[j]['coeff']))))<3e-14
    assert abs(truths[i]-truths[j])>=1/3888
print('Absolute errors:',errors)
print('Worst error over any two allowed port errors:',worst)
print('PASS' if max(errors+worst)<1/7776 else 'FAIL')
if len(sys.argv)>2 and sys.argv[2]=='--reveal':
    for label,row,truth in zip('ABCD',rows,truths):
        print(label,'pair',row['pair'],'true mass',truth,'coefficients',np.round(row['coeff'],8))
