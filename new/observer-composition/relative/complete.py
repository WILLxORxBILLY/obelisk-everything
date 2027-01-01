"""Entire single-shot native receiver including all anonymous census arithmetic."""
from experiment import *
def execute(n,rec):
 b=Body(n)
 prev='0'
 # One sticky mismatch. The sequence and its expected anonymous replies are compiled into the verifier.
 for i,expected in enumerate(rec['returns']):
    if i:b.apply(rec['test'][i-1])
    for j,z in enumerate(b.count2()):
        diff=b.op('1',z) if expected>>j&1 else z
        prev=b.op(prev,b.op(diff,b.op(prev,diff,'change')))
 assert b.vals[prev]==0
 b.apply('ABABCDCD'[::-1]);assert b.s==tuple(b.b)
 b.apply(program['u'])
 h,s=b.anon(census(n))
 b.apply(program['u'][::-1]);assert b.s==tuple(b.b)
 # Publish OK only on a match AND a returned +1. Keep mismatch separately.
 good=b.op(b.op('1',prev),b.op(h,s),'change')
 code=b.finish((0,1),(prev,good))
 if '--export'in sys.argv:Path(sys.argv[sys.argv.index('--export')+1],n+'Complete.obl').write_text(code)
 print(n,'full receiver',len(code),'bytes',b.count,sha(code),flush=True)
 with tempfile.TemporaryDirectory()as td:b.run(Path(td)/'full.obl',code)
 return dict(source=sha(code),count=b.count,size=len(code))
if __name__=='__main__':
    z={n:execute(n,rec) for n,rec in json.loads(Path('tour.json').read_text()).items()}
    keep(Path('complete.json'),json.dumps(z,indent=1,sort_keys=True)+'\n')
