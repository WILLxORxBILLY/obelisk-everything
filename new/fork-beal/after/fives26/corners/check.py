"""Exactly three free masks for four disjoint corners. No search over the raw operands."""
from itertools import combinations_with_replacement as multisets
from collections import Counter
from math import comb

def triples(n,a,b,both,x):
    # x is the earlier answer mask. Here Q_A has a sites, Q_B has b.
    w=int.bit_count
    def sign(i,j):
        return max(w(x^i),w(x^j),w(x^i^j))>=a and (
            not both or max(w(i),w(j),w(x^i^j))>=b)
    def support(i,j):
        if both:return w(i|j)>=b-1 and w((x^i)|(x^j))>=a-1
        return all(w(c|d)>=b-1 for c in (i,i^x) for d in (j,j^x))
    def pair(i,j):return sign(i,j) and support(i,j)
    # For the first three corners the origin is in the equal-value slice.
    N=1<<n
    adjacency=[set(j for j in range(i,N)if pair(i,j))for i in range(N)]
    for i in range(N):
        for j in sorted(adjacency[i]):
            for k in sorted(adjacency[i]&adjacency[j]):
                t=i^j^k
                # Direct rank information suffices to prove this slice is occupied.
                def final(s):
                    if not sign(t,s):return False
                    if (t^s) in (0,x):return True
                    return support(t,s)
                yield (i,j,k,t),all(final(s)for s in (i,j,k))

def census(k,l):
    n=k+(l+1)//2-2
    for both,a,b in sorted({(True,k,l),(False,k,l),(False,l,k)}):
        for w in range(max(a,b if both else 0),n+1):
            x=(1<<w)-1
            yield a,b,both,w,list(triples(n,a,b,both,x))

def main():
    from itertools import product
    for u,v,h in product([0,1],repeat=3):
        t=[u*v,u*(v^1),(u^1)*v,(u^1)*(v^1)]
        assert sum(t)==1
        for c,d in multisets(range(4),2):
            if c!=d:assert (-1)**h==(-1)**(h^t[c])+(-1)**(h^t[d])-(-1)**(h^t[c]^t[d])
    print('PASS signs, four mutually exclusive corners')
    for k,l in [(5,5),(6,5),(6,6),(7,6),(7,7)]:
        n=k+(l+1)//2-2
        for a,b,both,w,L in census(k,l):
            rem=[z for z,t in L if t]
            print('axes',a,b,'both',both,'early weight',w,'tested',comb(2**n+2,3),
                  'first three',len(L),'after fourth',len(rem),'example',rem[:1])
            if k==5 or l==6:assert not rem
            if (k,l,both,w)==(5,5,False,5):
                assert len(L)==60 and L[0][0]==(3,36,39,0)
                assert Counter(z[-1] for z,_ in L)=={0:60}
    print('PASS two fives and two sixes. Surviving signatures alone give no circuits.')
if __name__=='__main__':main()
