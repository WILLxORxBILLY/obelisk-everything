"""Verify original git blobs separately from the study's derived evidence."""
from pathlib import Path
import hashlib,subprocess,sys,json
j='new/joint-acquisition-frontier/'
lang='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'
pins={
 '1aa2273bc7935746ea3e607b9fda0ea186966dda':[j+'FULL-RESEARCH-ROUTING-20270102-0204.md'],
 '50eaba19154defe7ba0881858de4385bd964c2b1':[j+'OLDER-FOUNDATIONS-RECOVERY-20270102.md'],
 '0104408411bc282e5035de4904e2f3e1b2397687':[j+'FORGOTTEN-FRONTIERS-20270102.md'],
 '698b9e129806a8346010fb2fbdc15400f938306c':[j+'MASTER-HISTORICAL-COMPOSITION-20270101.md'],
 '24b23023f5055b763a38edb96ee47d721947e4c5':[j+'NATIVE-ARITHMETIC-PARITY-20270102.md'],
 'ece1dbb3aaec11439e91696c0e21baf27f631663':['new/fork-beal/after/dual27/'+f for f in ['REPORT.md','FULL.md','TAIL.md','SHA256SUMS']],
 'ec844222818629c583828e3a07016a747967b6ad':['algorithm-20261223/ALGORITHM.md'],
 '18ddf2c76f532045c7fd5442250933d0a7b2f7dc':['framework-20261223/'+f for f in ['FRAMEWORK.md','SHARED.md','closure/PRIMITIVE-CLOSURE-AUDIT.md']],
 'e751ea6e1fa0fe190938cf5be493b4d7f6b024a8':[lang+'DICTIONARY.md',lang+'rust/src/dictionary.rs'],
 '243185caaf5a09a96cb0eba3c5782907bdcf5c40':['20261222-repo-obelisk-research-20261220/programs/F08.md'],
 '91ec46e864a437b9aa4f0e34488dee221bdc8b91':['new/discovery-nonlinear/'+f+'.md'for f in ['EXACT','RESULTS','BOUNDARY','WIDTH']],
 '70c02c9b01758eabfea55867b6a43cb0cfe19f79':['new/blueprint-reciprocal32/'+f+'.md'for f in ['REPORT-32','PRICE']],
 '0f633de0a31381cd5cd2cb517af2cd57bb1c0d24':['beal-pickup-20261223/NEW-RESULTS.md'],
 'd3b774febf4907adc2361aaa034fd0e321f1c7b1':['new/discovery-uniform/'+f for f in ['BANK.md','DEPTH.md','ONE.md','encoder/one.json','banks/live.json']],
 'f5e47ae070883fa8a6790946da06431f39e90069':['new/blueprint-demand33/context/README.md']
}
source={}
for k,fs in pins.items():
    for f in fs:
        key=k+':'+f
        v=subprocess.check_output(['git','-C',sys.argv[1],'show',key])
        source[key]=[len(v),hashlib.sha256(v).hexdigest()]
        if 'dual27/'in f:assert v==Path('../dual27',Path(f).name).read_bytes()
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
