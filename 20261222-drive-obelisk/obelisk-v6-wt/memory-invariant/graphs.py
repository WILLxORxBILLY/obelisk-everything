"""Independent enumeration of witnesses, optimal two-column assignments and Pauli realizations."""
from itertools import combinations,product
from collections import Counter
import json
from lift import bits,pc,rank

def adj(n,m):
    g=[0]*n
    for i,(a,b) in enumerate(combinations(range(n),2)):
        if m>>i&1:g[a]|=1<<b;g[b]|=1<<a
    return g

def search(g):
    best=(0,0,0)
    for s in range(1<<len(g)):
        t=0
        for i in bits(s):t|=g[i]
        if not t&s:best=max(best,(pc(s)-pc(t),s,t))
    return best

def match(g):
    # Dynamic programming across all right-column occupancies.
    states={0:()}
    for i,row in enumerate(g):
        for m,edges in list(states.items()):
            for j in bits(row&~m):states.setdefault(m|(1<<j),edges+((i,j),))
    return max(states.values(),key=len)

def assignment(n,edges):
    # Vertex i supplies coordinates 2i and 2i+1.
    out=[0]*(2*n)
    for j,(a,b) in enumerate(edges):
        out[2*a]=1<<(2*j)
        out[2*b+1]=1<<(2*j+1)
    k=len(edges)
    for i,x in enumerate(out):
        if not x:
            out[i]=1<<(2*k)
            k+=1
    assert len(set(out))==2*n and rank(out)==2*n
    return out,k

def swap(x):return ((x&0x55555555)<<1)|((x&0xaaaaaaaa)>>1)
def check(n,g,out,k):
    # Simulate all Pauli labels. A Bell-basis expectation is zero for
    # unequal labels, and its sign on the diagonal is the symplectic pairing.
    def encode(x):return sum(out[i] for i in bits(x))
    ops=[encode(x) for x in range(4**n)]
    assert max(ops)<4**k and len(set(ops))==4**n
    shifts=[swap(encode(swap(d))) for d in range(4**n)]
    assert len(set(shifts))==4**n
    for x in range(4**n):
        for i in range(2*n):
            assert (pc(swap(ops[x])&shifts[1<<i])^pc(swap(x)&(1<<i)))%2==0
    supp=[sum((1<<i) for i in range(n) if (x>>(2*i))&3) for x in range(4**n)]
    pairs=0
    for x in range(1,4**n):
        t=0
        for i in bits(supp[x]):t|=g[i]
        for y in range(x+1,4**n):
            if t&supp[y] or pc(swap(x)&y)%2:continue
            a,b=ops[x],ops[y]
            assert a^b==ops[x^y]
            # At each qubit at least one letter is I or both are equal.
            assert not ((a|a>>1)&(b|b>>1)&((a^b)|((a^b)>>1))&0x55555555)
            pairs+=1
    return pairs

def check_composition():
    # Each physical Pauli coordinate is represented as a one-hot bit.
    # The Bell transfer test on basis vectors extends to every offset by bilinearity.
    tested=0
    for cells in range(1,5):
        for copies in range(2,6):
            n=cells*copies
            f=[1<<(2*x) if not z else 1<<(2*((x+cells)%n)+1)
               for x in range(n) for z in (0,1)]
            assert rank(f)==2*n
            for t in range(copies):
                sector=f[2*cells*t:2*cells*(t+1)]
                assert len({(v.bit_length()-1)//2 for v in sector})==2*cells
                tested+=1
    print("Copy encodings through four cells and five copies. Disjoint coordinate checks",tested)
    for s in range(1,7):
        # Four old X positions. New positions take available Z, then X,Z pairs.
        f=[1<<(2*i) for i in range(4)]+[1<<(2*i+1) for i in range(min(2*s,4))]
        f+=[1<<(8+i) for i in range(max(0,2*s-4))]
        assert rank(f)==4+2*s and (max(f).bit_length()+1)//2==max(4,2+s)
        for i,j in product(range(len(f)),repeat=2):
            assert pc(swap(f[i])&swap(f[j^1]))%2==(i==j^1)
    print("Explicit free-cell register assignments and basis shifts passed for one through six added cells.")

def run():
    assert __debug__
    check_composition()
    total=pairs=0
    for n in range(2,7):
        count=Counter()
        for m in range(1<<(n*(n-1)//2)):
            g=adj(n,m);d,s,t=search(g);e=match(g)
            assert all(g[i]>>j&1 for i,j in e)
            out,k=assignment(n,e)
            assert len(e)==n-d and k==n+d==2*pc(s)+n-pc(s|t)
            if n<=4:pairs+=check(n,g,out,k)
            count[k]+=1
            total+=1
        print('n =',n,'qubits -> graph count',sorted(count.items()))
    print(total,'labeled graphs. Product checks on all graphs through four cells:',pairs)
    for name,g in [('star',[62,1,1,1,1,1]),('path',[2,5,10,20,40,16]),('two triangles',[6,5,3,48,40,24])]:
        e=match(g);out,k=assignment(6,e)
        print(name,'matching',e,'qubits',k,'dimension',1<<k)
        assert k==(10 if name=='star' else 6)
if __name__=='__main__':run()
