"""Coordinate-free constraints of a permutation echo, exact panels on resident axes."""
from echo import *
from itertools import combinations
def panel(n):
    edges=list(combinations(range(n),2)); tri=list(combinations(range(n),3))
    hits=[sum(1<<i for i,t in enumerate(tri) if set(e)<=set(t)) for e in edges]
    def good(s):
        removed=0
        for k in s:removed |= hits[k]
        piv={}
        for h in hits:
            h &= ~removed
            while h:
                k=h.bit_length()
                if k in piv:h^=piv[k]
                else:piv[k]=h;break
        return len(tri)-removed.bit_count()==len(piv)
    for size in range(len(edges)+1):
        choices=[s for s in combinations(range(len(edges)),size) if good(s)]
        if choices:break
    return [size,len(choices),[edges[k] for k in choices[0]]]
def audit(P):
    chains=[(a,b,c,5) for a,b,c in combinations(range(5),3)]
    def xors(t):return total(1<<j for j in t)
    forms=[0]*4;errors=[]
    for code in range(1024):
        cols=[[int(i==j)<<j for j in identity]for i in identity]
        for k,T in enumerate(chains):
            if code>>k&1:
                for i,j in permutations(T,2):
                    cols[i][j]^=xors(set(T)-{i,j})
        def fixed(x):
            col=[total(cols[i][j]for i in identity if x>>i&1)for j in identity]
            return all(total(col[i]for i in identity if y>>i&1)==y for y in col)
        off=[cols[i][j] for i,j in P]
        assert all(x.bit_count()%2==0 for x in off)
        assert any(off)==bool(code)
        forms[0]+=1
        if all(fixed(x)for x in E):
            forms[1]+=1
            if all(fixed(x^y) for x,y in combinations(E,2)):forms[2]+=1
            else:errors.append([code,off])
        forms[3]+=not any(off)
    assert forms==[1024,52,32,1]
    return dict(counts=forms,bad=errors)
def law():
    s=(2,1,0,3,4,5)
    for a in range(64):
        for w in range(64):
            p=identity
            if a==1 and w&4:p=orth if w&1 else s
            d=direct(E,p,I[a],I[w])
            assert d==((a&w)^(int(a==1 and bool(w&4))))
            if a==1:
                assert d in (0,1) and direct(E,identity,I[a],I[d])==d
                if a==w:assert d==a
    print("Input-dependent three-lane substitution checked on 4096 inputs.")
data={i:panel(i) for i in range(4,8)}
assert [row[:2] for row in data.values()]==[[1,6],[2,15],[4,240],[6,490]]
print("Exact resident-coordinate pair panels",data)
out=dict(panels=data,audit=audit(data[6][2]))
t=json.dumps(out,indent=1)+'\n'
if '--record' in sys.argv:Path('panel.json').write_text(t)
assert Path('panel.json').read_text()==t
law()
