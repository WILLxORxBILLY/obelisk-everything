"""Anchor exact recovered sightings without exporting conversation text."""
import hashlib,json,sys,argparse,subprocess as sp,os,tempfile,zipfile
from pathlib import Path
s=Path(__file__).resolve().parent
root=s.parents[2]
old=root/'new/blueprint-dec21'
pin='40b85a58275272ba094c78797fd6b204e1c877b2'
study='dc90e2aefe2a94e9c931097f614b935ec4c744e2'
def sha(b):return hashlib.sha256(b).hexdigest()
def obj(b):return hashlib.sha1(b'blob %d\0'%len(b)+b).hexdigest()
def git(*args):return sp.check_output(['git',*args],cwd=root)
def scan(name):
    for line in (old/'archive'/(name+'.sha256')).read_text().splitlines():
        h,k=line.split('  ',1)
        yield k,h
def marker(b,spans):
    rows=b.splitlines(keepends=True)
    out=[]
    for l,h,term in spans:
        f=b''.join(rows[l-1:h])
        assert len(rows)>=h and term.encode() in f,(l,h)
        out.append([l,h,sha(f)])
    return out
def evidence(compare_git):
    spans=[
        [(5367,5386,'452,954'),(5408,5436,'seven-witness')],
        [(13659,13690,'15,522'),(10890,10924,'18,568'),(13457,13483,'context'),(13921,13950,'Force')],
        [(15,17,'97-page'),(77,77,'10:42')],
        [(33,50,'452,954')],[(7,10,'PDF')]]
    out=[]
    for label in ['sources','engine','programs']:
        for j,(k,h) in enumerate(scan(label)):
            f=root/k
            b=f.read_bytes() if f.is_file() else git('show',pin+':'+k)
            assert sha(b)==h
            if compare_git:assert git('rev-parse',pin+':'+k).decode().strip()==obj(b)
            out.append([k,len(b),obj(b),h,marker(b,spans[j]) if label=='sources' else []])
    return out
def members(base):
    # Re-read only the exact multipart views addressed by the original recovery tool.
    class Parts:
        pos=0
        size=94371840
        end=size*16+54083732
        def tell(self):return self.pos
        def seekable(self):return True
        def seek(self,n,whence=0):
            self.pos=[0,self.pos,self.end][whence]+n
            if self.pos<0:raise OSError()
            return self.pos
        def read(self,n=-1):
            if n<0:n=self.end-self.pos
            buf=[]
            while self.pos<self.end and n>0:
                j,k=divmod(self.pos,self.size)
                with (base/('aa'+chr(97+j))).open('rb') as f:
                    f.seek(k)
                    part=f.read(min(n,self.size-k))
                    if not part:raise IOError('missing range')
                buf.append(part);self.pos+=len(part);n-=len(part)
            return b''.join(buf)
    report={}
    with zipfile.ZipFile(Parts()) as z:
        report['members']=len(z.namelist())
        report['names_sha256']=sha(('\n'.join(z.namelist())+'\n').encode())
        report['observed']=[]
        for k,h in scan('members'):
            path=('13-sprint30i/' if k.startswith('T02') else '14-sprint30j/')+k
            b=z.read(path)
            assert b==(base/k).read_bytes() and sha(b)==h
            spans=([(4,15,'det'),(32,58,'1,597'),(176,177,'452,954')] if k.startswith('T02') else
                   [(67,69,'1,597'),(209,211,'1,597')] if 'S07' in k else [])
            report['observed'].append([path,h,z.getinfo(path).CRC,len(b),marker(b,spans)])
    report['parts']=[]
    for suf in ['aaa','aae','aaq']:
        p=base/suf
        k='5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip.parts/part-'+suf
        b=p.read_bytes()
        assert git('rev-parse',pin+':'+k).decode().strip()==obj(b)
        report['parts'].append([k,len(b),obj(b),sha(b)])
    return report
def reconstructed(compare_git):
    out={}
    for f in sorted(old.rglob('*')):
        if not f.is_file() or '__pycache__' in f.parts or 'target' in f.parts:continue
        k=f.relative_to(old).as_posix()
        b=f.read_bytes()
        if compare_git:assert obj(b)==git('rev-parse',study+':new/blueprint-dec21/'+k).decode().strip()
        out[k]=[sha(b),obj(b),len(b)]
    return out
def main():
    if not __debug__:raise ValueError('Use assertions')
    ap=argparse.ArgumentParser()
    for k in ['git','recover','rust','native','certs','record']:ap.add_argument('--'+k,action='store_true')
    ap.add_argument('--scratch-members',type=Path)
    a=ap.parse_args()
    def compare(k,data):
        f=s/k;b=json.dumps(data,ensure_ascii=False,separators=(',',':'),indent=1)+'\n'
        if a.record:f.write_text(b)
        assert f.read_text()==b,k
    if a.record:assert a.git
    records=evidence(a.git)
    compare('sources.json',records)
    print('Verified',len(records),'source, evaluator and native program objects including architecture sightings')
    if a.git:
        compare('reconstruction.json',reconstructed(True))
        print('All reconstruction blobs matched',study)
    else:
        known=json.loads((s/'reconstruction.json').read_text())
        n=0
        for k,(h,g,t) in known.items():
            f=old/k
            if f.is_file():
                b=f.read_bytes();assert (sha(b),obj(b),len(b))==(h,g,t);n+=1
        assert n>0
        print('Reconstruction inputs present and verified',n,'of',len(known))
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)
        if a.recover or a.scratch_members:
            w=a.scratch_members or tmp/'members'
            if not a.scratch_members:sp.run([sys.executable,'-B',old/'recover.py',w],cwd=root,check=True)
            compare('members.json',members(w))
            print('ZIP range CRC, member and part digests matched')
        os.environ['CARGO_TARGET_DIR']=str(tmp/'cargo')
        if a.rust:
            for test in ['four','offset']:
                v=sp.check_output(['cargo','test','--locked','--release','--test',test,'--','--test-threads=1','--nocapture'],cwd=old,text=True)
                expected=(old/'evidence'/(test+'.txt')).read_text().strip()
                expected=expected.split('test result:')[0].strip()
                assert expected in v and 'test result: ok.' in v,test
                print('Rust',test,'passed and matched archived diagnostics')
        if a.native or a.certs:
            w=tmp/'native'
            b=sp.check_output([sys.executable,'-B',old/'replay.py',w],cwd=old)
            assert b==(old/'evidence/archive.tsv').read_bytes()
            print('Native predecessor receipts',sha(b))
            if a.certs:
                q=sp.check_output([sys.executable,'-B',old/'verify_native.py',w],cwd=old)
                assert q==(old/'evidence/native.txt').read_bytes()
                print('Adapted certificate replay',sha(q))
if __name__=='__main__':main()
