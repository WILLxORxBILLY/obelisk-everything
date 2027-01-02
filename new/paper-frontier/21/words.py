"""Reduce short signed relations in the as-yet unrestricted unit quaternions."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finalrays import *
def reduce0(c):
 z,ht,kid=make0(c)
 H0={k for k in set(component) if k[0]in ht}
 K0={k for k in set(component) if k[0]in kid}
 def sign(f):
    return 1^ss(*(c[actor(i)]for i,s in f[:2]))^parity(int(bool(c[actor(i)])and s==f[j+2][1]) for j,(i,s)in enumerate(f[:2]))
 fs=[([s*(i+1)for i,s in f],sign(f))for f in F]
 fs+=[([s*(i+1) for i,s in paths[a][t]],2<< (idx[a]*4+component[a,t]))for a,t in sorted(K0)]
 # lift signs of identity triangles may differ across slides, need compute for each separately
 fs=fs[:len(F)]+[(w,2<<k)for k,(w,b)in enumerate(fs[len(F):])]
 fs+=[([s*(i+1)for i,s in paths[a][t]]*2,1)for a,t in sorted(H0)]
 return fs
def process(fs):
 # free group + symbolic binary signs
 tr={i+1 for i in T|dead}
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
 for it in range(3):
    seen={};repl={};block=set()
    for w,k in f0:
        w=simplify(w)
        if w and w not in seen:seen[w]=k;continue
        if w:k^=seen[w]
        while k and (i:=k.bit_length()-1)in A:k^=A[i]
        if k==1:print('contradiction',count,len(A));return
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
        return True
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
 return True
if __name__=='__main__':
 survivors=[]
 for j,c in enumerate(tags('s20.log')):
    assert all(a in make0(c)[2]for a in Ts[:10])
    if process(reduce0(c)):
        print('open',j)
        survivors.append(''.join(str(c[x])for x in U))
    else:print('excluded',j)
 assert j==79 and len(survivors)==40
 Path('remaining.txt').write_text('\n'.join(survivors)+'\n')
