"""Assemble deterministic distribution from a clean study tree and the pinned archive."""
import hashlib,sys,subprocess as sp,zipfile
from pathlib import Path
here=Path(__file__).resolve().parent
root=here.parents[1]
def digest(v):return hashlib.sha256(v).hexdigest()
def collect():
    v={}
    def add(path,data):
        p=path.relative_to(root).as_posix()
        if p in v:assert v[p]==data
        v[p]=data
    for f in here.rglob('*'):
        if not f.is_file() or f.relative_to(here).parts[0] in ('delivery','__pycache__'):continue
        assert not f.is_symlink() and '__pycache__' not in f.parts and f.suffix!='.pyc'
        add(f,f.read_bytes())
    for study in ("blueprint-derive/core","blueprint-symbolic/core","blueprint-reuse29/pins","blueprint-transfer/pins/spec","blueprint-contact35","blueprint-obligation36","blueprint-installed37"):
        t=here.parent/study
        for f in t.rglob('*'):
            if not f.is_file() or f.relative_to(t).parts[0]=='delivery':continue
            assert not f.is_symlink() and '__pycache__' not in f.parts and f.suffix!='.pyc'
            add(f,f.read_bytes())
    pre=here.parent/'blueprint-dec21'
    for f in [here.parent/"blueprint-feedback34/sources/98bd9bd46-receipt.json",here.parent/"blueprint-derive/compiler/tools25.py",here.parent/"blueprint-derive/contract.json",here.parent/"blueprint-reuse29/lineage/archive.tsv"]:
        add(f,f.read_bytes())
    for f in [pre/'replay.py',pre/'evidence/archive.tsv']:
        add(f,f.read_bytes())
    modules=pre.parent/'shared-boundary/modules.txt'
    add(modules,modules.read_bytes())
    for line in modules.read_text().splitlines():
        _,p,h=line.split()
        data=(root/p).read_bytes() if (root/p).is_file() else sp.check_output(['git','show','40b85a58275272ba094c78797fd6b204e1c877b2:'+p],cwd=root)
        assert digest(data)==h
        add(root/p,data)
    for mode in ['engine','programs','sources']:
        f=pre/('archive/'+mode+'.sha256')
        add(f,f.read_bytes())
        for line in f.read_text().splitlines():
            h,p=line.split('  ',1)
            data=(root/p).read_bytes() if (root/p).is_file() else sp.check_output(['git','show','40b85a58275272ba094c78797fd6b204e1c877b2:'+p],cwd=root)
            assert digest(data)==h
            add(root/p,data)
    v['README.md']=b'# Obelisk Blueprint 38\n\nStart with new/blueprint-issuer38/README.md and REPLAY.md. Run sha256sum -c SHA256SUMS from this directory.\n'
    v['SHA256SUMS']=''.join(digest(v[k])+'  '+k+'\n' for k in sorted(v)).encode()
    return v
def emit(where):
    v=collect()
    with zipfile.ZipFile(where,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as z:
        for k in sorted(v):
            x=zipfile.ZipInfo('Obelisk-Issuer-38/'+k,(2027,1,1,3,0,0))
            x.external_attr=0o100644<<16
            z.writestr(x,v[k],compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
    with zipfile.ZipFile(where) as z:
        assert z.testzip() is None
        assert len(v)==len(z.namelist())
        for p,d in v.items():assert z.read('Obelisk-Issuer-38/'+p)==d
    print(len(v),'archive entries,',where.stat().st_size,'bytes',digest(where.read_bytes()))
if __name__=='__main__':emit(Path(sys.argv[1]))

