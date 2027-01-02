"""Run inside the extracted release directory using python -IB replay.py."""
from pathlib import Path
import hashlib, os,sys,subprocess as sp,tempfile,shutil,json
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('assertions required')
def checkmanifest():
    for row in Path('SHA256SUMS').read_text().splitlines():
        h,f=row.split('  ')
        assert hashlib.sha256(Path(f).read_bytes()).hexdigest()==h,f
checkmanifest()
def run(args,expected=None,cwd=None):
    out=sp.check_output(args,cwd=cwd)
    if expected:assert out==Path(expected).read_bytes(),expected
    return out
py=[sys.executable,'-IB']
for f in ['incidence','chain','gates','repair']:
    run(py+[f+'.py'],f+'.txt')
    print('PASS',f)
with tempfile.TemporaryDirectory()as t:
    for f in ('display.py','incidence.py','repair.py','Resident.obl','Repair.obl'):shutil.copy(f,t)
    run(py+['display.py'],cwd=t)
    for f in ('Plate.svg','Atlas.html'):assert Path(t,f).read_bytes()==Path(f).read_bytes()
    print('PASS regenerated plate and atlas')
    if l:=os.getenv('LEAN'):
        for f,g in [('Cut','lean'),('Incidence','ilean')]:
            run([l,'--trust=0','-DwarningAsError=true',f+'.lean'],g+'.txt')
            print('PASS',f+'.lean')
    else:print('SKIP optional Lean')
    if o:=os.getenv('OBELISK'):
        def native(f,code):
            r=sp.run([o,'run',str(f)],capture_output=True)
            assert r.returncode==code
            return json.loads(r.stdout)['payload']['result']
        f=Path('Resident.obl')
        v=native(f,0)
        assert v['all_satisfied'] and len(v['judgments'])==6
        assert v['values']['full']==v['values']['predicted']==[1,1,1,0]
        b=Path(t,'bad.obl')
        b.write_text(f.read_text().replace('force(loss,1,full,0)','force(loss,1,full,1)'))
        assert [j['index']for j in native(b,2)['judgments'] if not j['satisfied']]==[4]
        t=native(Path('Repair.obl'),0)
        assert t['all_satisfied'] and len(t['judgments'])==6
        for bit in '01':assert t['values']['err'+bit]==[0]*84
        b.write_text(Path('Repair.obl').read_text().replace('other(tag,invert)','other(invert,invert)'))
        assert not native(b,2)['all_satisfied']
        print('PASS native and rejected mutation')
    else:print('SKIP optional Obelisk reader')
if g:=os.getenv('GLN_ROOT'):
    run(py+['census.py',g],'census.txt')
    print('PASS all pinned gln paths')
else:print('SKIP optional gln Git tree')
checkmanifest()
