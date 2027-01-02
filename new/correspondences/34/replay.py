"""Recheck all evidence from an extracted archive or an in-tree checkout."""
from pathlib import Path
from hashlib import sha256
import os,sys,shutil,tempfile,subprocess as sp
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise SystemExit('Keep Python assertions enabled')
def digest(b):return sha256(b).hexdigest()
def verify():
    for row in Path("SHA256SUMS").read_text().splitlines():
        h,p=row.split('  ')
        assert digest(Path(p).read_bytes())==h,p
verify()
def run(*a,cwd=None):return sp.check_output(a,cwd=cwd)
py=[sys.executable,'-IB']
pins=[r.split('\t')for r in Path('sources.tsv').read_text().splitlines()[1:]]
assert len(pins)==85
assert [r[-1] for r in pins if r[0]=='30/frame.py']==[digest(Path('prior30.py').read_bytes())]
assert [r[-1]for r in pins if r[0]=='Step85']==[digest(Path('Once-source.lean').read_bytes())]
for name in ('bank','audit','loss'):
    assert run(*py,name+'.py')==Path(name+'.txt').read_bytes(),name
    print('PASS',name,flush=True)
assert Path('native.txt').read_bytes().startswith(run(*py,'native.py'))
with tempfile.TemporaryDirectory()as t:
    for f in ('display.py','atlas.in','bank.py','prior30.py'):shutil.copy(f,t)
    run(*py,'display.py',cwd=t)
    for f in ('Atlas.html','Plate.svg','Loss.svg'):assert Path(t,f).read_bytes()==Path(f).read_bytes(),f
print('PASS generated native source, atlas and plates',flush=True)
if exe:=os.getenv('LEAN'):
    assert run(exe,'--trust=0','-DwarningAsError=true','Orbit.lean')==Path('lean.txt').read_bytes()
    print('PASS Lean',flush=True)
else:print('SKIP Lean')
if os.getenv('OBELISK'):
    assert run(*py,'native.py','--run')==Path('native.txt').read_bytes()
    print('PASS native 35 judgments and 2 rejected mutations',flush=True)
else:print('SKIP native reader')
if repo:=os.getenv('REPO'):
    git=['git','-C',repo]
    mirrors={'370ae8ca':('b156e6c8bd2394117614649efe30c511a4c55dab','b32e63459976bf42993d84959315209a4586a697'),
             'fed26629':('96f2613eed2ff9442005fef89035634142b15127','d79f778edece54429160d0b3cccf73b8fa04d110'),
             '131f4186':('a3054fdcb20be642f597208521c3b9b740054257','548273b87da4f54e8152dd8f1d333ef5f1d8a6ab'),
             '7ccb1c6e':('76983efc169f2d068bd033e9fd855d365473b3ef','de00a7e92eb944176a2a937bc03952b0604e1b55'),
             '92efb2c0':('a1f7e10db81d7f9d28f428b8975460d4ffe94470','91fab4d5f53a2d02acb88018055dceedc598f6d7')}
    for ident,c,p,b,h in pins:
        if c[:8] in mirrors:
            alias,tree=mirrors[c[:8]]
            if sp.run([*git,'cat-file','-e',c],capture_output=True).returncode:c=alias
            assert run(*git,'rev-parse',c+'^{tree}').decode().strip()==tree
        assert run(*git,'rev-parse',c+':'+p).decode().strip()==b,ident
        if ident=='Step85':
            assert run(*git,'hash-object',str(Path('Once-source.lean').resolve())).decode().strip()==b
        else:assert digest(run(*git,'cat-file','blob',b))==h,ident
    print('PASS',len(pins),'source pins')
else:print('SKIP repository')
verify()
print('PASS manifest')
