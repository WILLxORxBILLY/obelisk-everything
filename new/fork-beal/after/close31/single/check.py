"""First-gate collision certificates.  Python 3.10+, from this directory."""
from collections import Counter
from itertools import product
from pathlib import Path
import json
import sys
sys.path.insert(0, str(Path('../../closure21').resolve()))
from native import array, run, save

def dot(a,b):
    return (a&b).bit_count()%2

profiles=json.loads(Path('../../rigid30/profiles.json').read_text())
def target(x):
    return sum(((x >> i)&3)==0 for i in range(2,12,2))%2
def admitted(i):
    return {t*4+h for t,m in enumerate(profiles[i]['h']) for h in range(4) if m>>h&1}

def shifts(i):
    E=admitted(i)
    X={x for x in E if x^1 in E}
    S=set()
    for p in range(1,4096):
        found=set()
        for x in X:
            if x^p in X:
                found.add(target(x)^target(x^p))
                if len(found)==2:break
        if len(found)<2:
            assert found
            S.add(p)
    print('profile',i,'occupied',len(E),'s-endpoints',len(X),'candidate shifts',len(S))
    return S

def triple9(S):
    """Three full singleton sites. Quotient p by independent GL(2) on t
    and the involution of h fixing s. No other symmetry reduction."""
    assert S=={1,2,3}|{x for x in range(256) if (x&2) and all(x>>k&3 for k in (2,4,6))}
    E={x for x in admitted(9) if x<256}
    # Collision of two positions gives one equation on three shared slopes.
    allowed=[[sum(1<<i for i in range(8) if dot(x,i)==w) for w in range(2)]for x in range(8)]
    counts=Counter()
    survivors=[]
    for p,c in product((2,86),sorted(S)):
        q=p^c
        if not q or c==1:continue
        for d in sorted(x^p for x in S if x^p^c in S):
            if d in (0,p,c,q) or 1 in (d,p^d,c^d):continue
            # Coordinates (V,U,feed), with optional independent s-coordinate.
            W=[p*(i&1)^q*(i>>1&1)^d*(i>>2&1)for i in range(8)]
            if 1 in W:
                assert W.index(1) in (2,6)
            else:
                W += [a^1 for a in W]
            counts[p,len(W)]+=1
            # Shared unknown correction vector on the three directions.
            # In the third slot absorb the output coefficient of this gate.
            slope=255
            scan=set()
            for a in range(256):
                if a in scan:continue
                scan.update(a^y for y in W)
                H=[(i,target(a^e))for i,e in enumerate(W) if a^e in E]
                if len(H)<2:continue
                possible=0
                for u,v in product(range(2),repeat=2):
                    # Hold earlier products fixed. Actual U,V may have
                    # arbitrary offsets here. Two equal keys demand equality.
                    groups={}
                    good=slope
                    for i,t in H:
                        U=(i>>1^i>>3^u)&1
                        V=(i^v)&1
                        key=(i>>2)^U*V
                        k,w=groups.setdefault(key,(i,t))
                        if k!=i:
                            assert i^k<8
                            good &= allowed[i^k][t^w]
                            if not good:break
                    possible|=good
                    if possible==slope:break
                slope=possible
                if not slope:break
            if slope:survivors.append((p,q,d,slope))
    print('9 tests by (p,flat size)',sorted(counts.items()),'surviving',len(survivors))
    assert not survivors
    return sorted(counts.items())

