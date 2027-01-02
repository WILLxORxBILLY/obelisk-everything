"""Index changes against each first parent, including deleted and superseded sources."""
import collections, gzip, json, re, sys
from pathlib import Path
from intake import PINS, git, compressed, dump
from replay import require

def generate(root):
    snap=json.loads((root/'manifest.json').read_text())
    tips={s['peeled'] for s in snap['refs'].values() if s['kind']=='commit'}
    raw=git('--no-lazy-fetch','log','--stdin','--full-history','--root','--diff-merges=first-parent',
            '--format=%%%H','--no-renames','--no-abbrev','--raw','-z',data=('\n'.join(sorted(tips))+'\n').encode())
    seen=set()
    changes=set()
    modes=collections.defaultdict(set)
    parts=iter(raw.split(b'\0'))
    for item in parts:
        token=item.strip()
        if not token:
            continue
        if token.startswith(b'%'):
            commit=token[1:].decode()
            require(re.fullmatch('[0-9a-f]{40}',commit),'malformed commit')
            seen.add(commit)
            continue
        a,b,old,new,status=token.decode().split()
        name=next(parts)
        ext=name.rsplit(b'.',1)[-1].lower()
        label=ext.decode() if ext in (b'lean',b'obl',b'rs',b'py',b'md') else 'other'
        if b not in ('160000','000000'):
            modes[new].add(label)
        changes.add((commit,a[1:],b,old,new,status,label))
    with gzip.open(root/'history.tsv.gz','rt') as f:
        require(seen=={x.split('\t')[0] for x in f},'incomplete change history')
    with gzip.open(root/'blobs.tsv.gz','rt') as f:
        tips={x.split('\t')[0] for x in f}
    require(tips<=modes.keys(),'missing tip objects')
    historical=modes.keys()-tips
    counts=collections.Counter(k for o in historical for k in modes[o])
    digest=compressed(root/'lineage.tsv.gz',sorted(changes))
    result=dict(cutoff=snap['cutoff_utc'],sha256=digest,transitions=len(changes),commits=len(seen),
                blobs=len(modes),absent_from_tips=len(historical),historical_kinds=counts)
    dump(root/'lineage.json',result)
    print(result)

if __name__=='__main__':
    generate(Path(sys.argv[1]) if len(sys.argv)>1 else PINS)
