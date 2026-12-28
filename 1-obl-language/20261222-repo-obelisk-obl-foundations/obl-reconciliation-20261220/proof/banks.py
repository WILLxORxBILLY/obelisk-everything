import reader as a,json,re,subprocess,os,collections
from pathlib import Path
D=Path(__file__).resolve().parent
root=D.parents[1]
old=root/'obl-settlement-20261220/bridge'
a.M=root/'BlindSpots62/models'
kernel=old/'Kernel.lean'
assert a.sha(kernel.read_bytes())==json.loads((old/'checked.json').read_bytes())['lib']['file_hash']
L=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
def run(args,s=None):
 p=subprocess.run([L,'-j','1','-DwarningAsError=true']+args,cwd=D,env=dict(os.environ,LEAN_PATH=str(D)),input=s,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 if p.returncode:print(p.stdout.decode()[:600]);raise ValueError(args)
 return p.stdout.decode()
(D/'Kernel.lean').write_bytes(kernel.read_bytes())
run(['-o','Kernel.olean','Kernel.lean'])
code=(D/'Local.lean').read_text().splitlines()
cards=[];c=collections.Counter();expected=0
for i in range(1,63):
 p=a.M/f'{i}.obl';b=p.read_bytes();prefix=(root/'Pass62/studies'/p.name).read_bytes()
 prev=json.loads((root/'Pass62/receipts'/f'{i}-studies.json').read_bytes())
 assert b.startswith(prefix.rstrip()) and a.sha(prefix)==prev['source']
 expected+=prev['checks']
 d,l=a.make(p.name,dict(sha256=a.sha(b),judgments=len(re.findall('^ *(?:prove|refute) ',b.decode(),re.M)),receipt=None))
 d['original']=prev
 for j in d['judgments']:
  j['leanLine']=len(code)+next(z for z,k in enumerate(l,1) if k.startswith('theorem j'+str(j['idx'])+' :'))
  c[j['op']]+=1
 code.extend(l);cards.append(d)
(D/'cards.json').write_text(json.dumps(cards,separators=(',',':')))
print(c,expected,flush=True)
t=[j['declaration'] for d in cards for j in d['judgments']]
assert len(set(t))==len(t)
f=D/'Studies.lean';f.write_text('\n'.join(code)+'\n')
res=run(['--stdin'],f.read_bytes()+''.join('#print axioms '+j+'\n' for j in t).encode())
(D/'check.log').write_text(res)
assert len(res.splitlines())==len(t) and all(j in line for j,line in zip(t,res.splitlines()))
summary=dict(lean=run(['--version']).strip(),operations=c,commands=len(t),prior=expected,supplements=len(t)-expected,axioms=collections.Counter(l.split("' ")[-1] for l in res.splitlines()),sources={p.name:a.sha(p.read_bytes()) for p in (f,D/'cards.json',D/'Kernel.lean',D/'reader.py',D/'Local.lean')})
(D/'results.json').write_text(json.dumps(summary,indent=1))
print(summary)
