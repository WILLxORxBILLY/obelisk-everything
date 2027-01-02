"""Inspect earlier regular-file versions absent from every pinned tip."""
from pathlib import Path
from collections import defaultdict
import gzip,json,sys,subprocess as sp
from intake import PINS,git,dump
from replay import require

def population(root):
    with gzip.open(root/'blobs.tsv.gz','rt') as f:
        tips={x.split('\t')[0] for x in f}
    formats=defaultdict(set)
    for row in gzip.open(root/'lineage.tsv.gz','rt'):
        _,_,mode,_,new,_,ext=row.rstrip().split('\t')
        if mode.startswith('100') and new not in tips and ext!='other':
            formats[new].add(ext)
    return formats

def generate(root):
    root=root.resolve()
    out=root/'earlier'
    out.mkdir(exist_ok=True)
    files=population(root)
    check=git('--no-lazy-fetch','cat-file','--batch-check',data=('\n'.join(sorted(files))+'\n').encode())
    need=[x.split()[0] for x in check.splitlines() if x.endswith(b'missing')]
    print(len(files),'earlier sources, fetching',len(need),flush=True)
    for i in range(0,len(need),350):
        git('-c','fetch.negotiationAlgorithm=noop','fetch','--quiet','--no-tags','--no-write-fetch-head','--refmap=','--stdin','origin',
            data=b'\n'.join(need[i:i+350])+b'\n')
    tools=Path(__file__).resolve().parent
    for script in ['census','variants','banks','retry','earlier_controls','kernel']:
        args=[sys.executable,'-B',tools/(script+'.py')]
        if script=='kernel':
            args.append(Path(sys.argv[1]).resolve())
        sp.run([*args,out],check=True)
    print('Earlier receipts are separate from tip evidence.')

if __name__=='__main__':
    generate(Path(sys.argv[2]) if len(sys.argv)>2 else PINS)
