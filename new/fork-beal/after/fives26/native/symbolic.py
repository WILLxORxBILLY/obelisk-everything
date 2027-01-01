"""Audit TwoFives.obl with squarefree GF(2) polynomials on forty arbitrary inputs.

No compiler imports. The raw native arrays are checked on their declared domain,
then each raw wire is made indeterminate for the all-input certificate.
"""
from pathlib import Path
from collections import Counter
from itertools import product
import hashlib,json,re,sys

here=Path(__file__).resolve().parent
def load(p):return json.loads((here/p).read_text())
cell=load('../../bank24/core/cell.json')
V=load('../../bank24/four.json')['truth']
cert=load('certificate.json')
src=(here/'TwoFives.obl').read_text()
assert hashlib.sha256(src.encode()).hexdigest()==cert['native']['sha256']
assert set(cell['labels'])==set(range(16))
def pack(v):return sum(int(x)<<i for i,x in enumerate(v))
q=pack(cell['signs'])
orbit={q}
while True:
    nexts={pack(f>>t&1 for t in perm)for f in orbit for perm in cell['actions']}
    if nexts<=orbit:break
    orbit.update(nexts)
def rank_masks(rows):
    pivot={}
    for w in rows:
        while w:
            k=w.bit_length()-1
            if k not in pivot:
                pivot[k]=w
                break
            w^=pivot[k]
    return len(pivot)
differences=[f^q for f in orbit]
assert len(orbit)==60 and rank_masks(differences)==13
assert rank_masks(V)==rank_masks(V+differences)==13 and rank_masks(V+[q,65535])==15

# A polynomial is a set of monomial masks. XOR is symmetric difference.
def mul(a,b):
    ret=set()
    for x in a:
        for y in b:ret.symmetric_difference_update({x|y})
    return ret
def polyxor(items):
    out=set()
    for t in items:out^=t
    return out
def variables(f,i):
    # Subset inversion of a local sixteen-bit truth table.
    coeff=[f>>k&1 for k in range(16)]
    for bit in (1,2,4,8):
        for k in range(16):
            if k&bit:coeff[k]^=coeff[k^bit]
    for u in range(16):
        assert sum(b for t,b in enumerate(coeff)if u&t==t)%2==f>>u&1
    return {k<<(4*i) for k,b in enumerate(coeff) if b}

# Strictly parse the straight-line fragment. A product is allowed only as
# a top-level change on the next paid wire. The targets are never operands.
def expression(s,bank,paid):
    def parse(i,top):
        m=re.compile(r'w(\d+)').match(s,i)
        if m:
            assert not top
            return bank[int(m[1])],m.end()
        op='change(' if top else 'other('
        assert s.startswith(op,i)
        a,j=parse(i+len(op),False)
        assert s[j]==','
        b,k=parse(j+1,False)
        assert s[k]==')'
        return (mul(a,b) if top else a^b),k+1
    z,i=parse(0,paid)
    assert i==len(s)
    return z
def parse_bank():
    lines=iter(src.splitlines())
    assert next(lines)=='model TwoFives { case 256 }'
    W=[];Y=[]
    def checked(k,j):
        t=next(lines);prefix='read '+k+str(j)+' = '
        assert t.startswith(prefix)
        return t[len(prefix):]
    for i in range(40):
        raw=json.loads(checked('w',i))
        assert raw==[z[i//4]>>(i%4)&1 for z in cert['rows']]
        W.append({1<<i})
    for i in range(40,4494):W.append(expression(checked('w',i),W,True))
    for i in range(4488):Y.append(expression(checked('y',i),W,False))
    assert next(lines)=='read zero = other(w0,w0)'
    assert next(lines).startswith('read target = [')
    assert all(t.startswith(('prove ','refute '))for t in lines)
    return W,Y

def poly_rank(polys):
    piv={}
    for poly in polys:
        t=poly.copy()
        while t:
            k=max(t)
            if k not in piv:
                piv[k]=t
                break
            t^=piv[k]
    return len(piv)

def digest(polylist):
    return hashlib.sha256(json.dumps([sorted(p)for p in polylist],separators=(',',':')).encode()).hexdigest()
def describe(p):
    degree=Counter(max(k.bit_count()for k in t)for t in p)
    return dict(count=len(p),degree={str(d):v for d,v in sorted(degree.items())},
                terms=sum(map(len,p)),hash=digest(p))

def main():
    W,Y=parse_bank()
    local=[[variables(v,i)for v in V]for i in range(10)]
    local_tail=[p for x in local for p in x[4:]]
    for i in range(10):assert W[4*i:4*i+4]==local[i][:4]
    cross=[mul(local[i][s],local[j][t]) for i,j,s,t in product(range(5),range(5,10),range(13),range(13))]
    D=[mul(polyxor({1<<(4*i)}for i in J),polyxor({1<<(4*i+3)}for i in J))for J in cert['slots']]
    assert W[40:130]==local_tail and W[130:4355]==cross and W[4355:4363]==D

    def axis(I):
        return [{0}]+[p for i in I for p in local[i]]+[polyxor(variables(q,i)for i in I)]
    a,b=axis(range(5)),axis(range(5,10))
    assert poly_rank(a)==poly_rank(b)==67
    demand=[mul(x,y)for x in a for y in b]
    assert Y==demand[1:]
    assert W[4363:]==[demand[i*67+j]for i,j in product(range(1,67),repeat=2)if max(i,j)==66]
    assert poly_rank(demand)==4489
    assert poly_rank(W+[{0}])==4495
    assert poly_rank(W+Y+[{0}])==4495
    # The completed bank has exactly six excess directions, all spanned
    # by the residues of the diagonal products.
    assert poly_rank(demand+D)==4495
    rel=[mask for mask in range(1<<8)
         if poly_rank(demand+[polyxor(D[i]for i in range(8)if mask>>i&1)])==4489]
    assert rel==sorted([0]+[pack((h&t).bit_count()%2 for h in cert['labels'])for t in range(1,4)])
    blocks=dict(raw=W[:40],local=W[40:130],cross=W[130:4355],diagonal=D,finish=W[4363:],outputs=Y)
    summary={name:describe(items)for name,items in blocks.items()}
    print('PASS actual four-actor orbit 60, contrast rank 13, sign and unit independent')
    print('PASS exact squarefree ANF on',1<<40,'assignments, 4454 products, 4488 outputs')
    print('class ranks 67 and 67, full demand rank 4489, raw plus gates plus unit rank 4495')
    print('eight-diagonal combinations in demand',rel,'excess rank 6')
    for name,details in summary.items():print(name,details)
    doc=dict(inputs=1<<40,wire_count=len(W),outputs=len(Y),dimension=4489,excess=6,relations=rel,
             source=cert['native']['sha256'],blocks=summary)
    target=here/'symbolic.json'
    value=json.dumps(doc,indent=1,sort_keys=True)+'\n'
    if '--write'in sys.argv:target.write_text(value)
    assert target.read_text()==value
if __name__=='__main__':main()
