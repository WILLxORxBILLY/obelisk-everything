"""The dependency map of my Lean proofs (Dec 26, mine). Compiles lean/Chain.lean to a module in a temporary folder,
then runs lean/Deps.lean on it, which reads each proof term and lists the other theorems of mine it uses directly,
and lean/Hyps.lean, which lists the hypotheses in each theorem's statement (saved as lean/Hyps.log with --write).
Writes nothing in the repo except when run with --write, which saves lean/Deps.log. Needs toolchain
leanprover/lean4:v4.15.0. Usage: python3 -I lean_deps.py [--write]"""
import os, sys, shutil, subprocess, tempfile
HERE=os.path.dirname(os.path.abspath(__file__))
LEAN=os.path.expanduser('~/.elan/toolchains/leanprover--lean4---v4.15.0/bin/lean')
if not os.path.exists(LEAN): sys.exit("needs leanprover/lean4:v4.15.0 (elan)")
tmp=tempfile.mkdtemp(prefix='deps-')
try:
    for f in ('Chain.lean','Deps.lean','Hyps.lean'): shutil.copy(os.path.join(HERE,'lean',f),tmp)
    subprocess.run([LEAN,'--root=.','-o','Chain.olean','Chain.lean'],cwd=tmp,capture_output=True,timeout=1200,check=True)
    lib=subprocess.run([LEAN,'--print-libdir'],capture_output=True,text=True).stdout.strip()
    r=subprocess.run([LEAN,'Deps.lean'],cwd=tmp,capture_output=True,text=True,timeout=600,env=dict(os.environ,LEAN_PATH=tmp+':'+lib))
    out=r.stdout+r.stderr
    r2=subprocess.run([LEAN,'Hyps.lean'],cwd=tmp,capture_output=True,text=True,timeout=600,env=dict(os.environ,LEAN_PATH=tmp+':'+lib))
    hyps=r2.stdout+r2.stderr
finally: shutil.rmtree(tmp,True)
if '--write' in sys.argv:
    open(os.path.join(HERE,'lean','Deps.log'),'w').write(out)
    open(os.path.join(HERE,'lean','Hyps.log'),'w').write(hyps)
print(out,end='')
print(hyps,end='')