def line(S):
    score=lambda x:int((x>>2)==0)
    A={x for x in range(16) if x<4 or x&2==0}
    B={1,2,3,4,8,12}
    assert S=={1,2,3,6,7,10,11,14,15}
    for j,k in [(5,2),(11,3),(21,4)]:
        E=admitted(j)
        for T in range(256):
            expected=A if any((T>>i&3)==0 for i in range(0,2*k,2)) else B
            assert {x for x in range(16)if (16*T+x) in E}==expected
    counts=Counter()
    orientations=0
    survivors=[]
    for p,c in product(sorted(S),repeat=2):
        q=p^c
        if not q:continue
        for d in sorted(x^p for x in S if x^p^c in S):
            if not d:continue
            L={j*p^r*q^k*d^i for j,r,k,i in product(range(2),repeat=4)}
            cosets=[{x^i for i in L} for x in range(16) if x==min(x^i for i in L)]
            for U,V in product(range(1,16,2),range(0,16,2)):
                if dot(U,p) or not dot(U,q) or dot(U,d):continue
                if not dot(V,p) or dot(V,q) or dot(V,d):continue
                for l,w in product(range(16),range(2)):
                    counts['tested']+=1
                    def check(X):
                        valid=[]
                        for u,v in product(range(2),repeat=2):
                            Y={}
                            for x in sorted(X):
                                a,b=dot(U,x)^u,dot(V,x)^v
                                key=x^(a*q)^(b*p)^((a*b)*d)
                                val=score(x)^dot(l,x)^(a*b*w)
                                if Y.setdefault(key,val)!=val:break
                            else:valid.append((u,v,Y))
                        return valid
                    ac=[check(A & P)for P in cosets]
                    if not all(ac) or not all(check(B & P)for P in cosets):continue
                    assert len(L)==8 and q in (1,1^d)
                    counts['q=s' if q==1 else 'q=s+d']+=1
                    survivors.append((p,q,d,U,V,l,w))
                    if q!=1:continue
                    assert not l&1 and d>>2 and p&2 and not d&2
                    for C,X in zip(cosets,ac):
                        for u,v,Y in X:
                            for x in sorted(C & {0,4,8,12}):
                                a,b=dot(U,x)^u,dot(V,x)^v
                                # Substitute zero for the paid product.
                                key=x^(a*q)^(b*p)
                                assert key in Y and Y[key]==score(x)^dot(l,x)
                                orientations+=1
    assert counts['q=s']==counts['q=s+d']==768
    print('low nibble',sorted(counts.items()),'forced zero-substitutions',orientations)
    return survivors

def polar(x):
    return ((x&0x155)<<1)|((x&0x2aa)>>1)

def pivots(k):
    """Residual n=3,4 first-gate tests with T restricted to k line pairs.
    Free pairs are omitted by the projection argument in the proof."""
    m=4**k
    E=[x for x in range(m) if any((x>>i&3)==0 for i in range(0,2*k,2))]
    X=[{},{}]
    for p in range(1,m):
        pairs=[x for x in E if x^p in E]
        assert pairs
        # Every unconditioned polar value occurs, for the projection step.
        assert {dot(polar(p),x) for x in pairs}=={0,1}
        for u in range(1,m):
            if dot(u,p):continue
            vals=[set(),set()]
            for x in pairs:
                vals[dot(u,x)].add(dot(polar(p),x))
            assert all(vals)
            for b in [0,1]:
                if len(vals[b])<2:X[b].setdefault(u,[]).append(p)
    D={}
    for u,P in X[0].items():
        for p,r in product(P,X[1].get(u,[])):
            if p==r:continue
            rows=D.setdefault(p^r,set())
            rows.add((p,u,0))
            rows.add((r,u,1))
    cnt=0
    for d,rows in D.items():
        for (p,u,a),(q,v,b) in product(rows,repeat=2):
            if not dot(u,q) or not dot(v,p):continue
            if all((p^q^(i*d)) in X[a^b^i^1].get(u^v,[])for i in range(2)):
                cnt+=1
    print('triggers',k,'one-direction rows',sum(map(len,D.values())),'joint rows',cnt)
    assert cnt==0
    return sum(map(len,D.values()))

def native():
    # Actual profile 9 with the other two pairs fixed at value zero.
    E=sorted(x for x in admitted(9) if x<256)
    b=['model Triple { case '+str(len(E))+' }','read one = '+array([1]*len(E))]
    bits=[[x>>i&1 for x in E]for i in range(8)]
    for i,v in enumerate(bits):
        b.append('read x'+str(i)+' = '+array(v))
    for i in (2,4,6):
        b.append(f'read g{i} = change(other(one,x{i}),other(one,x{i+1}))')
    b+=['read ask = '+array([target(x) for x in E]),
        'read paid = other(g2,other(g4,g6))',
        'read same = other(paid,ask)',
        'refute covers([x0,x1],ask)',
        'refute derive([x0,x1],ask)',
        'prove covers([x2,x3,x4,x5,x6,x7],ask)',
        'prove derive([g2,g4,g6],ask)',
        'prove force(one,1,same,0)',
        'prove force(paid,0,ask,0)',
        'prove force(paid,1,ask,1)']
    vals,receipt=run(Path(sys.argv[1]),'Triple','\n'.join(b)+'\n')
    assert vals['paid']==vals['ask']==[target(x) for x in E]
    print('actual rows',len(E),'positive',sum(vals['ask']),'reversals',7)
    return dict(rows=E,answer=vals['ask'],receipt=receipt)
if __name__=='__main__':
    S={i:shifts(i) for i in (5,9,11,21)}
    assert S[5]==S[11]==S[21]
    counts=triple9(S[9])
    out=line(S[11])
    P=[pivots(n)for n in [3,4]]
    save('data.json',dict(shifts={str(i):sorted(s)for i,s in S.items()},
         three=counts,low_nibble=out,pivots=P,native=native()))
