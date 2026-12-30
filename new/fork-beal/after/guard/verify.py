"""Rebuild the independent Report 10 proof bundle without cached study objects."""
from pathlib import Path
import sys, os, re, subprocess, tempfile
root=Path(__file__).resolve().parent
version=subprocess.check_output(['lean','--version']).decode().strip()
assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in version
math=Path(sys.argv[1]).resolve()
pin=subprocess.check_output(['git','-C',math,'rev-parse','HEAD']).decode().strip()
assert pin=="fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
print(version,pin,sep='\n')
with tempfile.TemporaryDirectory() as w:
    paths=[w,math/'.lake/build/lib/lean',*sorted((math/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths)))
    cmd=['lean','-j2','-DwarningAsError=true']
    names=[]
    total=0
    for name in ['Triangular','Packing','Rows','native/Guards','native/Orthogonal']:
        f=root/(name+'.lean')
        doc=f.read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',doc)
        msg=subprocess.check_output([*cmd,'-o',Path(w)/(f.stem+'.olean'),f.name],cwd=f.parent,env=env)
        log=f.with_suffix('.lean.log' if 'native' in name else '.log')
        assert msg==log.read_bytes(),name
        deps=re.findall(rb"depends on axioms: \[([^]]*)\]",msg)
        assert all(set(d.split(b", "))<={b"propext",b"Classical.choice",b"Quot.sound"} for d in deps)
        n=len(deps)+msg.count(b'does not depend on any axioms')
        assert n==doc.count('#print axioms ')>0
        total+=n
        names.append(f.stem)
        print(f.stem,n,'dependency reports')
    file=Path(w)/'Together.lean'
    file.write_text(''.join('import '+x+'\n' for x in names))
    assert subprocess.check_output([*cmd,file.name],env=env,cwd=w)==b''
print('PASS',len(names),'modules imported together,',total,'new reports')
