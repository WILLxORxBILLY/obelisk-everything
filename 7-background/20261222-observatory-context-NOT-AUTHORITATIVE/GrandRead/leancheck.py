from inventory import *
import os
exe=P.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean'
root=P('../obl-final-20261220').resolve();logs=P('lean');logs.mkdir(exist_ok=True)
a=[]
for p in [root/'Kernel.lean']+sorted(x for x in root.glob('*.lean') if x.stem!='Kernel'):
 s=p.read_text()
 assert not re.search(r'(#eval|run_cmd|run_tac|sorry|admit|^axiom|^unsafe|^initialize|\bIO\.|^opaque)',s,re.M)
 args=['-o',str(logs/'Kernel.olean')] if p.stem=='Kernel' else []
 r=subprocess.run([exe,'-R',root,*args,p],env={**os.environ,'LEAN_PATH':str(logs.resolve())},stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=300)
 (logs/(p.stem+'.log')).write_bytes(r.stdout)
 a.append(dict(file=str(p),digest=sha(s),status=r.returncode,named=len(re.findall(r'(?m)^(?:theorem|lemma) ',s)),examples=len(re.findall(r'(?m)^example\b',s)),native=s.count('native_decide'),version='4.36.0'))
 print(p.stem,r.returncode,flush=True);P('lean.json').write_text(json.dumps(a,indent=1))
