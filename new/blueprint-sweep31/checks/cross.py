"""Compare both independent receivers with pinning, clearance and all stop substitutions."""
from pathlib import Path
import sys,subprocess as sp,os,random,json
root=Path(__file__).resolve().parents[1]
sys.path[:0]=[str(root/'compiler'),str(root/'four')]
from strict import compile4
from sweep import compile_circuit,walk,product
from pitch import Compact
exe=sys.argv[1]
def call(raw):
    return sp.check_output([exe],input=raw,text=True).strip()
def test(t,n,want):
    ans=call(t.encode())
    cells,m,peak,live,k=map(int,ans.split())
    assert k==want and live==int(k>0) and cells==t.cells and m==len(t.ops)
    return peak
rng=random.Random(31001)
trials=draws=0;maximum=0
for row in range(20):
    n=rng.randint(1,3);gates=[]
    for j in range(rng.randint(1,4)):
        gates.append([rng.randrange(n+j) for _ in range(rng.randint(1,2))])
    def evaluate(bits):
        v=list(bits)
        for g in gates:v.append(1-v[g[0]] if len(g)==1 else v[g[0]]&v[g[1]])
        return v[-1]
    k=sum(evaluate(v) for v in product([0,1],repeat=n))
    for b in [0,1]:
        compact=compile_circuit(n,gates,b,True,Compact);compact.clean()
        for t in (compile4(n,gates,b),compile_circuit(n,gates,b),compact):
            maximum=max(maximum,test(t,n,k if b else 2**n-k))
            trials+=1;draws+=sum(w>0 for a,w,m,z in t.ops)
print('Circuit comparisons',trials,'draws',draws,'peak',maximum)
d=Path(os.getenv('DEST',root))
t=compile4(2,[[0,1]],None)
source=t.encode()
assert source==(d/'generated/and.tape').read_text()
for path in json.loads((d/'evidence/paths.json').read_text()):source+='===\n'+''.join(map(str,path))+'\n'
print(call(source))
print('PASS')

