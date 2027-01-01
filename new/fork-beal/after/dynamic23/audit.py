"""Pinned inputs, fresh replays and comparisons with the published cases."""
import sys,hashlib,json,subprocess,tempfile,pathlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'closure21'))
from search import save
repo=Path(sys.argv[1]).resolve()
R='c4f1af4340be98dc23e78de0009e1bb60e258caf'
P='f7c6fc1923667eb9f6220ed490b0656221150e32'
A='0a2786361ede8f5090f4a302c68c2d897a3adba3'
J='new/joint-acquisition-frontier/'
pins={}
def get(c,path):
    k=c+':'+path
    body=subprocess.check_output(['git','-C',repo,'show',k])
    pins[k]=dict(bytes=len(body),sha256=hashlib.sha256(body).hexdigest())
    return body
for title in ['WHOLE-BOARD-RECONCILIATION','NATIVE-QUOTA-SPAN','CONTINUATION-MATROID-PRICE','STANDARD-COMPLEXITY-RESTORATION','MATROID-HISTORY-PRICE']:
    get(R,J+title+'-20270101.md')
for path in ['rows.json','model.py','proof.py','synth.py','nets.json','cad/cut11.obl','core/core.py','REPORT.md','COMPILER.md','../closure21/native.py','../closure21/search.py']:
    src=pathlib.PurePosixPath('new/fork-beal/after/controller22')/path
    if '..' in src.parts:src=pathlib.PurePosixPath('new/fork-beal/after')/path[3:]
    assert get(P,str(src))==(Path('../controller22')/path).read_bytes()
for name in ['THEOREM.md','derive.py','data/derived.json']:
    body=get(A,'new/observable-act/joint/'+name)
d=json.loads(body)
save('comparison.json',{k:d[k]for k in ['chosen','rows','types','multiplicity','histories']})
base='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'
src=get(P,base+'lean/StandardComplexity.lean')
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='95b3fa380e55d8d3c285e4da356a88e1d83c17b6'
for name in ['InFP','SharpP','ClassP']:assert name in src.decode()
get(P,base+'rust/src/dictionary.rs')
get('0915b42525b9813d12ab2dc58effe1f08fc95a93','algorithm-20261223/ALGORITHM.md')
for name in ['native-quota-span','continuation-matroid-price']:
    code=get(R,J+name+'.cjs')
    ans=json.loads(get(R,J+name+'-replay.json'))
    with tempfile.TemporaryDirectory()as t:
        s=Path(t)/(name+'.cjs')
        s.write_bytes(code)
        result=json.loads(subprocess.check_output(['node',s,Path('../controller22/rows.json').resolve()],cwd=t))
        assert result==ans
        print(name,'PASS',list(result.items())[:4])
save('pins.json',pins)
print(len(pins),'pinned objects, all checks passed')
