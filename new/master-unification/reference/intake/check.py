"""Recompute exact git intervals and December ship/closure evidence, no network query."""
import hashlib, json, subprocess as sp, sys, io, tarfile, zipfile
from pathlib import Path
assert __debug__
def git(*a):
    return sp.check_output(['git',*a])
def refs(p):
    return {k:v for v,k in map(str.split,Path(p).read_text().splitlines())}
a=refs('../../descent/intake/closing.tsv')
b=refs('refs.tsv')
assert a.keys()==b.keys()
changes=[]
for k,t in sorted(b.items()):
    if t==a[k]:continue
    changes.append(dict(head=k,old=a[k],new=t,
        commits=git('rev-list',a[k]+'..'+t).decode().splitlines(),
        paths=git('diff','--name-only',a[k],t).decode().splitlines(),
        subject=git('log','-1','--format=%s',t).decode().strip()))
print('heads',len(b),'changed',len(changes),'distinct commits',len({x for c in changes for x in c['commits']}),'net paths by head',sum(len(c['paths']) for c in changes))
def check(p,d):
    s=json.dumps(d,ensure_ascii=False,indent=1)+'\n'
    if sys.argv[1:]==['--write']:Path(p).write_text(s)
    assert Path(p).read_text()==s
check('changes.json',changes)
orig='d92abba426b55635cc47e15e88d22c280556e9bf'
base='2-core-and-proofs/20261222-repo-obelisk-v7-ship/'
dec='4-outside-problems/20261222-repo-obelisk-research-20261220/'
files={}
def add(path,b):
    files[path]=[len(b),hashlib.sha256(b).hexdigest()]
def get(p):
    content=git('show',orig+':'+p)
    add(p,content)
    return content
for path in git('ls-tree','--full-tree','-r','--name-only',orig).decode().splitlines():
    if path.endswith(('/parity-wyner.tex','/ParityWynerTangent.lean','/frontier-closure-20261220/Parity.md')):get(path)
source=get(base+'papers/parity-wyner/parity-wyner.tex')
assert hashlib.sha256(source).hexdigest()=='64e7ef1c843b8e81e1149bba4cfae3aff3f206eb69e0da1ea23da81c9abaf546'
for name in ['arxiv/parity-wyner-arxiv.tar.gz','hexagon/parity-wyner-hexagon.zip']:
    p=base+'bundles/'+name
    raw=io.BytesIO(get(p))
    if p.endswith('gz'):
        with tarfile.open(fileobj=raw) as a1:
            records=[(f.name,a1.extractfile(f).read()) for f in a1 if f.isfile()]
    else:
        with zipfile.ZipFile(raw) as a1:
            records=[(f,a1.read(f)) for f in a1.namelist() if not f.endswith('/')]
    for name,v in records:
        add(p+'!'+name,v)
        print(name,len(v),'agrees with manuscript',v==source)
check('december.json',files)
for ending in ['parity-wyner.tex','ParityWynerTangent.lean']:
    tags=[f[1] for k,f in files.items() if '!' not in k and k.endswith(ending)]
    print(ending,len(tags),'files',len(set(tags)),'different byte strings')
if Path('graph.json').exists():
    g=json.loads(Path('graph.json').read_text())
    for v in g['nodes']:
        p=v['source']
        if p.startswith('https:'):
            t,r=p.split('/blob/')[1].split('/',1)
            assert len(t)==40 and t in {orig,*b.values()}
            assert git('rev-parse',t+':'+r.split('#')[0]).strip()
        else:assert Path(p.split('#')[0]).exists()
    print(len(g['nodes']),'statements',len(g['edges']),'typed links')
