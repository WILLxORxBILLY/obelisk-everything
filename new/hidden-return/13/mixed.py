"""Permit a different endpoint predictor on each orbit. Exact disjoint union of graphs."""
from predict import *

def mixed(raw,cap):
    assert cap>0
    V={};E={}
    for f,_ in choices(cap):
        for s in (0,1):
            v,e=graph(f,s)
            for key,row in e.items():
                name=(s,f,key)
                V[name]=v[key];E[name]=[(s,f,u) for u in row]
    cert=solve_graph(raw,V,E)
    assert cert['status']!='unbounded lag span'
    if 'cycles' in cert:
        cert['blocks']=[]
        for weight,a,c,b in cert['cycles']:
            assert len(a)<=4*2**cap
            d,u=min((rank(w),w) for w in (a,c))
            assert d<=cap
            cert['blocks'].append([d,'A' if u==a else 'C'])
    return cert

def rank(word):
    # Exact shift rank by rational elimination, independent of recurrence enumeration.
    v=[F(1) if u=='+' else F(-1) for u in word]
    basis={}
    for i in range(len(v)):
        row=v[i:]+v[:i]
        for j in sorted(basis):
            if row[j]:row=[x-y*row[j] for x,y in zip(row,basis[j])]
        if not any(row):break
        j=next(j for j,u in enumerate(row) if u)
        basis[j]=[u/row[j] for u in row]
    return len(basis)

def cost(n):
    d=1
    for j in range(2,n+1):
        v=1
        while n%j==0:n//=j;v*=j
        d+=v-1
    return d

def tests():
    x=[0]*10
    z=mixed(x,1)
    assert z['status']=='yes'
    assert all(rank_test(x,1,s)['status']=='no under cap' for s in (0,1))
    y=[0,0,0,0,0,0,1,0,-1,0] # every A has period four but the C endpoint can be constant or alternating
    t=mixed(y,1)
    assert t['status']=='yes'
    y[0]=F(1,10)
    bad=mixed(y,1)
    assert bad['status']=='no'
    # Every integer word requires the pure prime-power modes of its reduced mean denominator.
    from math import gcd
    for n in range(1,13):
        for w in product('+-',repeat=n):
            assert rank(w)>=cost(n//gcd(n,2*w.count('+')-n))
    for p in range(5,28,2):
        assert rank(('+-'*p)[:p])==rank('-'+'+'*(p-1))==p
    save('mixed',[z,t,bad])
    print('Orbit-specific predictions, all 8190 signs through length 12 and sharp growing endpoint ranks checked')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(mixed(json.loads(sys.argv[2]),int(sys.argv[1])),default=str))
