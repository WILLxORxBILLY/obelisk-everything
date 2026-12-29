"""Independently compute old and completed answers for the square identity."""
from pathlib import Path
from itertools import product
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'sparse'))
from Completion import stack, display, mask, polynomial
from Verify import quotient, submonoids, laws

def check(T,e,v):
    n=len(v)
    S=range(n)
    Q=[mask(t for t in S if v[T[x][t]]) for x in S]
    assert len(set(Q))==n
    cols=set()
    for p,t in product(S,repeat=2):
        u=T[T[t][p]][t]
        for j in [T[p][t],T[t][p]]:
            if j!=u:cols.add((1<<j)^(1<<u))
    D=lambda r:mask(i for i,b in enumerate(cols) if (r&b).bit_count()%2)
    record={}
    for x in S:
        assert record.setdefault(D(Q[x]),Q[T[x][x]])==Q[T[x][x]]
    # Every nonempty multiplicative support is a principal upper set.
    J=[{T[T[p][x]][q] for p,q in product(S,repeat=2)} for x in S]
    B={mask(x for x in S if a in J[x]) for a in S}
    bits=[b for b in sorted(B) if b!=(1<<n)-1 and
          all(((b>>x)&(b>>y)&1)==(b>>T[x][y]&1) for x,y in product(S,repeat=2))]
    assert all(D(b)==0 for b in bits)
    hb=[mask(i for i,b in enumerate(bits) if b>>x&1) for x in S]
    decoder={0:0}
    for x in S:
        assert decoder.setdefault(D(Q[x]),hb[x])==hb[x]
    # Compare compressed and full equality including every toggle.
    C={}
    for x in S:
        for u in range(1<<len(bits)):
            r=Q[x]
            for i,b in enumerate(bits):
                if u & hb[x] & (1<<i): r^=b
            assert D(Q[x])==D(r)
            assert decoder[D(r)]==hb[x]
            assert C.setdefault(r,hb[x])==hb[x]
    for r,b in C.items():
        for i,k in enumerate(bits):
            t=r^k if b>>i&1 else r
            assert C[t]==b
        for z in S:
            t=mask(j for j in S if r>>T[z][j]&1)
            assert C[t]==b&hb[z]
    return len(C)

def program():
    words=[(i,u) for i in range(9) for u in range(2) if i<6 or u==0]
    def read(i,u,j):
        return display(stack(i,j))^(u if i<6 and j<6 else 0)
    before=[[read(i,u,j) for i,u in words] for j in range(9)]
    after=[[read(i,u^1,j) for i,u in words] for j in range(9)]
    assert len(set(zip(*before)))==15
    raw=Path('Program.obl').read_text()
    for name,arr in [('top',[int(i<6) for i,u in words]),('final',after[0])]+[
            ('r'+str(j),before[j]) for j in range(4)]:
        assert 'read '+name+' = ['+','.join(map(str,arr))+']' in raw
    for k,(i,u) in enumerate(words):
        flip=(before[0][k]^before[1][k]) | (before[2][k]^before[3][k])
        assert flip==(i<6)
        assert all(after[j][k]==(before[j][k]^(flip if j<6 else 0)) for j in range(9))
    print('15 completed states distinguished using 9 old columns, one product verified')

def sample():
    tables=set()
    for c,e,lam in laws(4):
        def mul(x,y):
            z=0
            for i,j in product(range(4),repeat=2):
                if x>>i&y>>j&1: z ^= c[i][j]
            return z
        S=set(range(16))
        t={(x,y):mul(x,y) for x,y in product(S,repeat=2)}
        for T in submonoids(S,e,t):
            tables.add(quotient(T,e,t,lambda x:(x&lam).bit_count()%2))
    total=sum(check(*a) for a in tables)
    print('all nonconstant multiplicative bits in',len(tables),'indexed quotients, completed states',total)
    for T,e,mul,view in [(range(9),0,stack,display),([0,1,2,4,5,8,10],1,polynomial,lambda x:x>>3)]:
        t={(x,y):mul(x,y) for x,y in product(T,repeat=2)}
        print(len(T),'old states, with all nonconstant multiplicative bits',check(*quotient(T,e,t,view)))

if __name__=='__main__':
    program()
    sample()
