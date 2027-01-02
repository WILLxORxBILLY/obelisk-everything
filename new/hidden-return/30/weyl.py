"""Integral chart change on the original grades and small-restriction sieve."""
from pathlib import Path
from itertools import permutations,combinations,product
from math import prod,comb
from collections import Counter
import sys,json
sys.path[:0]=['../28','../29']
from cells import E,V,O,B,turn,even
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def code(v):
    # Doubled representatives modulo 4L, L the E8 lattice
    d=v[0]//2%2
    return tuple((x-2*d)%4 for x in v)+(sum(v)%8,)
def lift():
    roots=[]
    for a,b in combinations(range(8),2):
        for j in [2,-2]:
            roots.append(tuple(2*(i==a)+j*(i==b) for i in range(8)))
    roots+=[(1,)+x for x in product([-1,1],repeat=7) if prod(x)==1]
    assert len(roots)==120
    for r in roots:assert code(r)==code([-v for v in r])
    assert len(set(map(code,roots)))==120
    # Choose representatives with exactly the eight comparison rows
    def match(w):
        n=len(w)
        if n==8:return w
        for v in (roots if w else roots[:1]):
            if v not in w and all(dot(u,v)//4%2==B[E[i]][E[n]] for i,u in enumerate(w)):
                h=match(w+[v])
                if h:return h
    frame=match([])
    chart={code([sum(v[j]for i,v in enumerate(frame) if x>>i&1) for j in range(8)]):x for x in V}
    assert len(chart)==256
    root={chart[code(v)]:v for v in roots}
    assert sorted(root)==O
    for i,v in root.items():
        for j,u in root.items():
            w=[h-(dot(u,v)//4)*k for h,k in zip(u,v)]
            assert chart[code(w)]==turn(i,j)
    pt=chart[code([4]+[0]*7)]
    assert pt in even and all(B[pt][i]==int(1 in v) for i,v in root.items())
    r=set(E);sizes=[len(r)]
    while True:
        t=r|{turn(i,j)for i in r for j in r}
        if t==r:break
        r=t;sizes.append(len(r))
    assert sorted(r)==O
    # Eight orthogonal roots: two choices per disjoint pair
    frame8=[chart[code(v)] for j,v in enumerate(roots[:56])if (j//2)in [0,13,22,27]]
    assert len(frame8)==8 and not any(B[i][j] for i in frame8 for j in frame8)
    for i in V:
        u=i
        for j in frame8:u=turn(j,u)
        assert u==i
    return dict(root=root,frame=frame,pt=pt,frame8=frame8,sizes=sizes)
def orbits(items):
    left=set(items)
    out=[]
    while left:
        q=[min(left)];left.remove(q[0])
        for a,b in q:
            for j in E:
                y=turn(j,a),turn(j,b)
                if y in left:left.remove(y);q.append(y)
        out.append(len(q))
    return sorted(out)
def part(n,k=None):
    if n==0:yield []
    else:
        for j in range(min(n,k or n),0,-1):
            for p in part(n-j,j):yield [j]+p
def irrep(p):
    n=sum(p);content=sum(j-i for i,k in enumerate(p) for j in range(k))
    h=prod(k-j+sum(j<t for t in p[i+1:]) for i,k in enumerate(p) for j in range(k))
    d=prod(range(1,n+1))//h
    t=content*d//comb(n,2)
    return [d,t]
def sieve():
    assert [p for p in part(7) if irrep(p)[0]<=6]==[[7],[6,1],[2,1,1,1,1,1],[1]*7]
    rows=[]
    for typ,ps in [('two sets',[[8],[7,1],[6,2]]),('oriented',[[7,1],[6,1,1]]),
                   ('four plus',[[8],[6,2],[4,4]]),('four minus',[[7,1],[5,3]])]:
        terms=[irrep(p)for p in ps]
        keep=[]
        for w in product([-1,0,1],repeat=len(ps)):
            d,t=(sum((1+int(z==0))*p[j] for p,z in zip(terms,w))for j in (0,1))
            if d>=50:continue
            if t==sum(z*p[0] for p,z in zip(terms,w)):
                keep.append([d,t,w,120*t%d==0])
        rows.append([typ,terms,keep])
    assert [[d,t]for _,_,l in rows for d,t,w,s in l if s]==[[35,21],[28,14]]
    assert not any(abs(7*a+20*b+21*c)==24 for a,b,c in product([-1,1],repeat=3))
    return rows
def parts(domain,maps):
    left=set(domain);groups=[]
    while left:
        q=[min(left)];left.remove(q[0])
        for x in q:
            for p in maps:
                y=p(x)
                if y in left:q.append(y);left.remove(y)
        groups.append(q)
    return groups
def verify_blocks(root):
    def rep(x):return x^255 if x>127 else x
    def a(x):return rep(((x<<1)&126)+((x>>6)&1)+(x&128))
    def b(x):return rep((x&124)+((x&1)<<1)+((x&2)<<6)+(x>>7))
    masks=[x for x in range(128)if x.bit_count()%2==0]
    rows={i:sorted(map(len,parts(masks,[a,lambda x:b(x)^i])))for i in masks if not i^b(i)^b(b(i))}
    assert rows=={0:[1,28,35],3:[64],125:[64],126:[8,56]}
    rev={code(r):i for i,r in root.items()}
    def match(x):
        if x in root:return root[x]
        i=next(i for i in root if x^i in root)
        return [z+w for z,w in zip(root[i],root[x^i])]
    full={x:match(x)for x in range(256)}
    rev={code(v):x for x,v in full.items()}
    assert len(rev)==256
    def operate(x,i):
        return rev[code([(-1 if k in (0,i)else 1)*y for k,y in enumerate(full[x])])]
    flips=[lambda x,i=i:operate(x,i)for i in range(1,8)]
    sing=parts(even,flips);charged=parts(O,flips)
    assert sorted(map(len,sing))==[1]+[2]*35+[64] and sorted(map(len,charged))==[2]*28+[64]
    assert all(len({tuple(j for j,a in enumerate(full[x])if abs(a)==2)for x in q}|{tuple(j for j,a in enumerate(full[x])if not a)for x in q})<=2 for q in sing if len(q)==2)
    assert len(parts(O,[lambda x,i=i:i if not B[x][i] else x for i in O]))==1
    return rows
if __name__=='__main__':
    z=lift()
    z["affine"]=verify_blocks(z["root"])
    z['orb']=[orbits(product(S,repeat=2)) for S in [even,O]]
    assert z['orb']==[[135,8640,9450],[120,6720,7560]]
    z['table']=sieve()
    print('Doubled E8 chart, 14400 turns, orthogonal product, pair orbits',z['orb'])
    print('Restriction, trace and class-sum sieve',z['table'])

def one_release(root):
    # Realize one answer via diagonal trace-free subspaces on the norm-four frame.
    import numpy as np
    from fractions import Fraction as Q
    n=8
    e=np.eye(n,dtype=np.int64)
    # doubled norm-four representatives, one line per antipodal pair
    lines=[4*r for r in e]
    for s in combinations(range(n),4):
        for signs in product([-2,2],repeat=3):
            v=np.zeros(n,dtype=np.int64)
            v[list(s)]=[2,*signs];lines.append(v)
    for i in range(n):
        for tail in product([-1,1],repeat=7):
            v=np.array([1,*tail]);v[i]*=3
            if sum(v)%4==0:lines.append(v)
    st=code
    m={}
    for x in even:
        a=next(i for i in O if i^x in O)
        m[st(np.array(root[a])+np.array(root[a^x]))]=x
    sets={x:[] for x in even}
    for v in lines:sets[m[code(v)]].append(v)
    x=np.array([sets[i]for i in even])
    assert x.shape==(135,8,8) and (x@x.transpose(0,2,1)==16*e).all()
    a=np.array([root[i]for i in O])
    # (v . r)^2 for unit normalized vectors, over 128
    y=(x@a.T)**2
    assert (y.sum(1)==128).all()
    m4=(y*y).sum(1)
    hits=np.array([[B[i][j]for j in O]for i in even])
    assert (m4==2048+6144*(1-hits)).all()
    for p in [0,1]:
        l=Q(1,8) if p else Q(1,2)
        prob=Q(104,225)+Q(1,8)-Q(1,2)*2*(1-l)/7+Q(77,360)*(8*l-1)/49
        assert prob==Q(104 if p else 119,225)
    assert Q(104,225)+Q(1,8)-Q(1,2)>0 and Q(105,225)+Q(1,8)+Q(77,360)<1
    print('35-level predecessor, 1080 norm-four lines and 16200 exact single-sign responses.')
    z['norm4']={k:v.tolist() for k,v in zip(even,x)}
if __name__=='__main__':
    one_release(z['root'])
    Path('data/lift.json').write_text(json.dumps(z,separators=(',',':'))+'\n')
