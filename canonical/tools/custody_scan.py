"""Read authorized private archives offline. Never extract paths or import code."""
from collections import Counter
import gzip, hashlib, io, json, pathlib, sys, zipfile
from intake import PINS

MAX_ITEM=128*1024**2
MAX_READ=12*1024**3

def scan(root,ledger):
    receipts=Counter()
    archives=set()
    members=set()
    with gzip.open(PINS/'lineage.tsv.gz','rt') as rows:
        git={l.split('\t')[4] for l in rows}
    if (PINS/'current/lineage.tsv.gz').exists():
        with gzip.open(PINS/'current/lineage.tsv.gz','rt') as rows:
            git.update(l.split('\t')[4] for l in rows)
    with ledger.open('x') as f:
        def inspect(b,outer,depth):
            key=hashlib.sha256(b).hexdigest()
            oid=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
            if outer:members.add(oid)
            print(outer or '-',key,oid,len(b),depth,file=f)
            if depth>6:
                receipts['depth_limit']+=1
                return
            if b[:2]==b'\x1f\x8b':
                try:
                    with gzip.GzipFile(fileobj=io.BytesIO(b)) as gf:
                        raw=gf.read(MAX_ITEM+1)
                    if len(raw)>MAX_ITEM:
                        receipts['size_limit']+=1
                        return
                    receipts['gzip']+=1
                    receipts['read_bytes']+=len(raw)
                    if receipts['read_bytes']<MAX_READ:inspect(raw,key,depth+1)
                    else:receipts['total_limit']+=1
                except (OSError,EOFError):
                    receipts['gzip_error']+=1
                return
            if not zipfile.is_zipfile(io.BytesIO(b)):
                if depth==0:receipts['other_direct']+=1
                return
            receipts['nested_zip' if depth else 'zip']+=1
            if key in archives:
                receipts['repeated_zip']+=1
                return
            archives.add(key)
            try:
                with zipfile.ZipFile(io.BytesIO(b)) as z:
                    for item in z.infolist():
                        if item.is_dir():continue
                        if item.file_size>MAX_ITEM:
                            receipts['size_limit']+=1
                            continue
                        if receipts['read_bytes']+item.file_size>MAX_READ:
                            receipts['total_limit']+=1
                            continue
                        try:
                            payload=z.read(item)
                            if len(payload)!=item.file_size: raise ValueError()
                            receipts['read_bytes']+=len(payload)
                            receipts['crc_pass']+=1
                            inspect(payload,key,depth+1)
                        except (RuntimeError,zipfile.BadZipFile,ValueError,OSError,EOFError):
                            receipts['member_error']+=1
            except (zipfile.BadZipFile,OSError,ValueError):
                receipts['zip_error']+=1
        for entry in sorted(root.iterdir()):
            if entry.is_symlink() or not entry.is_file(): continue
            if entry.stat().st_size>MAX_ITEM:
                receipts['direct_limit']+=1
                continue
            inspect(entry.read_bytes(),None,0)
    return dict(counts=receipts,unique_archives=len(archives),unique_payloads=len(members),
                git_matches=len(members & git),outside_git=len(members-git))

if __name__=='__main__':
    folder,ledger=map(lambda x:pathlib.Path(x).resolve(),sys.argv[1:])
    if any(p.is_relative_to(PINS.parents[1]) and not p.is_relative_to(PINS.parents[1]/'.git') for p in (folder,ledger)):
        raise SystemExit('Keep private data out of the worktree')
    print(json.dumps(scan(folder,ledger),sort_keys=True))
