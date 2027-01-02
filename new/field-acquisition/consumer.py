"""Pinned Blueprint 32 input. Rebuild live delta collisions and solve both peak problems."""
from bridge import *
from hashlib import sha256
from pathlib import Path
import struct
raw=Path('blueprint.bin').read_bytes()
assert sha256(raw).hexdigest()=='abdcfd707db656ed0541f6b6657d4fe07d382b0d7cb583be5511db1dbf6ff8d5'
Y=struct.unpack('<8192Q',raw)
T={k:tuple(Y[k*8+j]^(k<<48) for j in range(8)) for k in range(1024)}
K=[k for k in T if any(T[k])]
D={x^y for x,y in combinations(K,2) if T[x]!=T[y]}
A=set(range(1,1024))-D
assert len(K)==231 and len(set(T[k] for k in K))==230 and len(A)==104 and min(A)==522
assert [(x,y) for x,y in combinations(K,2) if T[x]==T[y]]==[(278,284)]
P10=P+(37,43,53,59)
bank,scan=menu(P10,range(1,1024))
order=sorted(bank,key=lambda a:bank[a][0])
def clean(d):
    rows=[]
    for a in order:
        if not dot(a,d) and len(basis(rows+[a]))>len(rows):
            rows.append(a)
            if len(rows)==9:
                return bank[a][0],rows,d

# Binary include or exclude search. b1,b2,b3 are deficits of at least 1,2,3.
hits={a:sum(1<<d for d in D if dot(a,d)) for a in order}
need=sum(1<<d for d in D)
def test_prefix(n):
    global nodes
    nodes=0
    def visit(pool,slots,b1,b2,b3,ans):
        global nodes
        nodes+=1
        if not b1:return ans
        if len(pool)<slots or slots<1+bool(b2)+bool(b3):return
        # If there must be k hits, at most len(pool)-slots can be dropped.
        # Apply all remaining masks to quickly detect infeasible subproblems.
        u,v,w=b1,b2,b3
        for a in pool:
            h=hits[a]
            u,v,w=u&~h|v,v&~h|w,w&~h
        if u:return
        if slots==len(pool):return ans+pool
        # Projected zero is excluded by the dual weight bound.
        i=pool[-1]
        r=visit(pool[:-1],slots,b1,b2,b3,ans)
        if r:return r
        h=hits[i]
        return visit(pool[:-1],slots-1,b1&~h|b2,b2&~h|b3,b3&~h,ans+[i])
    return visit([a for a in order[:n] if a&511],13,need,need,need,[])

def execute():
    import replay
    from replay import Program, OUTPUT
    price9,rows9,kernel=min(map(clean,A))
    rows13=test_prefix(25)
    assert rows13 and test_prefix(24) is None
    out=dict(primes=P10,scan=scan,clean=rows9,kernel=kernel,protected=rows13,
             prefix24_nodes=nodes,prices={i:bank[i] for i in order[:25]})
    p=Program(len(K))
    bits=p.inputs(K,10)
    labels=list(dict.fromkeys(T[k] for k in K))
    target='['+','.join(p.inputs([labels.index(T[k]) for k in K],8))+']'
    def panel(rows):
        return [p.parity([b for j,b in enumerate(bits) if a>>j&1]) for a in rows]
    def claim(cols,subset,mode):
        p.lines.append(mode+' covers(['+','.join(x for j,x in enumerate(cols) if j not in subset)+'],'+target+')')
    x=panel(rows9)
    claim(x,[],'prove')
    for j in range(9):
        claim(x,[j],'refute')
    y=panel(rows13)
    for z in combinations(range(13),2):
        claim(y,z,'prove')
    dist,delta=min((encode(d,rows13).bit_count(),d) for d in D)
    assert dist==3
    triple=[i for i in range(13) if dot(delta,rows13[i])]
    claim(y,triple,'refute')
    receipt=p.save("Live")
    out.update(triple=triple,witness=receipt['judgments'][-1]['evidence'],native=replay.stats["Live"])
    Path("live.json").write_text(json.dumps(out,indent=2)+'\n')

if __name__=='__main__':execute()
