"""Discover the grade thresholds, one-product chart and an unoccupied four-flat."""
from history import H,Core,dump,native
from fold import spaces,basis,at,parity
from pathlib import Path
import json,itertools,struct,collections
def addspace(L):
 S={0:0}
 for j,x in enumerate(L):
    for y,v in list(S.items()):S.setdefault(y^x,v|1<<j)
 return S
def pack(V):return sum(x<<i for i,x in enumerate(V))
def threshold(A):
 counts=[sum(x%16==i for x in A) for i in range(16)]
 assert all((x in A)==(x>>4<counts[x%16]) for x in range(1024))
 L=[65535]+[pack(x>>i&1 for x in range(16)) for i in range(4)]
 T=[pack(a>>i&1 for a in counts) for i in range(6)]
 def saturate(initial):
    Z=L.copy();nodes=[]
    for x,y in initial:
        S=addspace(Z);nodes.append((S[x],S[y]));Z.append(x&y)
    V=addspace(Z+T)
    while True:
        S=addspace(Z)
        if len(S)==len(V):return nodes,[S[t] for t in T]
        pair=next(((x,y) for x,y in itertools.combinations(S,2) if x&y in V and x&y not in S),None)
        if pair is None:return nodes,None
        x,y=pair;nodes.append((S[x],S[y]));Z.append(x&y)
 partial,rem=saturate([])
 assert rem is None and len(partial)==2 and len(addspace(L+T))==512
 print('heights',counts,'target closure',len(partial))
 for x,y in itertools.combinations(addspace(L),2):
    if x&y in addspace(L+T):continue
    nodes,r=saturate([(x,y)])
    if r:return nodes,r
 raise ValueError('No one-extra-wire solution')
def large(H,d,base=0):
 if len(H)<2**d:return
 if not d:
    yield {0};return
 for x in sorted(H):
    if x<=base:continue
    for t in large({y for y in H if y^x in H and y<y^x},d-1,x):
        yield t|{y^x for y in t}
def affine(H,d):
 for u in sorted(H):
    for z in large({x^u for x in H if x>=u},d):
        yield {x^u for x in z}
def chart(A):
 trials=0
 for G in spaces(A,10):
    L=basis(G,10); c=collections.defaultdict(list)
    for x in A:c[at(L,x)].append(x)
    Q={x for x in range(128) if len(c[x])<2}
    for F in affine(Q,4):
        pairs=[v for v in c.values() if len(v)==2]
        target=(1<<len(pairs))-1;S=[(0,0)]
        for i in range(10):
            a,b=[pack((x>>i)&1 for x in row) for row in zip(*pairs)]
            S.extend([(x^a,y^b) for x,y in S])
        lin={x^y:k for k,(x,y) in enumerate(S)}
        for u,(x,y) in enumerate(S):
            for v in range(u):
                trials+=1
                a,b=S[v];w=lin.get(target^(x&a)^(y&b))
                if w is None:continue
                def last(X):return parity(X&w)^parity(X&u)*parity(X&v)
                # Find four free prefix coordinates and the affine graph of the other four.
                for free in itertools.combinations(range(7),4):
                    if len({at([1<<j for j in free],z) for z in F})<16:continue
                    fixed=[i for i in range(8) if i not in free]
                    pts=[z|((1^last(c[z][0]))<<7) for z in sorted(F) if len(c[z])]
                    lines=[]
                    for j in fixed:
                        R=sorted(addspace([1<<t for t in free]),key=int.bit_count)
                        row=next(((m,h) for m in R for h in range(2)
                             if all((z>>j&1)==(parity(z&m)^h) for z in (pts if j==7 else F))),None)
                        if row is None:break
                        lines.append(row)
                    if len(lines)==4:
                        print('chart',G,L,u,v,w,free,fixed,lines,trials)
                        return L,u,v,w,list(free),fixed,lines
 raise ValueError('search failed')
