"""Minimum period of exact stationary finite-window replays, checked by denominator propagation."""
from fractions import Fraction as Q
from math import lcm
from pathlib import Path
import sys,io,csv,json
if not __debug__:raise RuntimeError('assertions required')

def v2(x):
    assert x>0
    return (x&-x).bit_length()-1

def audit(key,groups,p,n,rows):
    N=sum(groups)
    assert sum(x*y for x,y in zip(groups,p))==1
    D=lcm(*(x.denominator for x in p))
    r=min(v2(int(x*D)) for x,k in zip(p,n) if k==512)
    # Exact step. Keep a common denominator for all paths ending at one representative
    # of each symmetry class. Incoming probabilities can be multiplied by a common
    # factor because permuting words inside a class preserves the full path law.
    def scan(m):
        state=[N*a for a in m]
        for k in range(1,13):
            yield lcm(*state)
            new=[]
            for j,b in enumerate(m):
                d=1
                for i,a in enumerate(m):
                    reset=p[i]*p[j]/b
                    if i!=j or groups[i]*a>1:
                        d=lcm(d,(reset/state[i]).denominator)
                    if i==j:
                        d=lcm(d,((1-p[i]+reset)/state[i]).denominator)
                new.append(d)
            state=new
    e=max(0,9-r)
    s=max(0,9-2*r)
    for k,(names,raw) in enumerate(zip(scan([1]*len(n)),scan(n)),1):
        assert names==N*D**(2*(k-1))
        assert raw==lcm(N*512,names*2**(0 if k==1 else 2*e+(k-2)*s))
        rows.writerow((key,k,D,r,names,raw,(names-1).bit_length(),(raw-1).bit_length()))
        if k==2:print(key,'D',D,'r',r,'names',names,'raw',raw)

path=Path(__file__).resolve().parent/'atlas'
data=json.loads((path/'data.json').read_text())
out=io.StringIO()
rows=csv.writer(out,lineterminator='\n')
rows.writerow(['law','length','denominator','active_v2','names','raw','name_bits','raw_bits'])
for obj in data['sourceLaws']:
    audit(obj['key'],data['groups'],list(map(Q,obj['p'])),[1,1,512],rows)
# Include both sides of the r=4/5 and 8/9 thresholds. Also odd denominator, unequal ranks.
for j in range(11):
    a=[1,2,2**j]
    audit('control'+str(j),[1]*3,[Q(z,sum(a)) for z in a],[1,1,512],rows)
for j in [0,5,8,9]:
    a=[1,2,2**j,3*2**(j+1)]
    audit('split'+str(j),[1]*4,[Q(z,sum(a)) for z in a],[1,1,512,512],rows)
f=path/'periods.csv'
if '--build' in sys.argv:f.write_text(out.getvalue())
assert f.read_text()==out.getvalue()
print('PASS')
