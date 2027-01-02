"""Verify compact mirror parts privately. Emit only aggregate coverage and digests."""
import concurrent.futures, hashlib, json, re, subprocess as sp, sys, tempfile, zipfile
from pathlib import Path
from collections import Counter
from intake import git,dump,PINS
from replay import require

pin='fb12b98567fbf3f3899617cc27659551a544b1e3'
base='new/drive-obelisk-20261222-to-20270102'
def check_object(stream, record):
    kind=record['type']
    require(kind in ('tree','commit','tag','blob'),'object type')
    header=f"{kind} {record['payload_bytes']}".encode()+b'\0'
    require(stream.read(len(header))==header,'canonical Git header')
    full=hashlib.sha256(header)
    git_id=hashlib.sha1(header)
    body=hashlib.sha256()
    size=0
    for chunk in iter(lambda:stream.read(1<<20),b''):
        size+=len(chunk)
        for h in (full,git_id,body):
            h.update(chunk)
    require(size==record['payload_bytes'] and git_id.hexdigest()==record['git_sha1']
            and body.hexdigest()==record['payload_sha256']
            and full.hexdigest()==record['canonical_sha256'],'Git object mismatch')
    return full.hexdigest()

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
            names=[m.filename for m in z.infolist()]
            require(len(names)==len(set(names)),'duplicate ZIP entry')
            manifests=[m for m in names if m.endswith('.jsonl')]
            require(len(manifests)==1 and z.getinfo(manifests[0]).file_size<16_000_000,'manifest')
            records=[json.loads(line) for line in z.read(manifests[0]).splitlines()]
            by_name={r['zip_member']:r for r in records}
            require(len(by_name)==len(records) and records,'empty or duplicate object index')
            counts=Counter()
            for m in z.infolist():
                if m.is_dir():
                    continue
                with z.open(m) as item:
                    entry=by_name.pop(m.filename,None)
                    if entry:
                        h=check_object(item,entry)
                        counts[entry['type']]+=1
                    else:
                        h=hashlib.file_digest(item,'sha256').hexdigest()
                log.write(json.dumps([m.filename,h])+'\n')
                files+=1
            require(not by_name,'declared object absent')
            with (private/(sha+'.objects')).open('w') as ids:
                for r in records:
                    ids.write(r['type']+' '+r['git_sha1']+'\n')
    print(index,size,files,counts,flush=True)
    return dict(sha256=sha,bytes=size,read_crc=files,parts=len(parts),objects=dict(counts))

def reconcile(out, records):
    snapshot=json.loads((out/'manifest.json').read_bytes())['refs']
    changes=json.loads((out/'advances.json').read_bytes())['changes']
    tips=[changes.get(k,{}).get('tip',r['peeled']) for k,r in snapshot.items()]
    # A partial clone has trees and commits. Missing blob IDs still appear.
    stream=git('--no-lazy-fetch','rev-list','--objects','--no-object-names',
               '--missing=print','--stdin',data=('\n'.join(tips)+'\n').encode())
    reachable={x.removeprefix('?') for x in stream.decode().splitlines()}
    private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'
    counts=Counter()
    seen=set()
    for rec in records.values():
        require(rec is not None,'missing compact volume')
        for line in (private/(rec['sha256']+'.objects')).read_text().splitlines():
            kind,oid=line.split()
            require(oid not in seen and oid in reachable,'duplicate or unmatched object')
            seen.add(oid)
            counts[kind]+=1
    return dict(reachable_unique=counts,refs=len(tips))

if __name__=='__main__':
    with concurrent.futures.ThreadPoolExecutor(5) as pool:
        records=dict(zip(range(1,13),pool.map(verify,range(1,13))))
    out=Path(sys.argv[1]) if len(sys.argv)>1 else PINS
    dump(out/'compact.json',dict(pin=pin,volumes=records,history=reconcile(out,records),
        scope='Git mirror only. Counts cover verified manifest entries per volume. Checks do not certify a complete transcript.'))
