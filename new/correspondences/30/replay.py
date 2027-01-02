"""Portable exact replay. Only the external native, Lean and repository checks are optional."""
from pathlib import Path
from hashlib import sha256
import os,sys,re,json,runpy,shutil,tempfile,subprocess as sp
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise SystemExit("Assertions required")
def sha(b):return sha256(b).hexdigest()
def verify():
    for row in Path("SHA256SUMS").read_text().splitlines():
        h,p=row.split('  ')
        assert sha(Path(p).read_bytes())==h,p
verify()
g=runpy.run_path('frame.py')
raw=Path('Target29.obl').read_bytes()
assert sha(raw)=='e2385e507e7b0b385051a8d30066a246ff79a0f0f0bbad5abcb79d4807f49366'
d={name:json.loads(s) for name,s in re.findall(r'(?m)^read (\w+) = (\[[01,]+\])$',raw.decode())}
def val(prefix,k,n):return sum(d[prefix+str(i)][k]<<i for i in range(n))
for k in range(84):
    j,i=divmod(k,3)
    x=g['E'][j][i]
    assert val('lbl',k,5)==x and g['T'][j]==d['tag'][k]
    assert g['color'](j,x)==val('value',k,2)
    for e in (g['T'][j],g['end'][j]):
        toggle=d['mutable'][k]&(e^d['invert'][k])
        assert val('base',k,2)^(toggle*val('flip',k,2))==val('value',k,2)
s=Path("Acquisition.md").read_text()
for e in (0,1):
    for h in (0,1):
        idx=[j for j,v in enumerate(g['E'])if g['echo']([g['L'][i]for i in v])==(e,h)]
        assert '|'+str(e)+'|'+str(h)+'|'+','.join(map(str,idx))+'|' in s
print('PASS 84 legacy incidences, literal and compressed, four proof rows')
def run(*a,cwd=None):return sp.check_output(a,cwd=cwd)
py=[sys.executable,'-IB']
for f in ('frame','banks'):
    assert run(*py,f+'.py')==Path(f+'.txt').read_bytes()
    print('PASS',f)
assert Path('native.txt').read_bytes().startswith(run(*py,'native.py'))
with tempfile.TemporaryDirectory()as t:
    for f in ('display.py','atlas.in','frame.py'):shutil.copy(f,t)
    run(*py,'display.py',cwd=t)
    for f in ('Atlas.html','Plate.svg'):assert Path(t,f).read_bytes()==Path(f).read_bytes()
print('PASS regenerated native programs and visuals')
if exe:=os.getenv('LEAN'):
    assert run(exe,'--trust=0','-DwarningAsError=true','Echo.lean')==Path('lean.txt').read_bytes()
    print('PASS Lean')
else:print('SKIP Lean')
if exe:=os.getenv('OBELISK'):
    assert run(*py,'native.py','--native')==Path('native.txt').read_bytes()
    v=json.loads(run(exe,'run','Target29.obl'))['payload']['result']
    assert v['all_satisfied'] and len(v['judgments'])==6
    print('PASS 19 new and 6 inherited native judgments, 2 rejected mutations')
else:print('SKIP native reader')
if repo:=os.getenv('REPO'):
    git=['git','-C',repo]
    pins=Path("sources.tsv").read_text().splitlines()[1:]
    assert len(pins)==45
    for line in pins:
        ident,c,p,b,h=line.split('\t')
        if c.startswith('7ccb1c6e'):
            if sp.run([*git,'cat-file','-e',c],capture_output=True).returncode:
                c='76983efc169f2d068bd033e9fd855d365473b3ef'
            assert run(*git,'rev-parse',c+'^{tree}').decode().strip()=='de00a7e92eb944176a2a937bc03952b0604e1b55'
        assert run(*git,'rev-parse',c+':'+p).decode().strip()==b,ident
        assert sha(run(*git,'cat-file','blob',b))==h,ident
    print('PASS',len(pins),'source pins')
else:print('SKIP repository')
verify()
