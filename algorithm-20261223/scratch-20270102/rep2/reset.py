import itertools
def good_counts(U,N,nmax):
    # U: dict (b,e) -> (out_bit, e'); S_n = reservoirs that give output 0 for every n-bit input sequence
    S=set(range(N)); out=[len(S)]
    for n in range(1,nmax+1):
        S={e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in prevS for b in (0,1))} if False else S
        out.append(None)
    return out
def S_sizes(U,N,nmax):
    sizes=[N]; prev=set(range(N))
    for n in range(1,nmax+1):
        cur={e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in prev for b in (0,1))}
        sizes.append(len(cur)); prev=cur
    return sizes
ok_bound=True; attained=True
for N in range(1,5):
    dom=[(b,e) for b in (0,1) for e in range(N)]
    best=[0]*4
    for p in itertools.permutations(dom):
        U=dict(zip(dom,p)); s=S_sizes(U,N,3)
        ok_bound&= all(s[n]<=N//2**n for n in range(4))
        best=[max(a,b) for a,b in zip(best,s)]
    attained&= best==[N//2**n for n in range(4)]
cons=True
for N in range(1,65):
    U={(b,e):divmod(2*e+b,N) for b in (0,1) for e in range(N)}
    cons&= S_sizes(U,N,8)==[N//2**n for n in range(9)]
N=512
F={(b,e):divmod(2*e+b,N) for b in (0,1) for e in range(N)}
inv={v:k for k,v in F.items()}
Bk={(q,r):inv[(q,r)] for q in (0,1) for r in range(N)}   # backward device: input q, reservoir r -> (b, e)
def sets(U,nmax):
    out=[set(range(N))]
    for n in range(1,nmax+1):
        out.append({e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in out[-1] for b in (0,1))})
    return out
SF=sets(F,11); SB=sets(Bk,11)
dirn=[(len(SF[n]),len(SB[n]),len(SF[n]&SB[n])) for n in range(12)]
want=[(2**(9-n) if n<=9 else 0,)*2+(2**max(9-2*n,0) if n<=9 else 0,) for n in range(12)]
print("bound |S_n| <= floor(N/2^n) for every permutation, N=1..4:",ok_bound,"| maximum attained:",attained,"| construction sharp for N=1..64, n<=8:",cons)
print("N=512 forward, backward, both:",dirn[:11])
print("matches 2^(9-n), 2^(9-n), 2^max(9-2n,0) for n<=9 and 0 beyond:",dirn==want)
