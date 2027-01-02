"""Immutable source ledger for the current delta. Older source pins replay separately."""
from pathlib import Path
import hashlib,json,subprocess,sys
pins={
 '98474f95c671f7ba8bc43123c2b982c4122d6f6f':['new/joint-acquisition-frontier/'+f+'.md' for f in ['NEXT-IDLE-WAVE-20270102-0048','WHOLE-BOARD-SYNTHESIS-20270102-0018']],
 '50d438997cea195fe69162715aee8b94fe0c14a6':['new/fork-beal/after/fives26/'+f for f in ['REPORT.md','SHA256SUMS']],
 '0aba421ca3405ee0acfa2166b32ffde287c597e0':['algorithm-20261223/ALGORITHM.md'],
 'bc7803c13f13f28cb217796a8de477b12caca898':['framework-20261223/FRAMEWORK.md','framework-20261223/SHARED.md'],
 '0c8d741f4a081865dafed947998a5c94731b63f0':['1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'+f for f in ['DICTIONARY.md','rust/src/dictionary.rs']],
 '58ec3fec77839147751b63d8c65bc6160453a78d':['new/discovery-free/'+f for f in ['QUOTIENT.md','RANK.md','MINIMUM.md','REBUILD.md','standalone/raw.bin']],
 '99d7d10da43d85bce916e4352fe5c2474e7b4811':['new/blueprint-sweep31/'+f+'.md'for f in ['REPORT-31','SOURCES']],
 '367fbf3f559f5b2be7499b1a350b9a5d684a0115':['beal-pickup-20261223/'+f for f in ['B16-STATE.md','NEW-RESULTS.md','t03-recovery-20270101/T03-PASSAGES.md','lean/B16FiveFinal.lean','lean/B16SevenHunt.lean','lean/Collision7.lean']]
}
out={}
for k,paths in pins.items():
    for f in paths:
        key=k+':'+f
        b=subprocess.check_output(['git','-C',sys.argv[1],'show',key])
        out[key]=[len(b),hashlib.sha256(b).hexdigest()]
        if f.endswith('raw.bin'):assert b==Path('peer/raw.bin').read_bytes()
        if f.startswith('new/fork-beal'):assert b==Path('../fives26',Path(f).name).read_bytes()
s=json.dumps(out,indent=1,sort_keys=True)+'\n'
if '--write'in sys.argv:Path('pins.json').write_text(s)
assert Path('pins.json').read_text()==s
print('PASS',len(out),'pinned inputs at',len(pins),'commits, including byte-exact peer relation and Report 26 manifest')
