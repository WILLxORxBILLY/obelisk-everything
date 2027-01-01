"""Verify the source chain, rebuild new proofs and compare their dependency reports."""
from pathlib import Path
import sys, os, re, subprocess, tempfile,json
root=Path(__file__).resolve().parent
version=subprocess.check_output(['lean','--version']).decode().strip()
assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in version
repo,M=map(lambda p:Path(p).resolve(),sys.argv[1:3])
commit='f7c6fc1923667eb9f6220ed490b0656221150e32'
pin=subprocess.check_output(['git','-C',M,'rev-parse','HEAD']).decode().strip()
assert pin=="fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
print(version,pin,sep='\n')
archive=json.loads((root/'archive.json').read_text())
cache=Path(sys.argv[3]).resolve() if len(sys.argv)==4 else None
with tempfile.TemporaryDirectory() as tmp:
    w=Path(tmp)
    paths=[w,*([cache]if cache else []),M/'.lake/build/lib/lean',*sorted((M/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths)))
    for name,(path,blob) in archive.items():
        loc=Path(name.replace('.','/')+'.lean')
        assert subprocess.check_output(['git','-C',repo,'rev-parse',commit+':'+path]).decode().strip()==blob
        if cache:
            assert subprocess.check_output(['git','hash-object',cache/loc]).decode().strip()==blob
            assert (cache/loc.with_suffix('.olean')).is_file()
        else:
            (w/loc).parent.mkdir(parents=True,exist_ok=True)
            (w/loc).write_bytes(subprocess.check_output(['git','-C',repo,'show',commit+':'+path]))
            subprocess.run(['lean','-j2','-o',loc.with_suffix('.olean'),loc],cwd=w,check=True,env=env,stdout=subprocess.DEVNULL)
    print('PASS',len(archive),'archived modules',('source hashes with supplied objects' if cache else 'from source'))
    cmd=['lean','-j2','-DwarningAsError=true']
    names=[]
    total=0
    for name in ['Contact','Boundary','Width']:
        f=root/(name+'.lean')
        doc=f.read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',doc)
        msg=subprocess.check_output([*cmd,'-o',w/(f.stem+'.olean'),f.name],cwd=f.parent,env=env)
        log=f.with_suffix('.log')
        assert msg==log.read_bytes(),name
        deps=re.findall(rb"depends on axioms: \[([^]]*)\]",msg)
        assert all(set(d.split(b", "))<={b"propext",b"Classical.choice",b"Quot.sound"} for d in deps)
        n=len(deps)+msg.count(b'does not depend on any axioms')
        assert n==doc.count('#print axioms ')>0
        total+=n
        names.append(f.stem)
        print(f.stem,n,'dependency reports')
    file=w/'Together.lean'
    file.write_text(''.join('import '+x+'\n' for x in names))
    assert subprocess.check_output([*cmd,file.name],env=env,cwd=w)==b''
print('PASS',len(names),'new modules imported together,',total,'dependency reports')
