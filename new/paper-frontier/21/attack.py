from flux import *
tree=[ord(x)-48 for x in Path('../20/trees.txt').read_text().splitlines()[-1].split()[-1]]
def twist(L,rng):
    G,r,W=table(L)
    k=rng.randrange(len(W))
    W=W[k:]+W[:k]
    if rng.randrange(2):W=W[::-1]
    # Arbitrary conjugation and insertion of arbitrary retraced pieces at random cuts
    for _ in range(3):
        A=rng.choices(range(len(G)),k=rng.randrange(1,2*L+9))
        k=rng.randrange(len(W))
        W=W[k:]+A+A[::-1]+W[:k]
    check(G,r,W)
    return W
if __name__=='__main__':
    rng=random.Random(21);tests=swaps=0
    for L in [4,8,12,16,20]:
        G,r,W=table(L);diverse=set();short=0;bound=0
        if L==4:W=tree
        for t in range(len(W)if L==4 else 45):
            A=W[t:]+W[:t] if L==4 else twist(L,rng)
            d=audit(L+1,A,1+rng.randrange(L-2))
            short+=d['short'];bound+=sum(d['windows']);diverse.add(d['q']);tests+=1;swaps+=d['S']
        print('d',L+8,'change counts',sorted(diverse),'short',short,'windows',bound,'cumulative tests',tests,'exchanges',swaps,flush=True)
