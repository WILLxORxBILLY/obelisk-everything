"""Provenance, exact gate and resource receipts. No admission distribution."""
import json,sys,subprocess,re
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'12'))
from bill import bank,late
from source import pin
def show(t):return subprocess.check_output(['git','show',t])
j='20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/'
note=show(j+'NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md').decode()
assert 'Continue from 560c721dd4dfafa05f01aecf28b5fd124dedafd0' in note.split('### Ground in Obelisk research')[1].split('### Papers')[0]
assert show(pin)==show('501948c398fe9a21cdd55bf1f5a75d75e3af059a:'+pin.split(':')[1])
pins=set(re.findall('[a-f0-9]{40}',note))
known={r.split()[0]for f in ('heads.txt','proofs.txt')for r in open(f)}
for h in pins:
    assert h in known and subprocess.check_output(['git','cat-file','-t',h]).strip()==b"commit",h
results={}
for n in [6,8]:
    text=Path(f'{n}/Bridge{n}.obl').read_text()
    results[n]=dict(stage=bank(n,'W'),extraBank=late(n),
                trial={i:text.count(i+'(')for i in ('turn','produce','compare','other','change')},
                certificate=Path(f'{n}/Bridge{n}.cert.lean').read_text().count('theorem '))
for f in ['coherent-contact-cover','mixed-contact-concurrency']:
    s='32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c:new/joint-acquisition-frontier/'+f+'-replay.'
    peer=json.loads(show(s+'json'))
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        js=Path(d,'peer.cjs');js.write_bytes(show(s+'js'))
        test=subprocess.check_output(['node',str(js)])
    assert json.loads(test)==peer
    results[f]={k:v for k,v in peer.items() if type(v)==int}
print(json.dumps(dict(pins=len(pins),results=results),indent=1))
