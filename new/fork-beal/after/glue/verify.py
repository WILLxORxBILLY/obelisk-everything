"""Rebuild the independent Init-only proof bundle without cached study objects."""
from pathlib import Path
import hashlib, os, re, subprocess, tempfile
root=Path(__file__).resolve().parent
version=subprocess.check_output(['lean','--version']).decode().strip()
assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in version
print(version)
src=(root/'pinned/One.lean').read_bytes()
assert hashlib.sha256(src).hexdigest()=='6f48c947101b14c9f6ce6e93e374e947a40b8fedf71302f208fafd310212071f'
with tempfile.TemporaryDirectory() as w:
    env=dict(os.environ,LEAN_PATH=w)
    cmd=['lean','-j2','-DwarningAsError=true']
    names=[]
    total=prior=0
    for name in ['pinned/One','Population','Context','Dense','Third','Filters','native/Rectangles']:
        f=root/(name+'.lean')
        doc=f.read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',doc)
        msg=subprocess.check_output([*cmd,'-o',Path(w)/(f.stem+'.olean'),f.name],cwd=f.parent,env=env)
        log=f.with_suffix('.axioms.txt' if f.stem=='One' else '.lean.log' if f.stem=='Rectangles' else '.log')
        assert msg==log.read_bytes(),name
        deps=re.findall(rb"depends on axioms: \[([^]]*)\]",msg)
        assert all(set(d.split(b", "))<={b"propext",b"Classical.choice",b"Quot.sound"} for d in deps)
        n=len(deps)+msg.count(b'does not depend on any axioms')
        assert n==doc.count('#print axioms ')>0
        if f.stem=='One':
            prior=n
        total+=n
        names.append(f.stem)
        print(f.stem,n,'dependency reports')
    file=Path(w)/'Together.lean'
    file.write_text(''.join('import '+x+'\n' for x in names))
    assert subprocess.check_output([*cmd,file.name],env=env,cwd=w)==b''
print('PASS',len(names),'modules imported together,',prior,'source reports,',total-prior,'new reports')
