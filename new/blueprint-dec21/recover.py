"""Read selected ZIP members with CRC + SHA-256 from three pinned parts in a fresh scratch directory. Run from this study folder."""
import zipfile,subprocess,os,sys,pathlib
root=pathlib.Path(sys.argv[1]).resolve()
root.mkdir(parents=True,exist_ok=False)
class Parts:
    def __init__(self):
        self.pos=0
        self.sz=94371840
        self.end=self.sz*16+54083732
    def seek(self,pos,whence=0):
        self.pos=[0,self.pos,self.end][whence]+pos
        if self.pos<0:raise OSError()
        return self.pos
    def seekable(self):return True
    def tell(self):return self.pos
    def read(self,n=-1):
        if n==-1:n=self.end-self.pos
        out=[]
        while n>0 and self.pos<self.end:
            idx,offset=divmod(self.pos,self.sz)
            suffix='aa'+chr(97+idx)
            p=root/suffix
            if not p.exists() or p.stat().st_size!=(self.sz if idx<16 else 54083732):
                print('Fetching',suffix,flush=True)
                with open(p,'wb') as f:subprocess.run(['git','cat-file','blob','40b85a58275272ba094c78797fd6b204e1c877b2:5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip.parts/part-'+suffix],stdout=f,check=True)
            with p.open('rb') as f:f.seek(offset);b=f.read(min(n,self.sz-offset))
            if not b:raise IOError()
            self.pos+=len(b);n-=len(b);out.append(b)
        return b''.join(out)
with zipfile.ZipFile(Parts()) as z:
    import hashlib
    for line in (pathlib.Path(__file__).parent / "archive/members.sha256").read_text().splitlines():
        digest, name = line.split("  ",1)
        path = ("13-sprint30i/" if name.startswith("T02") else "14-sprint30j/") + name
        data = z.read(path)
        if hashlib.sha256(data).hexdigest() != digest:
            raise ValueError(name)
        (root/name).write_bytes(data)
        print("verified", path)
