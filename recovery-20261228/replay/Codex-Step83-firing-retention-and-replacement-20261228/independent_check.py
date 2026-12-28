from itertools import permutations, combinations, product
from collections import Counter
def B(a,x,k):
    m=(1<<k)-1
    return (((a&m)&(x>>k)).bit_count()+((x&m)&(a>>k)).bit_count())%2
def T(a,x,k): return x^a if B(a,x,k) else x
def cd(W,k): return any(all(B(q,w,k) for w in W) for q in range(1<<(2*k)))
def consistent(W,k):
    # XOR elimination with RHS 1; row coefficients swapped halves.
    m=(1<<k)-1
    piv={}
    for w in W:
        z=((w&m)<<k)|(w>>k); rhs=1
        while z:
            i=z.bit_length()-1
            if i not in piv: piv[i]=(z,rhs); break
            v,t=piv[i];z^=v;rhs^=t
        else:
            if rhs: return False
    return True
def run():
    check=Counter()
    for k in [1,2,3]:
        V=range(1<<(2*k))
        for a,x in product(V,repeat=2):
            y=T(a,x,k); assert B(a,x,k)==B(a,y,k) and T(a,y,k)==x
            check['involution']+=1
            if B(a,x,k):
                assert cd((a,x),k) and cd((a,y),k) and not cd((a,x,y),k)
                check['positive_pair_append_vs_replace']+=1
            for z in V:
                assert B(T(a,x,k),T(a,z,k),k)==B(x,z,k)
                check['table_conjugacy']+=1
    for mask in range(65536):
        W=[w for w in range(16) if mask>>w&1]
        assert cd(W,2)==consistent(W,2);check['constant_affine_consistency']+=1
        if mask.bit_count()<=4:
            for a in range(16):
                W2=[T(a,w,2) for w in W]
                assert cd(W,2)==cd(W2,2)
                check['constant_global_replace']+=1
    hist=Counter(); example={}
    for order in permutations([(i,j) for i in range(3) for j in range(3) if i!=j]):
        W=[1,2,3]
        for i,j in order:
            W[j]=T(W[i],W[j],1)
        pairs=sum(B(x,y,1) for x,y in combinations(W,2))
        hist[(pairs,len(set(W)))]+=1;example.setdefault((pairs,len(set(W))),[order,W])
    assert hist=={(3,3):336,(2,2):384}
    print(dict(check));print('triangle replacement',hist);print('witnesses',example)
    # A single pairwise target replacement, in contrast to a global T_a,
    # can change constant feasibility in a world of size >=3.
    W=[1,2,3]; replaced=[1,T(1,2,1),3]
    assert not cd(W,1) and cd(replaced,1)
    print('single replacement',W,replaced,cd(W,1),cd(replaced,1))
if __name__=='__main__': run()
