"""Exact positive turns and counterexamples in the ordered product model.
A,B,C,T are position names for the diagrams. The selector never reads them."""
from pathlib import Path
import sys,json,itertools
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'contact'))
from gate import ROSTER, SIG, ALL, B, C, literal, mul, dot, save, inv
from functools import reduce

pairs=list(itertools.combinations(range(4),2))
orders=list(itertools.permutations(range(4),2))
labels='ABCT'
def edge(i,j):return labels[i]+labels[j]
def table(z):return sum(dot(z[i],z[j])<<p for p,(i,j) in enumerate(pairs))
def seed(bank):
    a,b,t=[(v,m)for v,m in zip(ROSTER[bank][:3],SIG)]
    return (a,b,mul(a,b),t)
def step(z,p,inverse=False):
    i,j=p
    if not dot(z[i],z[j]):return z
    return z[:j]+(mul(z[j],z[i],inverse),)+z[j+1:]
def trace(z,w):
    path=[z]
    for a in w:path.append(step(path[-1],a))
    return path
def productive(z):
    g=table(z)
    for a in orders:
        y=step(z,a)
        if table(y)&~g:yield a,y
def find(z):
    root=table(z);circuits=[];tails=[]
    def visit(x,path,word):
        for a,y in productive(x):
            u=table(y);w=word+[a]
            if u==root:circuits.append(w)
            if u not in path:visit(y,{**path,u:y},w)
            elif path[u]==y:tails.append((w,list(path).index(u)))
    visit(z,{root:z},[])
    return circuits,tails

def classify(z,w):
    y=trace(z,w)[-1]
    if any(a!=b for (a,_),(b,_) in zip(y,z)):return 'table'
    if y==z:return 'signed'
    assert sum(a!=b for a,b in zip(y,z))==1 and all((a^b) in (0,ALL) for (_,a),(_,b) in zip(y,z))
    return 'grade'

def guard(z):
    # Intrinsic test on ordered inputs. Use only if their products/equality are available.
    return [p for p,_ in productive(z) for i,j in [p] for k,d in orders
            if len({i,j,k,d})==4 and not dot(z[j],z[k]) and mul(mul(z[i],z[k]),z[d])==(0,0)]

win=[(2,3),(1,3),(0,3)]
bad=[(0,1),(0,3),(0,1),(2,1),(1,3),(2,1)]
def checks(bank):
    z=seed(bank);cycles,tails=find(z)
    assert all(C[g][g] for g,_ in z)
    assert len(cycles)==104 and len(tails)==9
    stats=Counter((len(w),classify(z,w))for w in cycles)
    assert [w for w in cycles if classify(z,w)=='signed']==[win]
    assert set(w[0] for w,k in tails)==set(a for a,_ in productive(z))
    print(bank,'A B C T',list(map(literal,z)),'circuits',sorted(stats.items()))
    print(bank,'first repeat exact, feeders allowed',Counter(k for w,k in tails))
    for i,x in enumerate(trace(z,win)[:3]):
        assert guard(x)==[win[i]]
        assert [w for w in find(x)[0] if classify(x,w)=='signed']==[win[i:]+win[:i]]
        for perm in itertools.permutations(range(4)):
            assert guard(tuple(x[j]for j in perm))==[tuple(perm.index(a) for a in win[i])]
    # Same labelled table, new edge in either direction, no change to starting inputs.
    for p,y in productive(z):
        two=trace(z,[p]*4)
        assert two[-1]==z and len(set(two))==4 and len(set(map(table,two)))==2
        assert step(y,p,True)==z and table(z)&~table(y)
        assert all(len(set(x[0]for x in s))==4 for s in two)==(p[1]==3)
    # Drop productivity alone.
    u=trace(z,bad)
    assert z==u[-1] and len(set(map(table,u)))==6 and z!=u[1]
    assert all(x!=y for x,y in zip(u,u[1:])) and any(table(y)&~table(x)==0 for x,y in zip(u,u[1:]))
    # All 16 independent central sign choices. Root signs remain bit sliced.
    for mask in range(16):
        x=tuple((g,s^(ALL if mask>>i&1 else 0))for i,(g,s) in enumerate(z))
        sol=[w for w in cycles if trace(x,w)[-1]==x]
        assert sol==[win if (mask&7).bit_count()%2==0 else win[::-1]] and guard(x)==[sol[0][0]]
    twins=z[:3]+(z[1],)
    assert [w[0]for w in cycles if trace(twins,w)[-1]==twins]==[(2,1),(2,3)]
    # No child port. Compare the signed shadow and all four truth rows.
    a,b,c,t=z
    for g in range(256):
        x=(g,SIG[2])
        for reverse in (0,1):
            w=[(a,0),(b,reverse),(a,1)]
            u=x
            for s,r in w:
                if dot(u,s):u=mul(u,s,r)
            assert u==(mul(x,c,reverse)if dot(x,c)else x)
    x=t;macro=[literal(t)]
    for actor,r in [(a,0),(b,0),(a,1),(b,0),(a,0)]:
        if dot(x,actor):x=mul(x,actor,r)
        macro.append(literal(x))
    assert x==t and macro[1]==-macro[4]
    print(bank,'256 root signs, 16 central edits, 24 permutations per cut, 256 shadow inputs both ways, macro',macro)
    def row(w):
        return dict(word=[edge(*a) for a in w],frames=[dict(g=table(x),z=list(map(literal,x))) for x in trace(z,w)],kind=classify(z,w))
    return dict(cycles=list(map(row,cycles)),extra=list(map(row,[[a]*4 for a,y in productive(z)])),
                feeder=[row(w)for w,k in tails if k],bad=row(bad),macro=macro)

if __name__=='__main__':
    data={t:checks(t)for t in ROSTER}
    save('traces.json',json.dumps(data,separators=(',',':'))+'\n')
