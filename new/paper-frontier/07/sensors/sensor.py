"""Recompute the 6-bin data from atomic masses, avoiding upstream code."""
import hashlib, json, sys, subprocess
from fractions import Fraction as F
from itertools import product,combinations
from collections import defaultdict,Counter
from pathlib import Path
from math import comb
assert __debug__
def plan(m):
    return [(t,i) for t in range(1,m) for i in range((m+1)//2)
            if m%2==0 or t%2==1 or i<m//2]
def frontier(m,a,b):
    return [(F(comb(t,a-i),2*4**t),t,i) for t,i in plan(m)
            if a+b==t+2*i and i<=a]
def history(m,a,b,c):
    d={(a,b+c):1,(a+1,b+1-c):1}
    for t in range(m):
        assert sum(d.values())==2*4**t
        yield [F(sum(v for (x,y),v in d.items() if max(x,y)<=i),2*4**t) for i in range(m)]
        q=defaultdict(int)
        for (x,y),v in d.items():
            for i,j in ((1,0),(0,1),(-1,0),(0,-1)):
                q[min(m,max(0,x+i)),min(m,max(0,y+j))]+=v
        d=q
def check(m):
    taps=plan(m)
    assert len(taps)==comb(m,2)
    best=[]
    for a,b in combinations(range(m),2):
        A,B=[list(history(m,a,b,k)) for k in [0,1]]
        f=frontier(m,a,b)
        assert f==[(A[t][i],t,i) for t,i in taps if A[t][i] and not B[t][i]]
        best.append(max(f))
        if m==5:
            for name,M in [('aligned',A),('crossed',B)]:
                assert M==[list(map(F,row)) for row in six['six_bin_controls'][len(best)-1][name]]
        assert all(A[t]==B[t] for t in range(b-a)) and A[b-a]!=B[b-a]
    assert min(best)[0]==F(1,2*4**(m-1))
    return best

def source():
    w=list(product([0,1],repeat=4))
    f=lambda u,v,r,s:(u^r,r,v^s,s)
    bit=lambda x:sum(x)%2
    enc=[f(*c) for c in w]
    assert len(set(enc))==16 and all(bit(c[:2])==bit(x) for c,x in zip(w,enc))
    for i in range(4):
        assert Counter(x[:i]+x[i+1:] for x in enc if bit(x)==0)==Counter(x[:i]+x[i+1:] for x in enc if bit(x))
    h='model Wire {\n  port [lo, hi]\n  compare = [[0,1],[1,0]]\n}\n'
    for j,key in enumerate('abcd'):
        h+='read '+key+' = '+str([x[j] for x in enc])+'\n'
    h+='read target = '+str([bit(c[:2]) for c in w])+'\n'
    h+='read u = other(a,b)\nread v = other(c,d)\nread cycle = other(u,v)\n'
    h+='prove covers([a,b,c,d],target)\nprove covers([u,v],target)\nprove covers(cycle,target)\nprove covers(target,cycle)\n'
    h+='refute covers(cycle,u)\n'
    for tr in combinations('abcd',3):h+='refute covers(['+','.join(tr)+'],target)\n'
    return h
def coherent():
    # States scaled by 10*dimension. Compare exact matrix entries after the
    # ancilla extension and every single-edge erasure for the two labels.
    w=list(product([0,1],repeat=4))
    def inverse(a,b,c,d):
        return a^b,c^d,b,d
    pairs=0
    for r,z in product(range(11),repeat=2):
        if r*r+z*z>100:
            continue
        pairs+=1
        for t in [-1,1]:
            for x,y in product(w,repeat=2):
                old,new=inverse(*x),inverse(*y)
                rho=(10+t*z*(-1)**sum(old[:2]))*(old==new)+r*(old[0]!=new[0] and old[1:]==new[1:])
                sigma=(10+t*z*(-1)**sum(x))*(x==y)+r*(x[0]!=y[0] and x[1:]==y[1:])
                assert rho==sigma
                if x==y:
                    for j in range(4):
                        alt=list(x)
                        alt[j]^=1
                        assert sigma+10+t*z*(-1)**sum(alt)==20
    print(pairs,'spin controls, two signs, full matrix entries and every one-edge erasure checked')
    count=0
    for r,z in product(range(11),range(10)):
        if r*r+z*z>100:
            continue
        for x,wv in product(range(-10,11),repeat=2):
            if x*x+wv*wv>100:
                continue
            # Clear denominators in the effect inequality.
            d=100-z*z
            gap=d*((100+r*x)**2-z*z*wv*wv)-100*(d+r*x)**2
            assert gap==z*z*((d-r*r)*x*x+d*(100-x*x-wv*wv))>=0
            count+=1
    print(count,'exact effect comparisons')

if __name__=='__main__':
    if sys.argv[1:]==['obl']:
        print(source(),end='')
        raise SystemExit
    coherent()
    w=Path('six.json')
    data=w.read_bytes() if w.exists() else subprocess.check_output(['git','show','b2371b26c67a71e43b98698e79f5e2e7bc29f05b:new/paper-frontier/07-walk/six.json'])
    assert hashlib.sha256(data).hexdigest()=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
    six=json.loads(data)
    assert list(map(list,plan(5)))==six['row_ti']
    A=[[F(x,d) for x in row] for row,d in zip(six['integer_rows'],six['tick_denominators'])]
    for k,c in enumerate(six['six_bin_controls']):
        assert [row[k]/2 for row in A]==list(map(F,c['installed']))==[F(c['aligned'][t][i])-F(c['crossed'][t][i]) for t,i in plan(5)]
    inv=[list(map(F,row)) for row in six['physical_inverse']]
    assert all(sum(a*b for a,b in zip(row,col))==(i==j) for i,row in enumerate(inv) for j,col in enumerate(zip(*A)))
    print('6 bins, physical inverse maximum row l1',max(sum(map(abs,row)) for row in inv))
    for m in range(2,14):
        r=check(m)
        print('cuts',m,'controls',len(r),'minimum best click',min(r)[0])
        if m==5:print([(str(p),t,i) for p,t,i in r])
    assert max(frontier(20,1,17))==(F(18,2*4**18),18,0)
    assert source()==Path('Wire.obl').read_text()
    print('Wire.obl regenerated, hidden label balanced on every three-edge fibre')
