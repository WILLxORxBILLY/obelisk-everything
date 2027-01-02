import itertools, random
N=12; ALL=(1<<N)-1; mons=[785,2145,674,1290,1108,2188]
def wht(f):
    W=[(-1)**b for b in f]; h=1
    while h<(1<<N):
        for i in range(0,1<<N,2*h):
            for j in range(i,i+h): W[j],W[j+h]=W[j]+W[j+h],W[j]-W[j+h]
        h*=2
    return W
H=[sum(1 for m in mons if (x&m)==m)%2 for x in range(1<<N)]
WH=wht(H)
lin=lambda s,x:bin(s&x).count('1')%2
# (a) modulus 64: affine residuals a.x + c passing at all frequencies
passing=[(s,c) for s in range(1<<N) for c in (0,1) if all((WH[t^s]*(-1)**c-WH[t])%64==0 for t in range(1<<N))]
gens=[516,144,9,2304,66,1056]
span={0}
for g in gens: span|={x^g for x in span}
a_ok=len(passing)==64 and {s for s,c in passing}==span and all(c==0 for s,c in passing)
mask9_mod128=any((WH[t^9]-WH[t])%128 for t in range(1<<N))
# (b) DC values
dc=(WH[0],WH[0]%128,(-WH[0])%128)
# (c) the pair-union matrix: unknowns U = quadratic (66) and linear (12) masks; rows T = 3-element frequency masks
U=[1<<i|1<<j for i,j in itertools.combinations(range(N),2)]+[1<<i for i in range(N)]
pairs=list(itertools.combinations(mons,2))
Ts=[1<<a|1<<b|1<<c for a,b,c in itertools.combinations(range(N),3)]
M=[[sum(1 for A,B in pairs if (T|u|A|B)==ALL)%2 for u in U] for T in Ts]
def rank(rows):
    rows=[int(''.join(map(str,r)),2) for r in rows]; basis=[]
    for v in rows:
        for b in basis: v=min(v,v^b)
        if v: basis.append(v)
    return len(basis)
rk=rank(M)
# (d) the formula against direct Walsh sums, random degree-<=2 residuals
random.seed(9); form_ok=True
for _ in range(25):
    qc={u:random.randint(0,1) for u in U}
    q=[sum(qc[u] for u in U if (x&u)==u)%2 for x in range(1<<N)]
    Wf=wht([H[x]^q[x] for x in range(1<<N)])
    for T,row in zip(random.sample(Ts,40),[None]*40):
        idxT=Ts.index(T)
        subs=[u for u in range(1<<N) if (u&T)==u]
        dT=sum((Wf[u]-WH[u])*(-1)**(3-bin(u).count('1')) for u in subs)
        form_ok&= dT%64==0 and (dT//64)%2==sum(qc[u]*M[idxT][k] for k,u in enumerate(U))%2
print("modulus 64: passing affine residuals",len(passing),"= span of the six masks, no complements:",a_ok,"| mask 9 visible mod 128:",mask9_mod128)
print("W_H(0), residue, complement residue:",dc,"(2160, 112, 16)")
print("unknowns",len(U),"(78) | rank of the pair-union matrix over all 220 triples:",rk,"| d_T/64 formula matches direct Walsh sums (25 residuals x 40 triples):",form_ok)