def build(A,panel=None):
 nodes,masks=threshold(A)
 if panel is None:L,u,v,w,free,fixed,lines=chart(A)
 g=[];memo={}
 def op(k,i,j):
    if i>j:i,j=j,i
    if i==0:return j if k=='other' else 0
    if i==j:return 0 if k=='other' else i
    if i==1 and k=='change':return j
    z=(k,i,j)
    if z not in memo:memo[z]=12+len(g);g.append(z)
    return memo[z]
 def xor(i,j):return op('other',i,j)
 def mul(i,j):return op('change',i,j)
 def linear(m,S):
    x=0
    for j,v in enumerate(S):
        if m>>j&1:x=xor(x,v)
    return x
 U=list(range(2,12));Z=[1]+U[:4]
 for l,r in nodes:Z.append(mul(linear(l,Z),linear(r,Z)))
 b=0;borrows=[]
 for j,m in enumerate(masks):
    t=linear(m,Z);b=xor(t,mul(xor(b,t),xor(xor(1,U[4+j]),t)))
    borrows.append(b)
 if panel is not None:
    V=U+[1]+Z[5:]+borrows[:-1]
    assert len(V)==21
    out=[linear(m,U) for m in panel[:4]]+[mul(b,linear(m,V)) for m in panel[4:]]
    return g,out,b,list(range(4)),list(range(4,8))
 R=[linear(m,U) for m in L]+[xor(linear(w,U),mul(linear(u,U),linear(v,U)))]
 out=R[:]
 for j,(m,h) in zip(fixed,lines):
    f=xor(linear(m,R),h)
    # equivalent to f + b*(R[j]+f), absorb f at the decoder
    out[j]=mul(b,xor(R[j],f))
 return g,out,b,free,fixed
def check(panel=None):
 Y=struct.unpack('<8192Q',Path('../discovery-uniform/deploy/raw.bin').read_bytes())
 X=[tuple(y^(x<<48) for y in Y[8*x:8*x+8]) for x in range(1024)]
 A=[x for x in range(1024) if any(X[x])]
 g,out,b,free,fixed=build(A,panel)
 V=[[0]*1024,[1]*1024]+[[(x>>i)&1 for x in range(1024)] for i in range(10)]
 text=H+''.join(f'read x{i} = {v}\n' for i,v in enumerate(V))
 dep=[0]*12
 for i,(tag,l,r) in enumerate(g,12):
    V.append([x^y if tag=='other' else x&y for x,y in zip(V[l],V[r])])
    dep.append(max(dep[l],dep[r])+int(tag=='change'))
    text+=f'x{i} = {tag}(x{l},x{r})\n'
 assert V[b]==[int(i in A) for i in range(1024)]
 Z=[pack(row) for row in zip(*(V[j] for j in out))]
 target=[i+1 if i in A else 0 for i in range(1024)]
 assert len(set(Z))==247 and all(len({y for z,y in zip(Z,target) if z==p})==1 for p in set(Z))
 assert all(bool(x&sum(1<<i for i in fixed))==bool(t) for x,t in zip(Z,target))
 text+=f'read target = {target}\nread valid = {V[b]}\n'
 text+=f'diff = other(valid,x{b})\nprove force(x0,0,diff,0)\n'
 for drop in [-1]+list(range(8)):
    terms=','.join(f'x{l}' for i,l in enumerate(out) if i!=drop)
    action='prove' if drop<0 else 'refute'
    text+=f'{action} covers([{terms}],target)\n{action} derive([{terms}],valid)\n' if drop in [-1]+fixed else f'refute covers([{terms}],target)\n'
 native('Guard',text)
 I=sorted({(z,t):i for i,(z,t) in enumerate(zip(Z,target))}.values())
 assert len(I)==247
 core=Core();r=core("masked",records=[Z[i]&sum(1<<j for j in free) for i in I],targets=[target[i] for i in I],probes=[[V[out[j]][i] for i in I] for j in fixed])["repair"]
 core.close();assert r['minimum']==4
 dump('repair.json',r)
 paid=sum(k=='change' for k,_,_ in g)
 print('paid xor depth labels',paid,len(g)-paid,max(dep),len(set(Z)))
 dump('guard.json',dict(gates=g,outputs=out,free=free,fixed=fixed,valid=b,labels=Z))
if __name__=='__main__':check()
