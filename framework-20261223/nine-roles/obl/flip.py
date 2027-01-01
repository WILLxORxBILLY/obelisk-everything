"""Runs a .obl file, then each judgment flipped alone; each flip must be refused. python3 flip.py <obelisk-lang> <file>"""
import sys,subprocess,tempfile,os,re
from concurrent.futures import ThreadPoolExecutor
bin_,f=sys.argv[1:3]; L=open(f).read().split('\n'); J=[i for i,l in enumerate(L) if re.match(r'(prove|refute) ',l)]
def run(text):
    with tempfile.NamedTemporaryFile('w',suffix='.obl',delete=False) as t: t.write(text)
    r=subprocess.run([bin_,'run',t.name],capture_output=True,text=True); os.unlink(t.name); return r.returncode==0 and '"all_satisfied":true' in r.stdout,r
ok,r=run('\n'.join(L))
if not ok: print(r.stdout[-1500:],r.stderr[-1500:])
def flip(i):
    M=L[:]; l=M[i]; M[i]=('refute'+l[5:]) if l.startswith('prove') else ('prove'+l[6:]); good,r=run('\n'.join(M)); return (not good) and '"all_satisfied":false' in r.stdout
with ThreadPoolExecutor(4) as ex: F=list(ex.map(flip,J))
print(os.path.basename(f),'judgments',len(J),'all satisfied',ok,'; flipped alone and refused',sum(F)); sys.exit(0 if ok and all(F) else 1)
