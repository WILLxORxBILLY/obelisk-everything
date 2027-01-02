import numpy as np, itertools
def f2rank(vecs):
    basis=[]
    for v in vecs:
        for b in basis: v=min(v,v^b)
        if v: basis.append(v)
    return len(basis)
for N in (2,4,8,16):
    exact=0; counts={}
    for x in range(2**N):
        bits=[(x>>t)&1 for t in range(N)]
        per=min(d for d in range(1,N+1) if N%d==0 and all(bits[t]==bits[(t+d)%N] for t in range(N)))
        if per!=N: continue
        exact+=1
        shifts=[sum(bits[(t+j)%N]<<t for t in range(N)) for j in range(N)]
        ones=(1<<N)-1
        q_with=f2rank(shifts+[ones]); q_mod=f2rank([s for s in shifts]+[ones])-1 if True else 0
        q_plain=f2rank(shifts)
        S=np.array([[1-2*bits[(t+j)%N] for t in range(N)] for j in range(N)],dtype=float)
        r=np.linalg.matrix_rank(S)
        rev=all(bits[(t+N//2)%N]==1-bits[t] for t in range(N))
        key=(q_with,q_plain,r,rev); counts[key]=counts.get(key,0)+1
    minq=min(k[0] for k in counts); minq2=min(k[1] for k in counts); minr=min(k[2] for k in counts)
    both_with=sum(c for k,c in counts.items() if k[0]-1==N//2 and k[2]==N//2)
    both_plain=sum(c for k,c in counts.items() if k[1]==N//2 and k[2]==N//2)
    rev_n=sum(c for k,c in counts.items() if k[3])
    print(N,"exact",exact,"min q(with 1)",minq,"min q(shifts)",minq2,"min r",minr,"| q_mod1=r=N/2:",both_with,"| q_shifts=r=N/2:",both_plain,"| half-reversal:",rev_n,
          "| rev implies both(plain):",all((k[1]==N//2 and k[2]==N//2) for k in counts if k[3]), "both implies rev:", all(k[3] for k in counts if k[1]==N//2 and k[2]==N//2))
