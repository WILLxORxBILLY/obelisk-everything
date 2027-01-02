"""Synthesize a depth-two decoder on the actual live support."""
import sys,os
sys.path.insert(0,os.getcwd())
from program import *
from itertools import combinations
from functools import reduce
from operator import xor
import json
sys.path.insert(0,str(Path('../dual27/peer').resolve()))
from cut import I,D,rank
dot=lambda a,x:(a&x).bit_count()&1
def mix(S,a):return reduce(xor,(x for i,x in enumerate(S)if a>>i&1),0)
masks=[2,16,32,65,257,516,133,9,516,128]
def send(x):return pack(dot(a,x)for a in masks[:8])^128*(dot(516,x)&dot(128,x))
J=[send(x) for x in I]
assert len(set(J))==231 and send(1)==send(645) and 1 not in I
M=[(1<<len(I))-1]+[pack(y>>i&1 for y in J)for i in range(8)]
def ext(X):
    s=Span()
    for w in X:s.put(w)
    return s
target=[pack(x>>i&1 for x in I)for i in range(10)]
free=ext(M)
T=[w for w in target if free.put(w)]
basis=[1,4,5,6,7,8]
P=list(combinations(basis,2))
Q=[M[a]&M[b]for a,b in P]
V=[M[i]for i in basis]
def explore():
    # The peer inverse suggested omitting positions two and three from products.
    for k in range(8):
        hits=[]
        for F in combinations(range(15),k):
            X=V+[Q[i]for i in F]
            s=ext([M[0]]+X+[a&b for a,b in combinations(X,2)])
            if all(not s.reduce(t)[0]for t in T):hits.append(F)
        print('first layer',k,'fits',len(hits),flush=True)
        if hits:return hits
def factor(mat,d=13):
    # Rows of an alternating binary form packed in an integer.
    out=[]
    while mat:
        i=((mat&-mat).bit_length()-1)//d
        v=(mat>>(d*i))&8191
        j=(v&-v).bit_length()-1
        u=(mat>>(d*j))&8191
        out.append((u,v))
        mat^=u*spread[v]^v*spread[u]
    return out
spread=[sum(1<<(13*i)for i in range(13)if w>>i&1)for w in range(8192)]
def solve(F):
    X=V+[Q[i]for i in F]
    s=ext([M[0]]+X);forms=[0]*len(s.src);relations=[]
    for i,j in combinations(range(13),2):
        z=X[i]&X[j]
        h=(1<<(13*i+j))|(1<<(13*j+i))
        if s.put(z):forms.append(h)
        else:relations.append(h^mix(forms,s.get(z)))
    answers=[]
    for a in range(1,8):
        mat=mix(forms,s.get(mix(T,a)))
        def score(m):
            fs=factor(m)
            return (len(fs),sum(u.bit_count()+v.bit_count()for u,v in fs))
        for _ in range(8):
            m=min([mat]+[mat^r for r in relations],key=score)
            if m==mat:break
            mat=m
        answers.append((*score(mat),a,factor(mat)))
    ys=[];dec=[];g=ext(M+[Q[i]for i in F])
    for _,_,a,pairs in sorted(answers):
        if rank(ys+[a])==len(ys):continue
        ys.append(a)
        for u,v in pairs:
            if g.put(mix(X,u)&mix(X,v)):dec.append([u,v])
        assert not g.reduce(mix(T,a))[0]
    assert all(not g.reduce(x)[0]for x in target)
    return len(dec),sum(j.bit_count()for t in dec for j in t),F,dec
def sharing(m,names,terms):
    # Each contraction replaces a common pair and creates one shared wire.
    from collections import Counter
    K=[set(names[i]for i in range(len(names))if a>>i&1)for a in terms]
    while True:
        counts=Counter(z for group in K for z in combinations(sorted(group),2))
        if not counts or max(counts.values())<2:break
        a,b=min(counts,key=lambda k:(-counts[k],k))
        w=m.add(a,b)
        K=[(g-{a,b})|{w}if {a,b}<=g else g for g in K]
    return [m.fold(sorted(g),m.add)for g in K]
if __name__=='__main__':
    assert I==json.load(open('core.json'))['keys']
    hits=explore()
    n,_,F,dec=min(map(solve,hits))
    print('second layer',n,'pairs',F,dec,flush=True)

    ctrl=json.loads(Path('core.json').read_text())
    exposed=ctrl['requests'][-1]['records']
    assert exposed[I.index(278)]==exposed[I.index(284)] and J[I.index(278)]!=J[I.index(284)]
    X=[row(x,10)for x in I]
    m=Model('ReturnKey',X)
    A=sharing(m,m.raw,masks)
    out=A[:7]+[m.add(A[7],m.mul(A[8],A[9]))]
    assert m.labels(out)==J
    init=len(m.edges)
    # Only unit and eight received bits feed the decoder.
    inputs=[m.const]+out
    U=[m.mul(inputs[P[f][0]],inputs[P[f][1]])for f in F]
    G=[inputs[j]for j in basis]+U
    operands=sharing(m,G,sum(dec,[]))
    Y=[m.mul(*operands[j:j+2])for j in range(0,len(operands),2)]
    known=inputs+U+Y
    g=ext([m.V[x]for x in known])
    assert len(g.src)==len(known)
    links=[g.get(t)for t in target]
    recovered=sharing(m,known,links)
    assert m.labels(recovered)==I
    p0=next((i,j)for i,y in enumerate(J)for j,z in enumerate(J[:i])if y%128==z%128)
    l,r=p0;test=next(i for i in range(10)if X[l][i]!=X[r][i])
    m.src+=[f'refute covers({array(out[:7])},x{test})',
            f'prove force({array(out)},{len(J)},x0,"infeasible")']
    for i,w in enumerate(recovered):
        m.src+=[f'prove force(unit,1,other(x{i},{w}),0)',f'prove derive({array(out)},x{i})']
    for x in (278,284):
        j=I.index(x)
        m.src.append(f'prove force({array(out)},{j},x1,{X[j][1]})')
    # Exact algebraic degrees by interpolation and independent zeroing mutations.
    def allwords(zero=-1):
        d={k:1 for k in [m.const]}
        for j,k in enumerate(out):d[k]=pack(x>>j&1 for x in range(256))
        d[m.const]=(1<<256)-1
        gate=-1
        for op,l,r,k in m.edges[init:]:
            if op=='change':
                gate+=1;d[k]=0 if gate==zero else d[l]&d[r]
            else:d[k]=d[l]^d[r]
        return [pack(d[w]>>j&1 for w in recovered)for j in range(256)]
    full=allwords()
    assert [full[i]for i in J]==I
    anf=full[:]
    for j in range(8):
        for z in range(256):
            if z>>j&1:anf[z]^=anf[z^(1<<j)]
    deg=max(i.bit_count()for i,v in enumerate(anf)if v)
    depth={**{w:0 for w in inputs}}
    for op,l,r,k in m.edges[init:]:depth[k]=max(depth[l],depth[r])+int(op=='change')
    assert deg==4 and max(depth.values())==2
    fail=[]
    for i in range(m.cost()-1):
        alt=allwords(i);fail.append([x for x,z in zip(I,J)if alt[z]!=x])
    assert all(fail)
    print('degree',deg,'decoder depth',max(depth.values()),'zeroed product errors',list(map(len,fail)))
    save('inverse.json',dict(keys=I,codes=J,packed=out,masks=masks,first=[P[f]for f in F],
                second=dec,linear=links,recovered=recovered,full=full,anf=anf,init=init,
                failures=fail,dropped=[I[i]for i in p0],**m.check()))
