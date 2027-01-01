"""Exact enumeration of all fair order-nine maps with the archived half-turn."""
from pathlib import Path
from itertools import combinations
from collections import Counter,defaultdict
import json,os
assert __debug__
os.chdir(Path(__file__).resolve().parent)
W=Path('../../cycle/winner.txt').read_text().strip()
def states(w):return [int((w+w)[i:i+9],2)for i in range(512)]
U=states(W)
assert sorted(U)==list(range(512))
def advance(u):return dict(zip(u,u[1:]+u[:1]))
def pair(u):return dict(zip(u,u[256:]+u[:256]))
G=advance(U);P=pair(U)
def bits(v):return ''.join(str(x>>8)for x in v)
def raw(x):return int(format(x,'09b')[::-1],2)
def path(F):
    q=[U[0]]
    while F[q[-1]]!=q[0]:q.append(F[q[-1]])
    assert len(set(q))==512 and states(bits(q))==q and pair(q)==P
    return q
def switches():
    todo=set(range(256));allowed=[];fixed=[]
    while todo:
        i=min(todo);todo.remove(i);block=[i];ok=True
        for j in block:
            for x in [j,j+256]:
                y=P[x];v=y&255
                if v in todo:block.append(v);todo.remove(v)
                if P[G[x]^1]!=G[y]^1:ok=False
        (allowed if ok else fixed).append(block)
    return allowed,fixed
L,fixed=switches()
singles=[i for i,t in enumerate(L)if len(t)==1]
pairs=[i for i,t in enumerate(L)if len(t)==2]
assert len(L)==52 and len(singles)==16 and len(pairs)==36
print('52 independent switches before connectivity:',len(singles),'single,',len(pairs),'paired.',sum(map(len,fixed)),'locked suffixes')
def change(z):
    F=dict(G)
    for i,block in enumerate(L):
        if z>>i&1:
            for j in block:
                F[j]^=1;F[j+256]^=1
    assert sorted(F.values())==list(range(512)) and all(F[P[x]]==P[F[x]]for x in U)
    return F
def scalar(F):
    return sum((-1)**((x>>8)^(x>>4&1)^(x>>2&1)^(F[F[x]]&1)) for x in U)
def qs(F):
    return sum((-1)**((x>>8)^(x>>4&1)^(F[F[x]]&1)) for x in U)
def rs(F):
    return sum((-1)**((x>>8)^(x>>6&1)^(x&1)^(F[F[x]]&1)) for x in U)
def weight(F):return scalar(F)+2048*(qs(F)-48)+2048**2*(rs(F)-320)
assert weight(G)==0
A=[weight(change(1<<i))for i in range(52)]
Q={(i,j):weight(change((1<<i)|(1<<j)))-A[i]-A[j]for i,j in combinations(range(52),2)}
Q={p:v for p,v in Q.items()if v}
print('Quadratic coefficients',Counter(Q.values()),'linear',Counter(A))
# Process switches in any order. This layout keeps the frontier small.
order=[40,2,1,19,37,13,29,20,6,21,22,5,9,8,33,44,3,35,23,12,36,0,34,43,49,25,4,30,39,14,7,45,32,31,15,27]
assert sorted(order)==pairs
next_to=defaultdict(list);free=[]
for j in singles:
    a=[i for i in pairs if tuple(sorted([i,j]))in Q]
    assert len(a)<=1
    (next_to[a[0]] if a else free).append(j)
perm=free+[i for j in order for i in [j]+next_to[j]]
assert sorted(perm)==list(range(52))
def initial():
    idx={}
    for i in singles:
        x=L[i][0];assert P[x]==x+256
    for j,i in enumerate(order):
        x,y=L[i]
        assert {P[x],P[x+256]}=={y,y+256}
        for k,t in enumerate([x,x+256]):
            v=U.index(t)%256
            assert v not in idx;idx[v]=2*j+k
    path=[idx[v]for v in sorted(idx)]
    link=advance(path)
    return tuple(link[t]for t in range(len(path)))
def splice(F,swap):
    if swap:F=(F[1],F[0])+F[2:]
    if len(F)==2:return () if F==(1,0)else None
    if F[0]==0 or F[1]==1 or (F[0],F[1])==(1,0):return None
    return tuple((v if v>=2 else F[v] if F[v]>=2 else F[F[v]])-2 for v in F[2:])
def decode(v):
    a=(v+1024)%2048-1024
    b=(v-a)//2048
    c=(b+1024)%2048-1024
    return a,c,(b-c)//2048
def census(stocks=False):
    ledger={(initial(),0,0):{0:[1,(0,0)]}}
    sizes=[]
    for n,i in enumerate(perm):
        old=perm[:n];future=perm[n+1:]
        need=sum(1<<j for j in old+[i] if any(tuple(sorted([j,k]))in Q for k in future))
        terms=[(j,Q[tuple(sorted([j,i]))])for j in old if tuple(sorted([j,i]))in Q]
        new=defaultdict(dict)
        pending=[decode(A[t])for t in future]+[decode(v) for (j,k),v in Q.items() if j in future or k in future]
        bound=[(-sum(max(0,v[r]) for v in pending),-sum(min(0,v[r]) for v in pending))for r in (1,2)]
        for (edges,context,parity),D in ledger.items():
            for bit in (0,1):
                F=splice(edges,bit)if i in pairs else edges
                if F is None:continue
                v=bit<<i
                E=new[F,(context|v)&need,parity^(bit if i in singles else 0)]
                gain=bit*(A[i]+sum(c for j,c in terms if context>>j&1))
                if not stocks:gain=decode(gain)[0]
                for score,(count,(cost,mask)) in D.items():
                    target=score+gain;candidate=cost+bit*2*len(L[i]),mask|v
                    if stocks:
                        _,a,b=decode(target)
                        if not(bound[0][0]<=a<=bound[0][1] and bound[1][0]<=b<=bound[1][1]):continue
                    if target not in E:E[target]=[count,candidate]
                    else:
                        E[target][0]+=count
                        E[target][1]=min(E[target][1],candidate)
        ledger={k:w for k,w in new.items()if w}
        sizes.append([i,len(ledger),sum(map(len,ledger.values()))])
    assert set(ledger)=={((),0,0),((),0,1)}
    return ledger[(),0,0],sizes
