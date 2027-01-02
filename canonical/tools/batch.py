"""Check standalone source bodies in fresh copies of one Lean/Mathlib environment."""
import collections, gzip, hashlib, json, re, subprocess, sys
from pathlib import Path
from evidence import stream
from intake import PINS, ROOT, git, dump, compressed
from kernel import deny, imp, allowed, opaque

DRIVER=ROOT/'canonical/proofs/Batch.lean'
def sources():
    prior={}
    with gzip.open(PINS/'kernel.tsv.gz','rt') as f:
        for line in f:
            oid,stat,_=line.split('\t')
            prior[oid]=stat
    for part in ('','earlier'):
        with gzip.open(PINS/part/'anchors.tsv.gz','rt') as f:
            for line in f:
                if '\tlean\tsource\t' in line:
                    oid=line.split('\t')[0]
                    yield oid,prior.get(oid,'historical')

def prepare(root):
    root.mkdir(exist_ok=True,parents=True)
    ids=dict(sources())
    status={}
    queue=[]
    for oid,src in stream(ids):
        deps=[w.split(b'.')[0] for line in imp.findall(src) for w in line.split(b'--')[0].split()]
        if any(d not in (b'Init',b'Lean',b'Std',b'Mathlib') for d in deps):
            reason='project'
        elif ids[oid]=='checked':
            reason='prior'
        elif deny.search(src) or len(src)>500000 or re.search(rb'(?m)^\s*(?:module|prelude|#(?:exit|guard_msgs|run|eval|check_failure))\b',src):
            reason='review'
        elif not re.search(rb'\b(?:theorem|lemma|example)\b',src):
            reason='other'
        else:
            # Preserve line numbers. Do not consume newline characters with the header.
            body=re.sub(rb'(?m)^[ \t]*(?:(?:public|meta)[ \t]+)*import[ \t]+[^\n]+',b'',src)
            digest=hashlib.sha256(body).hexdigest()
            (root/digest).write_bytes(body)
            reason=digest
            queue.append((len(body),digest))
        status[oid]=[ids[oid],reason]
    dump(root/'inputs.json',status)
    (root/'Batch.lean').write_bytes(DRIVER.read_bytes())
    (root/'all').write_text(''.join(h+'\n' for n,h in sorted(set(queue))))
    print('Candidate sources',len(queue),'distinct bodies',len(set(queue)),flush=True)

def run(root,tool,lib):
    root=root.resolve()
    tool=tool.resolve()
    lib=lib.resolve()
    if git('-C',str(lib),'rev-parse','HEAD').decode().strip()!='fc4f59e577feb1a4956671bc04ac18aaaf8cd842':
        raise ValueError('Mathlib pin')
    paths=[lib/'.lake/build/lib/lean',*sorted((lib/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    cmd=['prlimit','--core=0','--fsize=536870912','--','bwrap','--clearenv','--unshare-all','--new-session','--die-with-parent',
         '--ro-bind','/usr/lib','/usr/lib','--symlink','usr/lib','/lib','--ro-bind','/usr/lib64','/lib64',
         '--ro-bind',str(tool),'/tool','--ro-bind',str(lib),'/library',
         '--setenv','LEAN_PATH',':'.join('/library/'+str(p.relative_to(lib)) for p in paths),
         '--tmpfs','/tmp','--dev','/dev','--proc','/proc','--bind',str(root),'/job','--chdir','/job',
         '--','/tool/bin/lean','-j1','-s65536','Batch.lean']
    with (root/'details').open('wb') as f:
        subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT,check=True)

def reports(roots):
    seen={}
    for root in roots:
        body=None
        for raw in (root/'report').open('rb'):
            if not raw.endswith(b'\n'): break
            if raw.startswith(b'@F '):
                if body is not None: raise ValueError('nested receipts')
                body=raw[3:].decode().strip()
                if not re.fullmatch('[0-9a-f]{64}',body) or hashlib.sha256((root/body).read_bytes()).hexdigest()!=body:
                    raise ValueError('body')
                rows=[]
                failure=False
            elif raw.startswith(b'@P '):
                name,(kind,(axioms,uses))=json.loads(raw[3:])
                mask=0
                for ax in axioms: mask |= allowed.get(ax.encode(),8)
                rows.append([opaque(name.encode()),hashlib.sha256(kind.encode()).hexdigest(),
                             mask,sorted(opaque(u.encode()) for u in uses)])
            elif raw.startswith(b'@E '):
                failure=True
            elif raw==b'@DONE\n':
                if body is None: raise ValueError('unframed receipt')
                status='error' if failure else 'empty' if not rows else 'other-axiom' if any(row[2]&8 for row in rows) else 'elaborated'
                if failure and rows: raise ValueError('ambiguous result')
                result=(status,sorted(rows))
                if body in seen and seen[body]!=result:raise ValueError('inconsistent replay '+body)
                seen[body]=result
                body=None
    return seen

def collect(source,roots):
    index=json.loads((source/'inputs.json').read_bytes())
    if set(index)!=set(dict(sources())):raise ValueError('stale source set')
    seen=reports(roots)
    if not set(seen)<=set(x[1] for x in index.values()):raise ValueError('unknown source')
    ordinary=collections.Counter()
    def rows():
        for oid,(old,key) in sorted(index.items()):
            status,data=seen.get(key,('pending' if len(key)==64 else key,[]))
            ordinary[status]+=1
            yield [oid,old,key,status,json.dumps(data,separators=(',',':'))]
    sha=compressed(PINS/'batch.tsv.gz',rows())
    results=collections.Counter(s for s,_ in seen.values())
    masks=collections.Counter()
    types=set()
    edges=0
    for state,proofs in seen.values():
        for name,kind,mask,deps in proofs:
            types.add(kind)
            edges+=len(deps)
            masks[mask]+=1
    dump(PINS/'batch.json',dict(sha256=sha,driver_sha256=hashlib.sha256(DRIVER.read_bytes()).hexdigest(),
        mathlib='fc4f59e577feb1a4956671bc04ac18aaaf8cd842',lean='4.36.0',sources=ordinary,
        distinct_bodies=results,axiom_masks=masks,type_fingerprints=len(types),direct_local_references=edges,
        scope='Independent elaboration after import replacement. Includes generated declarations. See REPLAY.md for trust and scope.'))
    print(ordinary,results,masks,len(types),edges)

if __name__=='__main__':
    path=Path(sys.argv[2])
    if sys.argv[1]=='prepare':
        prepare(path)
        (path/"queue").write_bytes((path/"all").read_bytes())
    elif sys.argv[1]=='pending':
        # Use a freshly prepared work directory so earlier reports cannot be overwritten.
        if (path/'report').exists():
            raise SystemExit('Choose a new prepared directory')
        with gzip.open(PINS/'batch.tsv.gz','rt') as f:
            ids={line.split('\t')[2] for line in f if line.split('\t')[3]=='pending'}
        queue=[key for key in (path/'all').read_text().splitlines() if key in ids]
        if set(queue)!=ids:raise ValueError('body mismatch')
        (path/'queue').write_text(''.join(k+'\n' for k in queue))
        print(len(queue),'queued')
    elif sys.argv[1]=='collect':
        collect(path,[Path(x) for x in sys.argv[3:]] or [path])
    elif sys.argv[1]=='run':
        run(path,Path(sys.argv[3]),Path(sys.argv[4]))
