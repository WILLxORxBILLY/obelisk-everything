"""Pin complete named sources alongside the controller and the history check in core/."""
from pathlib import Path
import sys,hashlib,subprocess
sys.path.insert(0,str(Path(__file__).resolve().parent))
from model import save
R=sys.argv[1]
files={}
def pin(commit,root,paths):
    for path in paths.split():
        key=commit+':'+root+'/'+path
        body=subprocess.check_output(['git','-C',R,'show',key])
        files[key]=dict(bytes=len(body),sha256=hashlib.sha256(body).hexdigest())
        if root.endswith('closure21'):
            assert body==Path('../closure21',path).read_bytes()
pin('74b1107333e65a95f52d99135aa16cc265757f91','new/fork-beal/after/closure21','REPORT.md PREFIX.md prefix.json transfer/data.json search.py native.py')
pin('0915b42525b9813d12ab2dc58effe1f08fc95a93','algorithm-20261223','ALGORITHM.md')
pin('ba9faeeb117d21e30925ff891c5752c75a63d666','new/blueprint-symbolic','REPORT-26.md guard/README.md guard/run/CollisionE.obl')
pin('de92624e61c2cb8b3e6ec0360bfe3842debce009','new/integration/report-25','README.md 01-context.md 02-packing.md 03-defect.md 04-scale.md 05-ledger.md')
pin('9dff1df1ab758f7c2b6c8bfb2c9f16c28e07a55c','new/joint-acquisition-frontier','PRESENTATION-INVARIANT-DISCOVERY-20270101.md presentation-invariant-discovery.cjs')
save('pins.json',files)
print('PASS',len(files),'files',sum(r['bytes']for r in files.values()),'bytes, six direct dependency byte comparisons')
