"""Binary alternating forms on a presentation of the requested products. Python 3.9+."""
from itertools import combinations, permutations, product
from collections import Counter
from functools import reduce
from operator import xor
from pathlib import Path
import json

def pc(x):return bin(x).count("1")
def bits(m):
    while m:
        j=m&-m
        yield j.bit_length()-1
        m^=j

def eliminate(rows):
    piv={}; null=[]
    for i,x in enumerate(rows):
        c=1<<i
        while x:
            j=x.bit_length()-1
            if j not in piv:
                piv[j]=(x,c)
                break
            u,v=piv[j]
            x^=u;c^=v
        if not x:null.append(c)
    return piv,null

def rank(rows):return len(eliminate(rows)[0])
def kernel(rows,n):
    piv,_=eliminate(rows)
    basis=[0]
    for j in range(n):
        if j in piv:continue
        v=1<<j
        for k,(row,_) in sorted(piv.items()):
            if pc(v&row)%2:v|=1<<k
        basis += [v^b for b in basis]
    return basis

def counters(lines,r):
    # Only the labels in use and extra independent labels are needed.
    used=sorted(set(x for l in lines for x in l))
    for i in range(r):
        if rank(used+[1<<i])>len(eliminate(used)[0]):used.append(1<<i)
    assert rank(used)==r
    rel,dep=eliminate(sum(1<<used.index(x) for x in l) for l in lines)
    free=[i for i in range(len(used)) if i not in rel]
    w=len(free)
    v={used[i]:1<<j for j,i in enumerate(free)}
    for i,(row,_) in sorted(rel.items()):
        v[used[i]]=reduce(xor,(v[used[k]] for k in bits(row^(1<<i))),0)
    pi=[sum(((used[i]>>j)&1)<<k for k,i in enumerate(free)) for j in range(r)]
    assert all(sum((pc(a&row)%2)<<j for j,row in enumerate(pi))==x for x,a in v.items())
    pairs=list(combinations(range(w),2))
    def wedge(a,b):
        return sum(((((a>>i)&(b>>j))^((b>>i)&(a>>j)))&1)<<k for k,(i,j) in enumerate(pairs))
    eq=[wedge(v[a],v[b]) for a,b,c in lines]
    for depmask in dep:
        # Odd swaps when sorting the concatenation by original label.
        word=[x for j in bits(depmask) for x in lines[j]]
        assert all(i%2==0 for i in Counter(word).values())
        eq.append(reduce(xor,(wedge(v[x],v[y]) for j,x in enumerate(word) for y in word[j+1:] if x>y),0))
    answers=Counter()
    for form in kernel(eq,len(pairs)):
        K=[0]*w
        for k in bits(form):
            i,j=pairs[k]; K[i]|=1<<j; K[j]|=1<<i
        assert all(pc(form&x)%2==0 for x in eq)
        rk=rank(K)
        assert rk%2==0
        answers[(rank(K+pi)-rk//2,rk,w)]+=1
    return answers

def B(a,b):return pc((((a&5)<<1)|((a&10)>>1))&b)%2
def maps(lines):
    for a,b in permutations(range(1,16),2):
        if not B(a,b):continue
        for c,d in permutations([x for x in range(1,16) if B(x,a)==B(x,b)==0],2):
            if not B(c,d):continue
            f=[reduce(xor,([a,b,c,d][i] for i in bits(j)),0) for j in range(16)]
            yield [1<<lines.index(sorted(f[x] for x in l)) for l in lines]

def census():
    data=json.loads(Path('menus.json').read_text())
    lines=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2) if not B(a,b)})
    assert list(map(list,lines))==data['lines']
    # Independent direct sign assignment for the unrestricted floor witness B.
    def minus(a,b):
        p=0
        for x,y in [(a%4,b%4),(a//4,b//4)]:
            if x*y and x!=y:p+=1 if (x,y) in ((1,3),(3,2),(2,1)) else -1
        assert p%2==0
        return p%4==2
    parity=sum(1<<j for j,(a,b,c) in enumerate(lines) if minus(a,b))
    coeff=[sum(1<<(x-1) for x in l) for l in lines]
    good=set()
    for s in range(1<<15):
        allowed=32767^parity^sum((pc(s&row)%2)<<j for j,row in enumerate(coeff))
        good.add(allowed)
    for j in range(15):good.update([m&~(1<<j) for m in good])
    perms=list(maps(data['lines']))
    assert len(perms)==720
    def orbit(m):return {sum(p[i] for i in bits(m)) for p in perms}
    grids,pets,extras=[orbit(m) for m in (2587,14174,14175)]
    assert (len(grids),len(pets),len(extras))==(10,6,30)
    assert grids==set(data['grids']) and pets==set(data['pets'])
    found={m:2 for m in good}
    groups=0
    for m in range(1<<15):
        if m in found:continue
        p=counters([lines[i] for i in bits(m)],4)
        groups+=1
        for h in orbit(m):
            assert h not in found
            found[h]=min(p)[0]
    for m in range(1<<15):
        force=any(m&g==g for g in grids|extras)
        assert found[m]==(4 if force else 3 if m in pets else 2)
    print('Two cells. Signed lift qubit counts',sorted(Counter(found.values()).items()))
    print('Nontrivial orbits solved by binary elimination',groups)
    for m in (2587,14174,14175):
        p=counters([lines[i] for i in bits(m)],4)
        print('Mask',m,'(qubits, rank, presentation dimension) -> forms',sorted(p.items()))
        for s in range(1,6):
            ext=min(max(k,(k+rk//2+2*s+1)//2) for k,rk,w in p)
            assert ext==max(4,2+s)
        # Check the forms that descend to the four original bits.
        assert min(k for k,rk,w in p if k+rk//2==4)==4
    print('Representative grid, Petersen, and eleven-line costs with one and two free cells: 4, 4.')
    # Check the sharp integer step used by the general gap proof.
    for n in range(1,15):
        q=1<<n
        for a in range(1,q):
            assert (a&-a)**2<=q*q//4
        for a in range(q,2*q):
            assert (a%q==0)==(a==q)
    print('Divisibility inequalities checked through 14 cells.')
if __name__=='__main__':
    assert __debug__
    census()
