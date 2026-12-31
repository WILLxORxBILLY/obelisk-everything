"""Exact simultaneous Walsh-clock check. No complex floating point."""
from fractions import Fraction as Q
from pathlib import Path
import json,sys
from cones import audit
def save(name,doc):
    p=Path('certificates/'+name+'.json')
    b=(json.dumps(doc,separators=(',',':'),sort_keys=True,default=lambda x:int(x))+'\n').encode()
    if '--write' in sys.argv:p.write_bytes(b)
    assert p.read_bytes()==b,p
def mul(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c)
def cay(t):
    return Q(10**8-t*t,10**8+t*t),Q(20000*t,10**8+t*t)
def norm(x):return sum(a*a for a in x)
def clock():
    m=[64,64,54]
    v=[-6468,-6120,4207]
    w=[(5007,2771),(1699,5140),(-5046,-3690)]
    h=[0,3562,-13013]
    z=list(map(cay,h))
    assert all(norm(x)==1 for x in z)
    t=sum(Q(64*a*a,r) for a,r in zip(v,m));b=sum(map(norm,w))
    word=[(a,Q(0)) for a in v]
    def sign(i,j):return (-1)**((i&j).bit_count())
    assert all(sum(sign(i,k)*sign(j,k) for k in range(64))==64*(i==j)
               for i in range(64) for j in range(64))
    rows=[]
    for k in range(7):
        row=[]
        for i in range(64): # XOR with true label
            code=[Q(sum(sign(i,j) for j in range(r)),r) for r in m]
            y=[tuple(c*z for z in a) for c,a in zip(code,word)]
            x=[mul(o,a) for o,a in zip(w,y)]
            before=norm([sum(f) for f in zip(*x)])/(t*b)
            after=sum(map(norm,y))/t-before
            assert min(before,after)>=0
            row.append([before,after])
        assert sum(map(sum,row))==1 and row[0][int(k>0)]>Q(9,11)
        rows.append(row);word=[mul(x,y) for x,y in zip(z,word)]
    scores=[row[0][int(k>0)] for k,row in enumerate(rows)]
    mis=[1-sum(row[0]) for row in rows];assert len(set(mis))==1
    print('64 XOR offsets, seven full probability rows verified. Success floors in billionths',
          [int(x*10**9) for x in scores])
    return dict(sizes=m,signal=v,read=w,slopes=h,rows=[[[str(a),str(b)] for a,b in l] for l in rows],
                success=list(map(str,scores)),siteLoss=str(mis[0]))
if __name__=='__main__':
    obj=clock()
    p,d,rows,up=audit()
    obj.update(lower=6*d,upper=sum(obj['sizes'])*6,dualPrice=str(p),
               cells=[[r[0],r[1],str(u)] for r,u in zip(rows,up)])
    save('clock',obj)