D,sizes=census()
Zs,Zsz=census(True)
print('With archived stock',sorted((i,v[0])for i,v in Zs.items()),sum(v[0]for v in Zs.values()))
assert sum(v[0]for v in Zs.values())==5016 and Zs[0][0]==1164
for u,(_,(_,mask))in Zs.items():
    f=change(mask);path(f);assert (scalar(f),qs(f),rs(f))==(u,48,320)
print('Histogram of scalar totals',dict(sorted((x,z[0])for x,z in D.items())))
print('Total',sum(z[0]for z in D.values()),'maximum states',max(v[1]for v in sizes))
print('Minimum changed successors',dict(sorted((x,z[1][0])for x,z in D.items())))
for x,(count,(cost,mask)) in D.items():
    F=change(mask);q=path(F)
    assert cost==sum(F[i]!=G[i]for i in U) and scalar(F)==x
# Independent total from the directed tree cofactor of the projected circuit.
C=[x for x in range(36) for i in (0,1)]
V=initial();matrix=[[0]*36 for _ in range(36)]
for i,j in enumerate(V):
    matrix[C[i]][C[i]]+=1;matrix[C[i]][C[j]]-=1
Z=[row[1:]for row in matrix[1:]];prev=1
for i in range(34):
    t=Z[i][i];assert t
    for j in range(i+1,35):
        for k in range(i+1,35):
            q,r=divmod(t*Z[j][k]-Z[i][k]*Z[j][i],prev)
            assert not r; Z[j][k]=q
    prev=t
assert Z[-1][-1]*(1<<15)==sum(z[0]for z in D.values())
print('Directed tree cofactor',Z[-1][-1])
# Near variants.
w4=''.join(str(int(b)^int(j%256 in (119,231)))for j,b in enumerate(W))
def toMask(F):
    v=sum((G[t[0]]^F[t[0]])<<i for i,t in enumerate(L))
    assert change(v)==F
    return v
def stats(mask):
    F=change(mask);u=path(F);w=bits(u)
    S=[];q=[];r=[]
    for i in range(512):
        a,b,c,d,e,f=[int(w[(i+2*j)%512])for j in range(6)]
        S.append((-1)**(a^c^d^f));q.append((a^c)+2*f);r.append((a^e)+2*(b^f))
    assert sum(S)==scalar(F) and sum(s<0 for s in S)%2==0
    def tab(z):
        n=[z.count(i)for i in range(4)]
        d=[sum(v for v,t in zip(S,z)if t==i)for i in range(4)]
        assert d==[sum(S)//4]*4
        return [n,d]
    return dict(mask=hex(mask),changes=sorted(raw(i)for i in U if F[i]!=G[i]),bits=w,total=sum(S),Q=tab(q),R=tab(r),rank=[raw(x)for x in u])
models={k:stats(mask)for k,mask in [('archive',0),('fourBits',toMask(advance(states(w4)))),('fourSteps',(1<<10)|(1<<46)),('min',D[-96][1][1]),('max',D[80][1][1])]}
assert models['fourBits']['bits']==w4
assert models['fourSteps']['total']==-16 and len(models['fourSteps']['changes'])==4
assert all(models['archive'][k][0]==models['fourSteps'][k][0]for k in ['Q','R'])
for k,v in models.items():print(k,v['total'],len(v['changes']),sum(x!=y for x,y in zip(v['bits'],W)),v['Q'],v['R'])
# Rule out two changed bits anywhere preserving the nine-window condition.
# One bit must rise and one fall, so test all opposite valued pairs.
def fair2(i,j):
    x=int(W[::-1],2)^(1<<i)^(1<<j)
    x|=x<<512
    touched={(u-t)%512 for u in [i,j] for t in range(9)}
    return {raw(U[t])for t in touched}=={(x>>t)&511 for t in touched}
fairs=[(i,j)for i in range(512)for j in range(i)if W[i]!=W[j]and fair2(i,j)]
print('All distance two fair words',len(fairs))
assert all(not (pair(states(''.join(str(int(b)^int(t in (i,j)))for t,b in enumerate(W))))==P)for i,j in fairs)
data=dict(stocks=[[x,z[0],z[1][0],hex(z[1][1])]for x,z in sorted(Zs.items())],stockSizes=Zsz,census=[[x,z[0],z[1][0],hex(z[1][1])]for x,z in sorted(D.items())],switches=L,locked=fixed,models=models,linear=A,quadratic=[[i,j,t]for (i,j),t in Q.items()],sizes=sizes)
Path('data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
