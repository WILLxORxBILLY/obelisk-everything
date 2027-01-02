"""Verify compact mirror parts privately. Emit only aggregate coverage and digests."""
import concurrent.futures, hashlib, json, re, subprocess as sp, sys, tempfile, zipfile
from pathlib import Path
from intake import git,dump,PINS
from replay import require

pin='91e24685aeacb769b0e67ee9c507427c9de987f6'
base='new/drive-obelisk-20261222-to-20270102'
def verify(index):
    name=f'{base}/Obelisk-20270102-1400-GIT-COMPACT-{index:02}-of-12.zip.parts'
    items=git('ls-tree','-r',pin,'--',name).splitlines()
    if not items:
        return None
    parts={r.split(b'\t')[1].split(b'/')[-1]:r.split()[2].decode() for r in items}
    sha=git('cat-file','blob',parts.pop(b'SHA256')).split()[0].decode()
    require(re.fullmatch('[0-9a-f]{64}',sha) and all(x.startswith(b'part-') for x in parts),'pieces')
    private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'
    private.mkdir(mode=0o700,exist_ok=True)
    with tempfile.TemporaryFile(dir=private) as f:
        for key,oid in sorted(parts.items()):
            sp.run(['git','cat-file','blob',oid],stdout=f,check=True)
        size=f.tell()
        f.seek(0)
        require(hashlib.file_digest(f,'sha256').hexdigest()==sha,'wrong volume')
        files=0
        with zipfile.ZipFile(f) as z, (private/(sha+'.jsonl')).open('w') as log:
            require(sum(m.file_size for m in z.infolist())<8_000_000_000,'size limit')
            for m in z.infolist():
                if m.is_dir():
                    continue
                with z.open(m) as item:
                    h=hashlib.file_digest(item,'sha256').hexdigest()
                log.write(json.dumps([m.filename,h])+'\n')
                files+=1
    print(index,size,files,flush=True)
    return dict(sha256=sha,bytes=size,read_crc=files,parts=len(parts))

if __name__=='__main__':
    with concurrent.futures.ThreadPoolExecutor(5) as pool:
        records=dict(zip(range(1,13),pool.map(verify,range(1,13))))
    out=Path(sys.argv[1]) if len(sys.argv)>1 else PINS
    dump(out/'compact.json',dict(pin=pin,volumes=records,
        scope='Git mirror only. Null means absent at this commit. ZIP member checks do not certify a complete transcript.'))
