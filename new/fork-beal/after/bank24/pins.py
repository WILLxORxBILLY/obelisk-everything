"""Bind the four evidentiary layers without treating a screen display as a recovered module."""
from pathlib import Path
import hashlib,json,sys,subprocess
P='ce21ee528958022e965d54ea2a2ae08ef388832c'
B='3715d7ccca74d20d581dd4c8623802b26e3f0c5d'
A='0915b42525b9813d12ab2dc58effe1f08fc95a93'
J='new/blueprint-incidence/'
S='new/fork-beal/'
pins={}
def get(commit,file):
    key=commit+':'+file
    b=subprocess.check_output(['git','-C',sys.argv[1],'show',key])
    pins[key]=[len(b),hashlib.sha256(b).hexdigest()]
    return b
for path in ['PROVENANCE.md','Protected.lean','Cube.lean','standard/replay.py','standard/AllPanels.lean','standard/PanelReplay.lean','after/dynamic23/REPORT.md','after/dynamic23/MOVING.md','after/dynamic23/history.py','after/dynamic23/Contacts.obl','after/dynamic23/finite/original.py','after/dynamic23/finite/root.py','after/dynamic23/finite/root.json','after/closure21/native.py','after/controller22/nets.json','after/controller22/rows.json']:
    assert get(P,S+path)==(Path('../..')/path).read_bytes()
assert len([l for l in get(P,'obl-20261223/WORDS.md').splitlines()if l.startswith(b'## ') and b'`'in l])>=32
get(P,'framework-20261223/FRAMEWORK.md')
get(P,'obl-20261223/DERIVATION.md')
get(P,'recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md')
get(P,'recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md')
get(A,'algorithm-20261223/ALGORITHM.md')
for f in ['REPORT-28.md','compiler/discover.py','compiler/emit.py','archive/README.md','pins/STANDARD-COMPLEXITY-RESTORATION-20270101.md']:
    get(B,J+f)
route=get(B,J+'compiler/route.py').decode()
assert route[route.index('def route('):route.index('def trace(')] in Path('obtain.py').read_text()
a=get(P,'1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean')
assert a==get(B,J+'archive/sources/StandardComplexity.lean')
assert get(P,'3-studies/otherness/substrate-29078/Complexity.md')==get(B,J+'pins/Complexity.md')
result=json.dumps(pins,indent=1,sort_keys=True)+'\n'
if '--write'in sys.argv:Path('pins.json').write_text(result)
assert Path('pins.json').read_text()==result
print('PASS',len(pins),'source pins, Blueprint path parser, StandardComplexity and catalog identity')
