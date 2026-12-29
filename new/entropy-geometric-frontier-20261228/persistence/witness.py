"""Compile 293 answer tests and execute the 9,216-memory selector, one step at a time."""
import sys
from pathlib import Path
from runpy import run_path
from collections import defaultdict
if not __debug__:raise RuntimeError("Use assertions")
data=run_path(str(Path(__file__).with_name("circulation.py")))
F,C,R=286,8,512
a=list(data['layer'](36))
L=len(a)
K=36*256
# Build the selector. By definition, k is this name's occurrence index
# in the projected cycle. The controller need not see a time or rank.
locations=[[] for i in range(294)]
local=[]
for j,i in enumerate(a):
    local.append(len(locations[i]))
    locations[i].append(j)
assert all(len(v)==36 for v in locations)
def edge(i,j,d):
    assert (i<F)!=(j<F)
    return min(i,j),max(i,j),d
def choose(i,k):
    p,b=divmod(k,36)
    j=locations[i][b]
    if j+1==L:return edge(i,F,p^(p+1)),36*((p+1)%256)
    t=a[j+1]
    if i==t:
        assert i<F
        f=(i+1)%F
        v=a[locations[f][0]-1]
        assert v>=F
        cmd=(f,v,0)
    else:cmd=edge(i,t,0)
    return cmd,36*p+local[j+1]
def step(i,r,cmd):
    f,v,d=cmd
    if i==f:return v,r^d
    if i==v:return f,r^d
    return i,r
def run():
    seen=bytearray(294*K)
    i,k,u=F,0,0
    flat=[0]*F
    signs=[[0]*R for _ in range(C)]
    menu=set()
    for t in range(L*R):
        ix=i*K+k
        assert seen[ix]==int(t>=L*256)
        seen[ix]+=1
        assert i==a[t%L] and u==t//L
        if i<F:flat[i]+=1
        else:signs[i-F][u]+=1
        cmd,k=choose(i,k)
        menu.add(cmd)
        i,u=step(i,u,cmd)
        if t==L*256-1:assert (i,k,u)==(F,0,256)
    assert (i,k,u)==(F,0,0)
    assert set(seen)=={2} and set(flat)=={18432}
    assert set(sum(signs,[]))=={36}
    data["graph"](menu)
    print('ticks',L*R,'projected addresses',len(seen),'connected active menu',len(menu))
    return menu

def compile_masks(menu):
    adj=defaultdict(list)
    for f,v,d in sorted(menu):
        if d:continue   # zero displacement already connects the visible graph
        adj[f].append((v,d))
        adj[v].append((f,d))
    def swap(i,j):
        if i==j:return []
        prev={i:None}
        todo=[i]
        for v in todo:
            for u,d in adj[v]:
                if u not in prev:
                    prev[u]=(v,d)
                    todo.append(u)
        back=[]
        while j!=i:
            v,d=prev[j]
            back.append(edge(j,v,d))
            j=v
        path=back[::-1]
        return path+back[1:]
    def make(v,A):
        word=swap(v,F)
        for j,f in enumerate(sorted(A)):
            word+=swap(f,F+1+j)
        # Pull back the all-plus exception and the eight visible names.
        inv=[]
        for c in range(C):
            i,r=F+c,0
            for cmd in reversed(word):i,r=step(i,r,cmd)
            inv.append((i,r))
        assert {i for i,r in inv}==A|{v} and inv[0][0]==v
        return len(word),inv[0][1]
    Z=set(range(7))
    masks=[(v,Z) for v in range(F,294)]
    masks+=[(F,(Z-{0})|{i}) for i in range(7,F)]
    masks+=[(F,(Z-{i})|{7}) for i in range(1,7)]
    result=[make(v,A) for v,A in masks]
    assert len(result)==293 and set(w for t,w in result)=={0}
    # Verify the 293 plus normalization equations on the reduced masses.
    mod=1000003
    pivots={}
    for v,A in masks+[(None,set(range(F)))]:
        row=[int(i in A) for i in range(F)]+[512 if v is None else 511*int(j==v)
                                            for j in range(F,294)]
        for i,x in enumerate(row):
            if x==0:continue
            if i not in pivots:
                pivots[i]=[z*pow(x,-1,mod)%mod for z in row]
                break
            row[:]=[(y-x*z)%mod for y,z in zip(row,pivots[i])]
    assert len(pivots)==294
    lens=[n for n,r in result]
    print('recovered masks',len(masks),'length range',min(lens),max(lens),
          'rank with normalization',len(pivots))
print('Python',sys.version.split()[0])
compile_masks(run())
print('PASS')
