"""Read recovery parts from Git, check custody, inspect bounded nested ZIPs without extraction."""
import hashlib, io, json, os, subprocess as sp, sys, tempfile, zipfile
from pathlib import Path
from collections import Counter,defaultdict
from intake import git, dump
base = '243185caaf5a09a96cb0eba3c5782907bdcf5c40'
private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'
private.mkdir(mode=0o700,exist_ok=True)
parts=defaultdict(dict)
for entry in git('ls-tree','-rz',base).split(b'\0'):
    if b'\t20261222-codex-' in entry and b'.zip.parts/' in entry:
        meta,path=entry.split(b'\t')
        folder,name=path.decode().rsplit('/',1)
        parts[folder][name]=meta.split()[2].decode()
out=Path(sys.argv[1])
summary={}
def inspect(file,depth,chain):
    with zipfile.ZipFile(file) as z:
        for info in z.infolist():
            if info.is_dir():
                continue
            counts['files']+=1
            if info.file_size>64_000_000 or budget[0]<info.file_size or info.flag_bits&1:
                counts['unread']+=1
                continue
            budget[0]-=info.file_size
            data=z.read(info)
            sha=hashlib.sha256(data).hexdigest()
            counts['read_crc']+=1
            locator=chain+[info.filename]
            index.write(json.dumps([sha,locator])+'\n')
            if info.filename.endswith('.obl'):
                counts['obl_files']+=1
            if Path(info.filename).name in {f'G00{i}.txt' for i in [564,568,569,570,573,575,576,581]}:
                witnesses[Path(info.filename).stem]=sha
            if data.startswith(b'PK\x03\x04') and depth<3 and zipfile.is_zipfile(io.BytesIO(data)):
                counts['nested_zips']+=1
                inspect(io.BytesIO(data),depth+1,locator)
for folder,pieces in sorted(parts.items()):
    counts=Counter()
    witnesses={}
    budget=[8_000_000_000]
    checksum=git('cat-file','blob',pieces['SHA256']).decode().split()[0]
    with tempfile.TemporaryFile(dir=private) as file:
        for name,oid in sorted(pieces.items()):
            if name.startswith('part-'):
                sp.run(['git','cat-file','blob',oid],stdout=file,check=True)
        file.seek(0)
        if hashlib.file_digest(file,'sha256').hexdigest()!=checksum:
            sys.exit('Recovery checksum mismatch')
        with (private/(checksum+'.jsonl')).open('w') as index:
            inspect(file,0,[])
    summary[checksum]=dict(counts=counts,witnesses=witnesses,source=base,
                            tree=git('rev-parse',base+':'+folder).decode().strip())
    print(checksum,counts,flush=True)
dump(out/'recovery.json',summary)
