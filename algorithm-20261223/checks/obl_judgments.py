"""Key results re-run as .obl core judgments through obl_core.py (mine, Dec 24). Run from a scratch folder:
python3 -I obl_judgments.py. Each block names the study and the primitive objects it uses."""
import itertools, math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from obl_core import Bank, other, change, record, covers, force, perp, judge
print("== A. The comparison form and the turn are core objects (Blueprint.md section 03)")
def form_from_M(M):
    m=len(M); assert all(M[i][j]==M[j][i] for i in range(m) for j in range(m)) and all(M[i][i]==0 for i in range(m))
    bits=lambda x:[(x>>i)&1 for i in range(m)]
    def B(x,y):                      # B(x,y) = other-sum of change(x_i, (My)_j) terms
        xb,yb=bits(x),bits(y); acc=0
        for i in range(m):
            for j in range(m):
                if M[i][j]: acc^= xb[i]&yb[j]
        return acc
    return B
def turn(B,a):                       # T_a(x) = other(x, change(B(a,x), a))  coordinatewise
    return lambda x: x ^ (a if B(a,x) else 0)
cells=[[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]                      # two cells: the memory-invariant / witness form
path=[[1 if abs(i-j)==1 else 0 for j in range(8)] for i in range(8)]   # standing-3e80 path D
relay=[[(r>>j)&1 for j in range(8)] for r in [76,84,59,181,110,156,147,104]]   # gamma-reduction rows
for name,M in (("two cells",cells),("path D on eight anchors",path),("gamma-reduction rows",relay)):
    m=len(M); B=form_from_M(M); V=range(1<<m)
    alt=all(B(x,x)==0 for x in V); sym=all(B(x,y)==B(y,x) for x in V for y in V)
    sep=all(any(B(x,y) for y in V) for x in V if x)
    inv=all(turn(B,a)(turn(B,a)(x))==x for a in V for x in V)
    cross=all(turn(B,a)(turn(B,x)(y))==turn(B,turn(B,a)(x))(turn(B,a)(y)) for a in V for x in V for y in list(V)[:16])
    print(f"{name}: B alternating {alt}, symmetric {sym}, separating {sep}; T_a involutive {inv}; crossing T_a T_x = T_(T_a x) T_a {cross}")
print("== B. SignArrow (3-studies/exchange-and-witnesses/SignArrow-3e80): origin from the unmarked comparison set")
N=45; half=lambda x:(x*23)%N
units=[u for u in range(1,N) if math.gcd(u,N)==1]
origins=[]; seen=set()
for v in range(N):
    for u in units:
        T=frozenset({(v-8*u)%N,(v+8*u)%N})
        if T not in seen: seen.add(T); origins.append((v,u,T))
bank=Bank(origins)
Mstep=lambda S:frozenset(half(a+b) for a in S for b in S)
rounds=[frozenset({3,42,5,40})]
for _ in range(4): rounds.append(Mstep(rounds[-1]))
q=bank.read(lambda o:o[2])
for k in range(5):
    W=bank.read(lambda o,k=k:frozenset((o[0]+o[1]*x)%N for x in rounds[k]))
    judge(f"round {k} set, origin",W,q,expect=(k<=3))
W4=bank.read(lambda o:frozenset((o[0]+o[1]*x)%N for x in rounds[4]))
st,wit=force(W4,W4[0],q); print("force(round 4 set, its one value, origin) =",st,"with",len(wit),"witnessed answers")
print("== C. Quantized pairings (3-studies/memory-and-records/persistent-memory/Precision.md section 6): label plus readout")
D_=(3**33-1)//2
A=[938525771385702,972412021026704,1007145558470145,1041889556256827,1042318494501108,1008008601352550,973269833742351,938091470606255]
T=[2,6,10,14,18,22,26]
def bins(a,n):
    U=((-3)**n*a)%D_
    return tuple((((r)%(2*D_))*9)//(2*D_) for r in (2*U,2*U+D_,-2*U,-2*U+D_))
bank=Bank(range(8)); q=bank.read(lambda i:i)
judge("bins at time 2, start",bank.read(lambda i:bins(A[i],2)),q,expect=False)
judge("bins at time 2 + one stored bit, start",record(bank.read(lambda i:bins(A[i],2)),bank.read(lambda i:min(i,[k for k in range(8) if k!=i and bins(A[k],2)==bins(A[i],2)][0])==i)),q,expect=True)
lab3=bank.read(lambda i:i)
print("one fixed label for all seven times must make every (label, bins_t) record cover the start:",
      all(covers(record(lab3,bank.read(lambda i,t=t:bins(A[i],t))),q)[0] for t in T),"with 8 labels;",
      "with any 4-valued label some time fails:",all(not all(covers(record(bank.read(lambda i,L=L:L[i]),bank.read(lambda i,t=t:bins(A[i],t))),q)[0] for t in T) for L in itertools.product(range(4),repeat=8) if L[0]==0))
print("== D. Unknown subspace (3-studies/memory-and-records/continuation-readout)")
def span(g):
    s={0}
    for x in g: s|={y^x for y in s}
    return frozenset(s)
subs=sorted({span(c) for k in range(4) for c in itertools.combinations(range(1,8),k)},key=lambda s:(len(s),sorted(s)))
bank=Bank(subs); q=bank.read(lambda W:W)
ans=lambda U:bank.read(lambda W,U=U:int(span(list(W)+list(U))==frozenset(range(8))))
six=next(Q for Q in itertools.combinations(subs,6) if covers(record(*[ans(U) for U in Q]),q)[0])
judge("six answers [W+U=V], W",record(*[ans(U) for U in six]),q,expect=True)
print("every five answers: refute covers for all",sum(1 for Q in itertools.combinations(subs,5) if not covers(record(*[ans(U) for U in Q]),q)[0]),"of",math.comb(16,5),"five-sets")
print("== E. Three-record minimum (3-studies/memory-and-records/memory-from-composition/core.md): reuse as covers")
S_=['a','b','c']; o={'a':0,'b':0,'c':1}
op={('a','c'):'a',('b','c'):'c'}; star=lambda x,z:op.get((x,z),x)
bank=Bank(S_)
judge("current readout o, readout after context c",bank.read(lambda x:o[x]),bank.read(lambda x:o[star(x,'c')]),expect=False)
print("== F. Clock-free (3-studies/exchange-and-witnesses/clock-free): erasure of three tests")
n=33; M_=3**n-1; Dg=M_//2; j0=(Dg+1)//2
starts=[(j0*pow(9,k,Dg))%Dg for k in range(n)]
rows=[[(18*((pow(3,t,Dg)*j)%Dg))//Dg for t in range(n)] for j in starts]
bank=Bank(range(n)); q=bank.read(lambda i:i)
judge("all tests but 0,1,2, start",bank.read(lambda i:tuple(rows[i][t] for t in range(n) if t not in (0,1,2))),q,expect=False)
judge("all tests but 0,2,4, start",bank.read(lambda i:tuple(rows[i][t] for t in range(n) if t not in (0,2,4))),q,expect=True)
print("== G. One message for several readers, Study 59 (obl-reconciliation-20261220/Release.md)")
bank=Bank([0,1,2]); pooled=[1,1,1]; Q1=[1,0,1]; Q2=[0,1,1]
for L in itertools.product(range(3),repeat=3):
    ok1,_=covers(record(pooled,list(L)),Q1); ok2,_=covers(record(pooled,list(L)),Q2)
    # forbid extra distinctions: at fixed view, equal answer implies equal label
    ex1,_=covers(record(pooled,Q1),list(L)); ex2,_=covers(record(pooled,Q2),list(L))
    if ok1 and ok2 and ex1 and ex2: print("a single label works:",L); break
else: print("no single label with up to 3 values satisfies covers for both readers and no extra distinction: as stated")
print("== H. HC4 six readings (3-studies/computation/hc4-native-repair), from H in hc4-residual-audit/README.md")
Nb=12; mons=[785,2145,674,1290,1108,2188]
Hf=[sum(1 for m in mons if (x&m)==m)%2 for x in range(1<<Nb)]
Wv=[(-1)**h for h in Hf]; h=1
while h<(1<<Nb):
    for i in range(0,1<<Nb,2*h):
        for j in range(i,i+h): Wv[j],Wv[j+h]=Wv[j]+Wv[j+h],Wv[j]-Wv[j+h]
    h*=2
gens=[516,144,9,2304,66,1056]
sh=lambda u:[0]+[0]
def S(u):
    s=0
    for k in range(6):
        if u>>k&1: s^=gens[k]
    return s
bank=Bank(range(64)); q=bank.read(lambda u:u)
rd=lambda t:bank.read(lambda u:((Wv[t^S(u)]-Wv[t])//64)%2)
judge("readings at 19,26,37,44,81,103, u",record(*[rd(t) for t in (19,26,37,44,81,103)]),q,expect=True)
judge("readings at 19,26,37,44,81, u",record(*[rd(t) for t in (19,26,37,44,81)]),q,expect=False)
print("== I. Junction Theorem as covers (3-studies/exchange-and-witnesses/descent-3e80-ports): the sensor history record against the relative state")
import random
random.seed(5)
def blocks(n,E):
    adj={i:[] for i in range(n)}
    for a,b in E: adj[a].append(b); adj[b].append(a)
    disc={}; low={}; st=[]; out=[]; t=[0]
    def dfs(u,p):
        disc[u]=low[u]=t[0]; t[0]+=1
        for v in adj[u]:
            if v==p: continue
            if v not in disc:
                st.append((u,v)); dfs(v,u); low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    comp=set()
                    while True:
                        e=st.pop(); comp|=set(e)
                        if e==(u,v): break
                    out.append(comp)
            elif disc[v]<disc[u]: st.append((u,v)); low[u]=min(low[u],disc[v])
    dfs(0,-1); return out
def rS(n,E,S):
    Bk=blocks(n,E); d={}
    for b in Bk:
        for v in b: d[v]=d.get(v,0)+1
    D={v for e in S for v in e}
    return sum(len(b)-2 for b in Bk if b&D)+sum(d[v]-1 for v in d if d[v]>1 and v in D)
def predict_record(n,E,S,piv,L):
    states=[s for s in itertools.product(range(4),repeat=n) if sum(1 for i in range(n) if s[i]%2!=s[0]%2) in (1,n-1)]
    def step(s,e):
        p,q=piv[e]
        if s[p]%2==s[q]%2: return s,0
        t=list(s); t[p]=(2*s[p]-s[q])%4; t[q]=s[p]; return tuple(t),1
    obs=lambda s:tuple(int(s[a]==s[b]) for a,b in S)
    def prof(s):
        out=[obs(s)]; frontier=[(s,())]
        for _ in range(L):
            nf=[]
            for x,w in frontier:
                for k,e in enumerate(E):
                    y,f=step(x,e); out.append((w+(k,),f,obs(y))); nf.append((y,w+(k,)))
            frontier=nf
        return tuple(out)
    return states,prof
frame=lambda s:min(tuple((sg*v+c)%4 for v in s) for sg in (1,-1) for c in range(4))
agree=0; total=0
for n,E in ((4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(1,2),(2,0),(2,3)]),(4,[(0,1),(1,2),(2,3),(3,0)])):
    piv={e:(e if random.random()<.5 else (e[1],e[0])) for e in E}
    for k in range(len(E)+1):
        for S in itertools.combinations(E,k):
            states,prof=predict_record(n,E,list(S),piv,n+2)
            bank=Bank(states)
            ok,_=covers(bank.read(prof),bank.read(frame))
            total+=1; agree+= ok==(rS(n,E,S)==n-2)
print(f"covers(sensor history to depth n+2, relative state) proves exactly when r(S) = n-2: {agree} of {total} (graph, sensor set) cases")
