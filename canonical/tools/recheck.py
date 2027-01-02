"""Check pinned source variants whose theorem names also occur in incomplete logs."""
from pathlib import Path
import os, json, re, subprocess as sp, sys, tempfile
from intake import git, PINS
from evidence import AX, token

def verify(mathlib,pins,root):
    spec=json.loads(pins.read_bytes())
    tool=sp.check_output(['lean','--version']).decode()
    if '4.36.0,' not in tool or sp.check_output(['git','rev-parse','HEAD'],cwd=mathlib).strip()!=b'fc4f59e577feb1a4956671bc04ac18aaaf8cd842':
        sys.exit('Expected Lean and mathlib v4.36.0')
    deps=sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[root,mathlib/'.lake/build/lib/lean',*deps])))
    done={}
    active=set()
    def check(name):
        if name in done:
            return done[name]
        if name in active or not re.fullmatch(r'[A-Za-z0-9_]+(?:\.[A-Za-z0-9_]+)*',name):
            sys.exit('Cyclic or invalid import '+name)
        active.add(name)
        blob=spec[name]
        data=git('cat-file','blob',blob)
        for imp in re.findall(rb'^import ([\w.]+)',data,re.M):
            if imp.split(b'.')[0] not in (b'Mathlib',b'Init',b'Lean',b'Std'):
                if not check(imp.decode()):
                    print('blocked',name,imp.decode(),flush=True)
                    done[name]=False
                    return False
        rel=Path(*name.split('.')).with_suffix('.lean')
        (root/rel).parent.mkdir(parents=True,exist_ok=True)
        (root/rel).write_bytes(data)
        res=sp.run(['lean','-j1','-o',rel.with_suffix('.olean'),rel],cwd=root,env=env,capture_output=True)
        prints=[(m[1],m[2]) for m in AX.finditer(res.stdout)]
        ok=not res.returncode and b"declaration uses 'sorry'" not in res.stdout and all(set((ax or b'').split(b', '))<={b'',b'propext',b'Quot.sound',b'Classical.choice'} for _,ax in prints)
        print(name,blob,len(prints),ok,flush=True)
        if not ok:
            print((res.stdout+res.stderr).decode(errors='replace')[:500])
        else:
            for decl,ax in prints:
                print('checked',blob,token(decl),(ax or b'').decode())
        done[name]=ok
        return ok
    for module in spec:
        check(module)
    if not all(done.values()):
        raise SystemExit('Some variants need review')
    print('PASS',len(done),'modules')

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as folder:
        modes={'--extended':'extended.json','--corners':'corners.json','--framework':'framework.json'}
        if len(sys.argv) not in (2,3) or len(sys.argv)==3 and sys.argv[2] not in modes:
            sys.exit('Supply mathlib checkout and optionally --extended, --corners or --framework')
        file=modes[sys.argv[2]] if len(sys.argv)==3 else 'recheck.json'
        verify(Path(sys.argv[1]).resolve(),PINS.parent/'proofs'/file,Path(folder))
