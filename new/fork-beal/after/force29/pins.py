"""Verify original git blobs separately from the study's derived evidence."""
from pathlib import Path
import hashlib,subprocess,sys,json
j='new/joint-acquisition-frontier/'
lang='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'
pins={
 '4bad7023373d42aa6f21c87c948327701088651f':['new/fork-beal/after/shared28/'+f for f in ('REPORT.md','historical/README.md','PROTECTED.md','PREFIX.md','SHA256SUMS')],
 'e5cac119df8b72cd8a64168e90d304a7f189ae82':['algorithm-20261223/ALGORITHM.md'],
 'eca20e7e9b9366e4bc9c80eb622398b2f49b0d67':['framework-20261223/'+f for f in ('SHARED.md','FRAMEWORK.md')],
 '7a79be2c8b32ef6fd0ac1a7c949c4f40fc92f73e':[lang+'DICTIONARY.md',lang+'rust/src/dictionary.rs','obl-20261223/START.md'],
 '98bd9bd46adf4e5608c48f8d1e922051b99fc039':[j+f+'.md' for f in ('WHOLE-PROGRAM-ASSESSMENT-20270102-0256','WHOLE-BOARD-CONVERGENCE-20270102','PRIMITIVE-TO-SUBSTRATE-COMPOSITION-20270102')],
 '1f86809486d83a35fc0c2828353fcb285ba6edd9':[j+'core-concordance-v1/'+f for f in ('CORE-CONCORDANCE-CONTINUATION-20270102.md','PROOF.md','MOVING-ATLAS-THEOREM.md','STATE-GEOMETRY-THEOREM.md','QUATERNIONIC-CONTINUUM.md','receipt.json','state_geometry.py','local_geometry.py','StateGeometry.obl.gz.b64','LocalGeometry.obl.gz.b64')],
 '7d75c6f61cfb57a47a90dbd2bfa04551af0d3324':['new/blueprint-demand33/'+f for f in ('HANDOFF.md','SENDER.md','generated/derived.bin','generated/Recover.json','generated/sender.json')],
 '28e28847e0cd3bb83fa5fe42025fb0b1fe4c8101':['new/blueprint-feedback34/fixed/README.md'],
 'e374dd7a2c784d14218483695ad6aba8feeebd7a':['new/discovery-uniform/'+f+'.md' for f in ('PROJECTION','PACKING','HANDOFF')],
 '0572035d4cf71d4c830a8406290907968fa3d8b8':['new/discovery-recursion/JOINT.md','new/discovery-recursion/joint/guard.json']
}
source={}
for k,fs in pins.items():
    for f in fs:
        key=k+':'+f
        v=subprocess.check_output(['git','-C',sys.argv[1],'show',key])
        source[key]=[len(v),hashlib.sha256(v).hexdigest()]
        if 'shared28/'in f:assert v==Path('../shared28',f.split('shared28/')[1]).read_bytes()
s=json.dumps(source,indent=1,sort_keys=True)+'\n'
if '--write'in sys.argv:Path('pins.json').write_text(s)
assert Path('pins.json').read_text()==s
print('PASS',len(source),'pinned inputs at',len(pins),'commits, plus historical sources separately')
if len(sys.argv)>2 and sys.argv[2]!='--write':
    for f,oid in zip(['OPEN','THEORY'],['24b2ac741f24192d4fb307cb8d215b4de05c8fcd','73b100d466f8563664b840cc43da2e970ba05cdf']):
        t=Path(sys.argv[2])/f
        if not t.is_file():t=t.with_suffix('.md')
        assert subprocess.check_output(['git','hash-object',t]).decode().strip()==oid
    print('PASS v6 OPEN.md and THEORY.md at 5ef91bb9c3c6b99046c3fd0d788605ac82b76e89')
