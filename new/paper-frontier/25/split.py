"""Conditional reduction for the split core-weight case of checkpoint 23."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base25 import *
def vec(a):return parity(1<<act.index(x)for x in a if x in act)
def patterns1():
 seen=set()
 for bm in range(64):
    if bm.bit_count()%2==0:continue
    c={a:(vec(a)&bm).bit_count()%2 for a in Ts[:10]}
    if tuple(c.values())in seen:continue
    for p in permutations(BB):
        seen.add(tuple(c[tuple(sorted(i^j for i,j in C(T0,2)))]for T0 in C(p,3)))
    yield bm,c
def data(c,n=None):
 exc={i for i in BB if len(set(b for a,b in c.items()if all(i^j not in a for j in BB)))==1}
 if n is not None:exc=set(n)
 omit=set.union(set(),*(ax.pencil(h)for h in exc))
 L=set(a for a in triangles if not set(a)&omit)
 rows=[1^(vec(a)<<1)^(c[t]*(vec(a)<<70))for t in c for a in g[t]&L]
 rows+=[(vec(t)<<70)^1 for t in c]+[(vec(t)<<1)^c[t]for t in c]+[(vec(t)<<70) for t in Ts[10:]]+[(vec(t)<<1)^1 for t in Ts[10:]]
 p=upper(rows)
 return exc,omit,L,p
def vals(omit,L,p):
 l=[h for i,x in enumerate(act)if x not in omit for h in (1+i,70+i)if h not in p]
 assert 0 not in p
 for mask in range(1<<len(l)):
    x=1|sum(1<<l[j]for j in bits(mask))
    for i in sorted(p):x|=((x&p[i]).bit_count()%2)<<i
    yield {a:((vec(a)&(x>>1)).bit_count()%2)*2+((vec(a)&(x>>70)).bit_count()%2)for a in L}
def ss(x,y):return x and y and x!=y
def actual(omit,L):
 batch={}
 for a in sorted(L):
    U0={t for t in paths[a]if (a,t)in X}
    while U0:
        q=[min(U0)];U0.remove(q[0])
        for t in q:
            for u in sorted(U0):
                x=t^u
                if x in U and x not in omit and B[t][x] and (x in a or all(edge(x,y)in Pset for y in a)):q.append(u);U0.remove(u)
        A0={b for b in g[a]&L if any(t in paths[b]for t in q)}
        B0=[(b,c)for b,c in C(A0,2)if c in g[b]and any(t in paths[b]and t in paths[c]for t in q)]
        for t in q:batch[a,t]=(A0,B0)
 return batch
def classify(z,batch):
 m={};clash=0
 for (a,t),(A0,B0) in batch.items():
    half=any(not ss(z[a],z[b])for b in A0)
    scalar=any(ss(z[a],z[b])and ss(z[a],z[c])and not ss(z[b],z[c])for b,c in B0)
    m[a,t]=1 if half else -1 if scalar else 0
    clash+=int(half and scalar)
 return m,clash
def process(fs,treeUsed):
 # free group + symbolic binary signs
 tr={i+1 for i in treeUsed}
 def inv(x):return tuple(-i for i in x[::-1])
 def simplify(l):
    r=[]
    for i in l:
        if r and r[-1]==-i:r.pop()
        else:r.append(i)
    while len(r)>=2 and r[0]==-r[-1]:r=r[1:-1]
    if not r:return ()
    high=-max(map(abs,r));u=tuple(r);v=inv(u)
    return min(t[i:]+t[:i]for t in (u,v)for i,h in enumerate(t) if h==high)
 f0=[(tuple(i for i in f if abs(i)not in tr),k)for f,k in fs]
 count=0;A={}
 for it in range(4):
    seen={};repl={};block=set()
    for w,k in f0:
        w=simplify(w)
        if w and w not in seen:seen[w]=k;continue
        if w:k^=seen[w]
        while k and (i:=k.bit_length()-1)in A:k^=A[i]
        if k==1:return None
        if k:A[i]=k
    f0=sorted(seen.items(),key=lambda r:len(r[0]))
    for w,k in f0:
        if any(abs(i)in repl for i in w):continue
        for j,h in enumerate(w):
            if abs(h)in block or w.count(h)+w.count(-h)>1:continue
            u=w[j+1:]+w[:j]
            repl[abs(h)]=((inv(u)if h>0 else u),k)
            block.update(map(abs,w));break
    if not repl:
        return A
    count+=len(repl)
    reduced=[]
    for w,k in f0:
        z=[]
        for i in w:
            if abs(i)in repl:
                t,l=repl[abs(i)];z.extend(t if i>0 else inv(t));k^=l
            else:z.append(i)
        reduced.append((z,k))
    f0=reduced
 return A
def go(z,m,omit):
 H={i for i in ax.active if actor(i)not in omit}
 U0=sorted(H)
 T0={U0[i]for i in tree([E[i]for i in U0])[0]}
 def sign(f):
    a,b=[z[actor(i),] for i,s in f[:2]]
    return 1^int(bool(ss(a,b)))^parity(int(z[actor(i),]==3 and s==f[j+2][1]) for j,(i,s)in enumerate(f[:2]))
 r=[([s*(i+1)for i,s in f],sign(f))for f in F if f[0][0]in H and f[1][0]in H]
 k=70
 for (a,t),v in m.items():
    if a in Ts[:10]and ax.kind[t]==(2,2)and all(j in ax.grid for j,s in paths[a][t]):v=-1
    if not v:continue
    w=[(j+1)*s for j,s in paths[a][t]]
    if v<0:k+=1;r.append((w,1<<k))
    else:r.append((w*2,1^(vec(a)<<1)))
 p=process(r,T0)
 if p is None:return 'closed'
 u=[r for i,r in p.items()if i<70]
 return len(u),len(p)
def rowspace(omit,p):
 r={}
 for f in F:
    if any(actor(i)in omit for i,s in f):continue
    v={};d0=1
    for i,s in f:
        if s<0:d0*=p[actor(i)]
        v[i]=d0*s
        if s>0:d0*=p[actor(i)]
    while v:
        k=max(v)
        if k not in r:
            h=pow(v[k],-1,101)
            r[k]={j:y*h%101 for j,y in v.items()};break
        d=v[k]
        for j,y in r[k].items():
            v[j]=(v.get(j,0)-d*y)%101
            if v[j]==0:del v[j]
 return len([i for i in ax.active if actor(i)not in omit])-len(r)-135
def audit():
    for bm,c in patterns1():
        exc,omit,L,p=data(c)
        batch=actual(omit,L)
        assert all(A0==g[a]&L for (a,t),(A0,B0)in batch.items()if a in Ts[:10]and all(i in ax.grid for i,s in paths[a][t]))
        assert not (0 in p)
        masks=list(vals(omit,L|{(x,)for x in U},p))
        print('core',bm,sorted(exc),len(L),len(p),len(masks),flush=True)
        for n,z in enumerate(masks):
            m,k=classify(z,batch)
            if k:print('local clash',n,k);continue
            w=go(z,m,omit)
            if w=='closed':print('signed contradiction',n,flush=True);continue
            q=rowspace(omit,{x:(-1)**ss(z[x,],2)for x in U})
            print('retained',n,w,q,''.join(str(z[a])for a in sorted(L)),flush=True)
if __name__=='__main__':audit()
