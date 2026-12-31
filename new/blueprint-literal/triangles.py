"""Replay the minimal shape witnesses with actual outputs connected."""
from native.transport import Runner
from peers.literal import blocks,C,base,limit,V,hit,join,split
from pathlib import Path
import sys,json,tempfile
root=Path(__file__).resolve().parent

def independent():
    # A separate matrix recurrence. Directly count every possible middle.
    out=['leaves,miss,hit,layer,cumulative,bits']
    prev=[[[0]*64 for _ in range(64)] for _ in range(11)]
    for n in range(11):
        total=0
        for x in V:
            for z in V:
                if n==0:w=int(x==z)
                elif x==z:w=0
                elif n==1:w=hit(x,z)
                else:w=sum(prev[i][x][y]*prev[n-i][y][z] for y in V for i in range(1,n))
                assert w==(C[n][hit(x,z)] if x!=z else int(n==0))
                prev[n][x][z]=w
                total+=w
        assert total==base[n+1]-base[n]
        out.append(','.join(map(str,[n,*C[n],total,base[n+1],(base[n+1]-1).bit_length()])))
    return '\n'.join(out)+'\n'
def run(engine,dest):
    (dest/'counts.csv').write_text(independent())
    saved=iter(json.loads((root/'evidence/triangles.json').read_text())) if engine=='-' else None
    with tempfile.TemporaryDirectory() as tmp:
        runner=Runner(engine,root/'native',Path(tmp),saved)
        def call(name,rows):
            return runner.call(name,rows,'shape')
        def pair(rows):
            q=call('Join',[dict(left=a,right=b) for a,b in rows])
            for (a,b),v in zip(rows,q,strict=True):
                try:o=dict(valid=1,out=join(a,b))
                except ValueError:o=dict(valid=0,out=0)
                assert o==v
            return [v['out'] for v in q]
        leaves=call('Load',[dict(start=x,actor=a) for x,a in [(10,1),(11,1),(10,4),(11,4),(15,1),(14,1),(2,9),(11,2)]])
        a,b,d,e,f,g,h,j=[v['out'] for v in leaves]
        assert all(v['valid'] for v in leaves)
        # 111 fails in both possible immediate pairs. 114 fails on the left.
        l,r,bd,ae,ef,dg,h1,h2,a2=pair([(a,b),(b,a),(b,d),(a,e),(e,f),(d,g),(h,e),(h,j),(a,j)])
        assert (l,r,ae,dg)==(0,0,11089,11090) and ae^a2^h1^h2==1536
        p,q,s=pair([(ae,f),(a,ef),(a,bd)])
        assert (p,q)==(664945,664434) and s>0
        rows=call('Split',[dict(code=v) for v in [p,q,s,ae,dg]])
        assert [(v['left'],v['right']) for v in rows]==[(ae,f),(a,ef),(a,bd),(a,e),(d,g)]
        (dest/'triangles.json').write_text(json.dumps(runner.log,indent=1)+'\n')
        print('All named matrix cells through ten and the 111, 114, 141, rectangle and two-junction controls passed')
if __name__=='__main__':run(sys.argv[1],Path(sys.argv[2]))
