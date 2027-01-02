"""Snapshot refs into a new staging directory. Never check out, merge or execute a source."""
import argparse
from collections import Counter, defaultdict
from datetime import datetime, timezone
from functools import lru_cache
import gzip, hashlib, json, os, re, subprocess as sp
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PINS = ROOT/'canonical/registry'
ORIGIN = 'https://github.com/WILLxORxBILLY/obelisk-everything'


def git(*args, data=None):
    return sp.check_output(['git', *args], cwd=ROOT, input=data)


def dump(path, obj):
    path.write_text(json.dumps(obj,indent=2,sort_keys=True)+'\n')


def compressed(path, rows):
    with path.open('wb') as f, gzip.GzipFile(filename='',mode='wb',fileobj=f,mtime=0) as z:
        for row in rows:
            z.write(('\t'.join(row)+'\n').encode())
    return hashlib.sha256(path.read_bytes()).hexdigest()


def discover():
    if git('remote','get-url','origin').decode().strip().removesuffix('.git').lower()!=ORIGIN.lower():
        raise SystemExit('Check the repository origin')
    # Use a new namespace even for a rewritten source. Keep every old snapshot.
    ns = 'refs/intake/'+datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S%f')
    git('fetch','--quiet','--no-tags','--no-write-fetch-head','--refmap=','origin',
        'refs/heads/*:'+ns+'/heads/*','refs/tags/*:'+ns+'/tags/*')
    cutoff = datetime.now(timezone.utc).isoformat()
    refs = {}
    for line in git('for-each-ref','--format=%(objectname) %(refname)',ns+'/').decode().splitlines():
        oid,ref = line.split(' ',1)
        refs[ref[len(ns)+1:]]=oid
    if 'heads/main' not in refs:
        raise SystemExit('Missing main')
    return cutoff, refs


@lru_cache(None)
def subtree(tree):
    return tuple(entries(tree,True))


def entries(tree,recurse=False):
    for line in git('ls-tree','-rz' if recurse else '-z',tree).split(b'\0'):
        if not line:
            continue
        meta, name = line.split(b'\t',1)
        mode,kind,oid = meta.decode().split()
        if kind=='tree':
            for m,k,o,n in subtree(oid):
                yield m,k,o,name+b'/'+n
        else:
            yield mode,kind,oid,name


def index(out, cutoff, refs, private=None):
    names = sorted(refs)
    seen = defaultdict(int)
    stats = {}
    paths = defaultdict(int)
    submodules = set()
    commits = defaultdict(int)
    for i,name in enumerate(names):
        tip = refs[name]
        peeled = git('rev-parse',tip+'^{}').decode().strip()
        kind = git('cat-file','-t',peeled).decode().strip()
        row = stats[name] = dict(oid=tip,peeled=peeled,kind=kind,bit=i)
        if kind!='commit':
            continue
        commits[peeled] |= 1<<i
        tree,when = git('show','-s','--format=%T %cI',peeled).decode().split()
        base = sp.run(['git','merge-base','--all',refs['heads/main'],peeled],cwd=ROOT,capture_output=True)
        if base.returncode>1:
            raise SystemExit(base.stderr)
        count = 0
        for mode,k,oid,path in entries(tree):
            count+=1
            if k=='commit':
                submodules.add(oid)
            else:
                seen[oid] |= 1<<i
            if private:
                paths[(oid,path,mode)] |= 1<<i
        row.update(tree=tree,committed=when,files=count,main_bases=base.stdout.decode().split())
    history = []
    tips = ('\n'.join(commits)+'\n').encode()
    for line in git('log','--topo-order','--format=%H %T %ct %P','--stdin',data=tips).decode().splitlines():
        sha,tree,time,*parents=line.split()
        mask=commits[sha]
        for p in parents:
            commits[p] |= mask
        history.append((sha,tree,time,hex(mask),','.join(parents)))
    if len(history)!=len(commits) or not all(commits.values()):
        raise SystemExit('Incomplete DAG. Use a non-shallow clone.')
    mainbit = 1<<names.index('heads/main')
    counts = Counter(seen.values())
    totals = Counter(commits.values())
    for i,name in enumerate(names):
        bit=1<<i
        stats[name].update(exclusive_commits=totals[bit], exclusive_blobs=counts[bit],
                           ahead_main=sum(n for mask,n in totals.items() if mask&bit and not mask&mainbit),
                           behind_main=sum(n for mask,n in totals.items() if mask&mainbit and not mask&bit))
    if private:
        private.mkdir(mode=0o700,parents=True,exist_ok=True)
        compressed(private/'custody.tsv.gz',((o,hex(m),mode,json.dumps(os.fsdecode(p)))
                    for (o,p,mode),m in sorted(paths.items())))
    hashes={'history.tsv.gz':compressed(out/'history.tsv.gz',sorted(history)),
            'blobs.tsv.gz':compressed(out/'blobs.tsv.gz',((o,hex(m)) for o,m in sorted(seen.items())))}
    manifest=dict(cutoff_utc=cutoff,repository=ORIGIN,refs=stats,commits=len(history),
                  distinct_tip_blobs=len(seen),gitlinks=sorted(submodules),sha256=hashes,
                  disposition='Preserve by immutable tree and history. Only audited selections in sources.json are imported. All other versions stay separate pending provenance, privacy and dependency review.')
    dump(out/'manifest.json',manifest)
    print(cutoff,len(names),'refs',len(history),'commits',len(seen),'unique tip blobs')
    return manifest


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('output',type=Path)
    p.add_argument('--replay',action='store_true',help='Reconstruct the checked-in snapshot offline')
    p.add_argument('--custody',action='store_true',help='Make a private path index under the local git directory')
    args=p.parse_args()
    args.output.mkdir(parents=True,exist_ok=False)
    old = json.loads((PINS/'manifest.json').read_text()) if (PINS/'manifest.json').exists() else {}
    previous = {k:v['oid'] for k,v in old.get('refs',{}).items()}
    cutoff, refs = (old['cutoff_utc'],previous) if args.replay else discover()
    private = Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'/cutoff if args.custody else None
    new = index(args.output,cutoff,refs,private)
    if args.replay:
        if old!=new:
            raise SystemExit('Inventory mismatch')
        print('Inventory matches')
    else:
        changes = {}
        for key in sorted(previous.keys()|refs.keys()):
            a,b=previous.get(key),refs.get(key)
            if a==b:
                continue
            mode='new' if not a else 'removed' if not b else 'divergent'
            if a and b and sp.run(['git','merge-base','--is-ancestor',a,b],cwd=ROOT).returncode==0:
                mode='advance'
            changes[key]=dict(before=a,after=b,change=mode,status='pending review')
        dump(args.output/'review.json',changes)
        print(len(changes),'ref changes. Review before adoption.')

def check_branch_base(snapshot, delta, name, entry):
    """Bind an existing lane to its census pin or a new lane to its archived fork."""
    source = entry.get('fork_ref')
    if name in snapshot['refs']:
        valid = source is None and entry['base'] == snapshot['refs'][name]['oid']
    else:
        valid = (name.startswith('heads/') and isinstance(source, str)
                 and source.startswith('heads/archive/')
                 and name not in delta['preservation']
                 and delta['preservation'].get(source) == entry['base']
                 and entry['base'] != entry['tip'])
    if not valid:
        raise ValueError('Unverified branch base ' + name)

if __name__=='__main__':
    main()
