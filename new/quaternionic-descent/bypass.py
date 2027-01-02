"""Exact integer amplitudes, ordered comparison controls and signed word inversion."""
from bank import V, B, q, eta, actors, here, span, axes
from collections import Counter
from subprocess import check_output
from random import Random
from calibration import J, D
from hashlib import sha256
import sys,json
assert __debug__

def sign(x,y):
    return 1-2*eta(x,y)

def pulse(d,a):
    z=d.copy()
    for x,n in d.items():
        z[x^a]=z.get(x^a,0)+sign(a,x)*n
    return {x:n for x,n in z.items() if n}

def apply(word):
    d={0:1}
    for a in word:
        d=pulse(d,a)
    return d

def branches():
    histogram=Counter()
    for x in actors:
        for p in actors:
            u=apply([x,x,p,p])
            v=apply([p,p,x,x])
            assert u=={x^p:4*sign(p,x)}
            assert v=={x^p:4*sign(x,p)}
            assert (u!=v)==bool(B(x,p))
            assert apply([x,x,p,p,p,p,x,x])=={0:16}
            assert apply([p,p,x,x,p,p,x,x])=={0:16*(-1)**B(x,p)}
            histogram[B(x,p)]+=1
            if x!=p:
                for w in ((x,x,p),(x,p,x),(p,x,x)):
                    assert apply(w)[x]>0
            if B(x,p):
                w=apply([x,p,x^p])
                assert w.get(0)==2 or w=={x:2,x^p:2}
    assert [B(x,39) for x in (1,7)] in ([0,1],[1,0])
    print('four-pulse paired orders',sorted(histogram.items()),'clean eight checked')

def probes():
    table=json.loads((here/'bridge.json').read_text())
    assert table['actors']==actors
    H=table['hidden']
    tested=0
    for x in H:
        for y in H:
            g=x^y
            # m = <J_y tensor J_x>, v = <J_y tensor J_x, J_g>.
            # Correct ordered product J_x J_y using the native bit.
            assert not q(x) and not q(y)
            # Normalized maximally entangled overlap of two real matrices.
            xy=[]
            for i in D:
                j,s=J[y][i]
                k,t=J[x][j]
                xy.append((k,sign(x,y)*s*t))
            def overlap(A,B):
                value=sum(s*t for (i,s),(j,t) in zip(A,B) if i==j)
                assert value%16==0
                return value//16
            m=overlap(J[0],xy)
            assert m==int(x==y) and overlap(xy,J[g])==1
            if g in actors:
                assert sign(x,y)==-sign(y,x)
                # Store sqrt2 times the interference readouts. Include
                # inversion, sign reversal and orthogonal which-path tag.
                for i,j,visibility,delta in [(1,1,1,0),(-1,-1,1,4),
                                                (1,-1,1,2),(1,1,0,2)]:
                    def score(A):
                        return visibility*(i*overlap(A,J[0])+j*overlap(A,J[g]))
                    assert 2+m-score(J[0])-score(xy)==delta
            tested+=1
    print('exact two-port projections',tested)
    return table

def walks(exe,table):
    packet=json.loads(check_output([exe,'run',here/'native-bank.obl']))
    p=packet['payload']
    assert sha256(json.dumps(p,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()==packet['sha256']
    m=p['result']['values']
    transitions=dict(zip(actors,m['whole']['transitions'],strict=True))
    # Two independent routes. Word numerator by left multiplication,
    # adjoint transport only by the native compiler and its sign columns.
    rng=Random(20270102)
    counts=Counter()
    for word in [axes,actors]+[[rng.choice(actors) for _ in range(32)] for j in range(24)]:
        T=list(axes)
        f=[0]*8
        d={0:1}
        for n,a in enumerate(word,1):
            d=pulse(d,a)
            f=[r^m[f'd{a}'][x] for x,r in zip(T,f)]
            T=[transitions[a][x] for x in T]
            R=span(x^y for x,y in zip(axes,T))
            g=min(d)
            assert {x^g for x in d}==set(R)
            counts[len(R)]+=1
            for x,k in d.items():
                assert len(R)*k*k==2**n
                b,c,s=table['bridges'][x]
                assert (b^c,s)==(x,eta(b,c))
            # W J_u = (-1)^f J_Tu W determines every coefficient
            # from the one signed seed returned through the bridge.
            found={g:d[g]}
            for u,v,s in zip(axes,T,f):
                for x,k in list(found.items()):
                    y=x^u^v
                    h=k*sign(x,u)*sign(v,y)*(-1)**s
                    assert h==d[y]
                    found[y]=h
            assert found==d
    assert len(counts)==9
    print('single signed coefficient inversions by support size',sorted(counts.items()))

if __name__=='__main__':
    branches()
    walks(sys.argv[1],probes())
