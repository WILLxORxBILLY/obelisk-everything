"""Included input ledger. Verification does not require network access."""
from pathlib import Path
import hashlib,subprocess,sys,zipfile
def git(c):return subprocess.check_output(['git','rev-parse',c]).decode().strip()
def pin(name):
    p=Path(name);f=p.name
    if name.startswith('controller/'):return '906b027e','deterministic-acquisition/'+name[11:]
    if f.startswith('seed-'):return 'c72524da','joint-acquisition-frontier/'+f
    if f.startswith('selected-'):return '4a19003d','joint-acquisition-frontier/'+f
    if '-replay.' in f:return '32e210f9','joint-acquisition-frontier/'+f
    if 'latest' in p.parts:
        if f.startswith(('Live','Frozen')):return '072acc81','hidden-return/20/native/'+f
        if f.startswith(('Bound','Fault')):return 'fa164088','blueprint-closure/native/'+f
        return '2bc94076','relational-origin/enable/'+f
    if 'origin' in p.parts:return '2b239121','relational-origin/next/'+f
    if 'lease' in p.parts:
        if f.startswith('Transport'):return '270b4326','observer-composition/common/access/'+f
        return '5bcfdd53','blueprint-lease/native/'+f
    if 'orbit' in p.parts:
        if f=='Step.obl':return '501948c3','entropy-geometric-frontier-20261228/process/native/'+f
        return '5bcfdd53','blueprint-lease/entropy/'+('input/' if f=='words.json' else '')+f
    if f=='pairfold.py':return '560c721d','paper-frontier/07-walk/'+f
    if f.startswith('Paid'):return '560c721d','paper-frontier/11/'+p.parent.name+'/'+f
    return '560c721d','paper-frontier/12/'+('eight/' if f=='Twin.obl' else '')+f
def files():
    for p in sorted(Path('upstream').rglob('*'),key=lambda p:str(p).replace('mixed-original.zip','mixed-contact-concurrency-replay.js')):
        if not p.is_file() or '__pycache__' in p.parts:continue
        if p.suffix=='.zip':
            with zipfile.ZipFile(p) as z:
                for a in z.namelist():
                    if not a.endswith('/'):yield ('controller/' if p.name=='controller.zip' else 'upstream/')+a,z.read(a)
        else:yield str(p),p.read_bytes()
def rows():
    for name,b in files():
        c,path=pin(name);path='new/'+path
        h=hashlib.sha256(b).hexdigest()
        blob=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\x00'+b).hexdigest()
        yield name,h,blob,c,path
if __name__=='__main__':
    pins=Path('evidence/inputs.tsv')
    if '--emit' in sys.argv:
        data=[]
        for name,h,blob,c,path in rows():
            rev=git(c)
            want=git(rev+':'+path)
            assert want==blob,(name,path,want,blob)
            data.append('\t'.join([name,h,blob,rev,path]))
        pins.write_text('\n'.join(data)+'\n')
    lines=pins.read_text().splitlines()
    for line,(name,h,blob,c,path) in zip(lines,rows(),strict=True):
        a,b,u,r,p=line.split('\t')
        assert (name,h,blob,path)==(a,b,u,p) and r.startswith(c) and len(r)==40
    print('byte and Git blob checks',len(lines))
