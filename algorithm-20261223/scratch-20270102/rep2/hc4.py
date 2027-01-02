import itertools, collections
N=12; mons=[785,2145,674,1290,1108,2188]
H=[sum(1 for m in mons if (x&m)==m)%2 for x in range(1<<N)]
W=[(-1)**h for h in H]
h=1
while h<(1<<N):                                   # unnormalized Walsh-Hadamard transform
    for i in range(0,1<<N,2*h):
        for j in range(i,i+h): W[j],W[j+h]=W[j]+W[j+h],W[j]-W[j+h]
    h*=2
gens=[516,144,9,2304,66,1056]
S=[0]*64
for u in range(64):
    s=0
    for k in range(6):
        if u>>k&1: s^=gens[k]
    S[u]=s
col=lambda t:tuple(((W[t^S[u]]-W[t])//64)%2 for u in range(64))
assert all((W[t^S[u]]-W[t])%64==0 for t in range(1<<N) for u in range(64))
cols={t:col(t) for t in range(1<<N)}
distinct=set(cols.values())
def anf(f):
    a=list(f)
    for k in range(6):
        for u in range(64):
            if u>>k&1: a[u]^=a[u^(1<<k)]
    return a
def deg(f):
    a=anf(f); return max([bin(u).count('1') for u in range(64) if a[u]] or [0])
degs=collections.Counter(deg(f) for f in distinct)
def separates(T): return len({tuple(cols[t][u] for t in T) for u in range(64)})==64
first=[19,26,37,44,81,103]; second=[23,30,85,135,1079,308]
# restricted family: column at 0 XOR a linear form a.u  (as functions of u)
lin=lambda a:tuple(bin(a&u).count('1')%2 for u in range(64))
c0=cols[0]
fam=[tuple(c0[u]^lin(a)[u] for u in range(64)) for a in range(64)]
fam_in=sum(1 for f in fam if f in distinct)
fam_w=sorted({sum(f) for f in fam})
def min_from(F):
    for k in range(1,8):
        for T in itertools.combinations(F,k):
            if len({tuple(f[u] for f in T) for u in range(64)})==64: return k
fam_none_balanced=all(sum(f)!=32 for f in fam)
seven=[c0]+[fam[1<<k] for k in range(6)]
fam_min=('7' if fam_none_balanced and len({tuple(f[u] for f in seven) for u in range(64)})==64 else '?')
bal=[f for f in distinct if sum(f)==32]
def quad(f):
    a=anf(f); return tuple(a[u] if bin(u).count('1')==2 else 0 for u in range(64))
grp=collections.Counter(quad(f) for f in bal)
def span_dim(fs):
    basis=[]
    for f in fs:
        v=int(''.join(map(str,f)),2)
        for b in basis: v=min(v,v^b)
        if v: basis.append(v)
    return len(basis)
grp_members=collections.defaultdict(list)
for f in bal: grp_members[quad(f)].append(f)
maxdim=max(span_dim(m) for m in grp_members.values())
def all_xor_balanced(T):
    for k in range(1,7):
        for sub in itertools.combinations(T,k):
            if sum(sum(cols[t][u] for t in sub)%2 for u in range(64))!=32: return False
    return True
def cost_table(T):
    tab=collections.Counter()
    for a in range(1,64):
        tgt=lin(a)
        for k in range(1,7):
            if any(all(len({tgt[u] for u in range(64) if tuple(cols[t][u] for t in sub)==key})==1 for key in {tuple(cols[t][u] for t in sub) for u in range(64)}) for sub in itertools.combinations(T,k)):
                tab[k]+=1; break
    return dict(sorted(tab.items()))
print("distinct columns:",len(distinct),"(952) | degree distribution:",dict(degs))
print("first six separate all 64:",separates(first),"| second six separate:",separates(second),"every nonempty XOR of the second six balanced:",all_xor_balanced(second))
print("restricted family: in catalog",fam_in,"of 64, weights",fam_w,"(28 or 36), minimum readings",fam_min,"(7)")
print("balanced columns:",len(bal),"(268) | quadratic groups by size:",sorted(collections.Counter(grp.values()).items()),"(16 of 16, 3 of 4) | max span dimension in a group:",maxdim,"(<= 5)")
print("cost table first set:",cost_table(first),"(6, 0, 9, 0, 48) | second set:",cost_table(second),"(10, 0, 9, 24, 20)")
