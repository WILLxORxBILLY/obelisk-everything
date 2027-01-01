"""Descent on the output directions seen by all downstream operands at once."""
from packed import *
from early import parity
UNIT=(1<<32)-1
def cross(a,b):return (a&b&UNIT)|((a&b)&(UNIT<<32))
def extract(g):
    blocks,L,R,c=lower(g)
    assert blocks[2]==7
    # Keep original product order in the downstream circuit.
    rows,n=flatten(g); p=n-14
    count=len(L[0])
    end=44+count
    assert all(z.bit_length()<=58 for z in rows[:end*2])
    P=rows[2*end:]
    Z=[pack(r>>(58+i)&1 for r in P) for i in range(count)]
    H=[];F=[]
    for a,b in L[0]:
        H.append(tuple(x for x in (b&~UNIT,a&~UNIT) if x))
        F.append([x&UNIT for x,h in ((a,b),(b,a)) if h&~UNIT])
    assert all(len(h) in (1,2) for h in H)
    return H,F,Z,rows,blocks

def weight(a):return min(a.bit_count(),32-a.bit_count())
def cost(t):
    a=sum(weight(x) for x in t)
    if len(t)==1:return a
    u,v=t
    return a+min((i&j&UNIT).bit_count() for i in [u,~u] for j in [v,~v])
def descend_linear(H,F,Z):
    inc={}
    for i,row in enumerate(H):
        for j,h in enumerate(row):inc.setdefault(h,[]).append((i,j))
    def score():return sum(map(cost,F))+sum(z.bit_count() for z in Z)
    prices=[score()];tests=0
    while True:
        changed=0
        # Recover the span that may be added to each shared direction.
        spaces={h:[Z[i] for i,j in items] for h,items in inc.items()}
        look={h:space(v) for h,v in spaces.items()}
        choices={}
        for i,row in enumerate(H):
            if row not in choices:
                v=spaces[row[0]] if len(row)==1 else common(*[spaces[h] for h in row])
                choices[row]=v+[x^y for x,y in itertools.combinations(v,2)]
            best=0
            for u in choices[row]:
                if not u:continue
                maps=[look[h](u) for h in row]
                if any(m is None for m in maps):continue
                edits={}
                for j,(h,m) in enumerate(zip(row,maps)):
                    for k in m:
                        pi,pj=inc[h][k]
                        if pi==i:break
                        edits.setdefault(pi,F[pi].copy())[pj]^=F[i][j]
                    else:continue
                    break
                else:
                    tests+=1
                    delta=(Z[i]^u).bit_count()-Z[i].bit_count()+sum(cost(v)-cost(F[a]) for a,v in edits.items())
                    if delta<best:best=delta;move=u,edits
            if best:
                u,edits=move
                Z[i]^=u
                for j,v in edits.items():F[j]=v
                changed+=1
                for h in row:
                    spaces[h]=[Z[a] for a,b in inc[h]];look[h]=space(spaces[h])
        if not changed:break
        assert score()<prices[-1]
        prices.append(score())
    return dict(prices=prices,tests=tests)

def remake(g,run=True):
    H,F,Z,rows,blocks=extract(g)
    before=Z.copy()
    info=descend_linear(H,F,Z) if run else {}
    n=Net(13);base=[1]+list(range(2,15))
    def form(r):return n.parity([base[j] for j in bitlist(r)])
    for i in range(44):base.append(n.op('change',form(rows[2*i]),form(rows[2*i+1])))
    A=evalnet(n.result(),8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
    def indicator(mask,j):
        x=0
        for t,bit in enumerate(bitlist(mask)):x|=((j>>t)&1)<<bit
        return pack(k&mask==x for k in range(8192))
    get=space([A[v] for v in base])
    def signal(x):
        p=get(x);assert p is not None
        return sum(1<<i for i in p)
    atoms=[signal(indicator(w,j)) if get(indicator(w,j))!=None else None for w in blocks[:2] for j in range(32)]
    def f(x):return parity(atoms[i] for i in bitlist(x))
    original=[f(cross(a,b)) for a,b in lower(g)[1][0]]
    def corrected(h,t):
        a,b=h[0],t[0]
        if len(h)==2:a^=t[1];b^=h[1]
        best=None
        for u in [a,a^UNIT]:
            for v in [b,b^UNIT]:
                diff=f(cross(a,b))^(f(b) if a!=u else 0)^(f(a) if b!=v else 0)^int(a!=u and b!=v)
                q=(f(u).bit_count()+f(v).bit_count()+diff.bit_count(),f(u),f(v),diff)
                if best is None or q<best:best=q
        _,l,r,extra=best
        return n.op('other',n.op('change',form(l),form(r)),form(extra))
    base.extend([corrected(h,t) for h,t in zip(H,F)])
    P=rows[88+len(Z)*2:]
    def row(i):
        r=P[i]
        for j,z in enumerate(before):
            if z>>i&1:r^=(1<<(58+j))^original[j]
        for j,z in enumerate(Z):
            if z>>i&1:r^=1<<(58+j)
        return form(r)
    for i in range(0,len(P)-64,2):base.append(n.op('change',row(i),row(i+1)))
    n.roots=[row(i) for i in range(len(P)-64,len(P))]
    return share(n.result())[0],info
def collection():
    return {'equal':readnet('initial/pulse3.json'),'small':readnet('initial/pulse5.json'),'min':readnet('initial/minimum3.json')}
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    bill={}
    for key,g in collection().items():
        a,b=remake(g)
        bill[key]=dict(**verify_all(a,Y),**b)
        print(key,bill[key],flush=True)
        dump(key+'.json',a)
    dump('bill.json',bill)
