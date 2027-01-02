"""Read the six checksum-pinned additions without extracting any member to disk."""
import collections, hashlib, io, json, subprocess as sp, sys, tempfile, zipfile
from pathlib import Path
from intake import git, PINS, dump

commit='01c313193d876272908564757dc614555c3e8a38'
base='5-conversations/'
next_pin='a521dd5bd8538273a0d08389ca2560b70818a4ac'
later=[path for path in git('diff','--name-only',commit,next_pin,'--',base).decode().splitlines()
       if path.endswith('.sha256') and 'drive' in path.lower()]
if len(later)!=1:
    sys.exit('Expected one supplementary checksum manifest')
batches=[(commit,base+'20270102-drive-jan2-1400.sha256',6,'supplement.json'),
         (next_pin,later[0],4,'further.json')]
private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'
private.mkdir(mode=0o700,exist_ok=True)
out=Path(sys.argv[1]) if len(sys.argv)>1 else PINS
def walk(file,depth):
    with zipfile.ZipFile(file) as archive:
        for m in archive.infolist():
            if m.is_dir():
                continue
            if m.flag_bits&1 or m.file_size>min(64000000,budget[0]):
                counts['skipped']+=1
                continue
            budget[0]-=m.file_size
            data=archive.read(m)
            counts['crc']+=1
            digest=hashlib.sha256(data).hexdigest()
            log.write(json.dumps([depth,m.filename,digest])+'\n')
            if data.startswith(b'PK\x03\x04') and zipfile.is_zipfile(io.BytesIO(data)):
                if depth>=3:
                    counts['nested_limit']+=1
                else:
                    counts['nested']+=1
                    walk(io.BytesIO(data),depth+1)
for pin,path,expected,report in batches:
    sums=git('show',pin+':'+path)
    summary={}
    for entry in sums.decode().splitlines():
        digest,name=entry.split(None,1)
        oid=git('rev-parse',pin+':'+base+name).decode().strip()
        counts=collections.Counter()
        budget=[8000000000]
        with tempfile.TemporaryFile(dir=private) as f:
            sp.run(['git','cat-file','blob',oid],stdout=f,check=True)
            f.seek(0)
            if hashlib.file_digest(f,'sha256').hexdigest()!=digest:
                sys.exit('Package checksum mismatch')
            if name.endswith('.zip'):
                with (private/(digest+'.jsonl')).open('w') as log:
                    walk(f,0)
        summary[oid]=dict(sha256=digest,counts=counts)
        print(oid,counts,flush=True)
    if len(summary)!=expected:
        sys.exit('Unexpected manifest size')
    dump(out/report,dict(commit=pin,files=summary))
