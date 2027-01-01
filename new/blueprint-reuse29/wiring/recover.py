"""Verify source bytes at the historical Git pin. Does not write conversation text."""
from pathlib import Path
import argparse,subprocess as sp,io,zipfile,hashlib,json

pin='40b85a58275272ba094c78797fd6b204e1c877b2'
stem='5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip.parts/part-'
parts={'aaa':(94371840,'a47f2fbfe11a6b6c2d37177ab996eb56269bb26c100c3c11f1043d5b39498d3b'),
       'aao':(73933875,'024733a26bb431574f4b8979a798e298da371b00cfb24aefbc1ca6c3588faae9')}
sz=parts['aaa'][0]
root=Path(__file__).resolve().parent
def sha(b):return hashlib.sha256(b).hexdigest()
def git(*args):return sp.check_output(['git',*args],cwd=root)
def obj(b):return hashlib.sha1(b'blob %d\0'%len(b)+b).hexdigest()

class Members(io.RawIOBase):
    def __init__(self,cache):
        self.pos=0
        self.end=sz*14+parts['aao'][0]
        self.data={};self.meta={}
        for label,(size,digest) in parts.items():
            address=pin+':'+stem+label
            blob=(cache/label).read_bytes() if cache is not None else git('cat-file','blob',address)
            assert len(blob)==size and sha(blob)==digest
            assert obj(blob)==git('rev-parse',address).decode().strip()
            self.data[label]=blob;self.meta[label]=[size,digest,obj(blob)]
    def tell(self):return self.pos
    def seekable(self):return True
    def seek(self,n,whence=0):
        self.pos=[0,self.pos,self.end][whence]+n
        if self.pos<0:raise OSError()
        return self.pos
    def read(self,n=-1):
        if n<0:n=self.end-self.pos
        acc=[]
        while n>0 and self.pos<self.end:
            k,b=divmod(self.pos,sz)
            v=self.data['aa'+chr(k+97)][b:b+n]
            if not v:raise OSError()
            self.pos+=len(v);n-=len(v);acc.append(v)
        return b''.join(acc)
def receipt(cache):
    bank=Members(cache)
    proof=dict(commit=pin,prefix=stem,parts=bank.meta,members={})
    def mark(name,b,digest,ranges):
        assert sha(b)==digest
        checks=[]
        for i,j,token in ranges:
            r=b''.join(b.splitlines(keepends=True)[i-1:j])
            assert token.encode() in r
            checks.append([i,j,token,sha(r)])
        proof['members'][name]=dict(bytes=len(b),sha256=digest,spans=checks)
    first='01-previous/Fork-Blueprint-arc.md'
    second='01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip'
    with zipfile.ZipFile(bank) as z:
        mark(first,z.read(first),'3f19d65d113bc29056600365395d677f75c36026587b6045aaa36399a972e11c',
             [(211,216,'19,206'),(211,216,'27'),(211,216,'3,888')])
        inner=z.read(second)
        mark(second,inner,'cc7ac43e8be9c9dc464718983af8193e57b4e380004c3c73d2675e944ab8c7ce',[])
    with zipfile.ZipFile(io.BytesIO(inner)) as z:
        mark(second+'!sources/S07.md',z.read('sources/S07.md'),
             '7a1dbb84693e66e354c416996de558c2a038326d0f34542be089d0cac280bbe5',
             [(639,829,'577'),(2160,2250,'mobile bit'),(2251,2292,'independently'),
              (2293,2332,'319'),(2333,2370,'577'),(2371,2405,'adjacent'),
              (2406,2440,'pooled'),(2441,2483,'double cover')])
    return proof
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--cache',type=Path)
    p.add_argument('--record',action='store_true')
    a=p.parse_args()
    if not __debug__:raise RuntimeError('Enable assertions')
    payload=json.dumps(receipt(a.cache),sort_keys=True,indent=2)+'\n'
    f=root/'source.json'
    if a.record:f.write_text(payload)
    assert f.read_text()==payload
    print('Historical MASTER: two chunks verified, two ZIP levels, eleven source markers')
