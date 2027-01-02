"""Original-engine compatibility pass. Split models, associate variadic word products."""
import os,subprocess,base64,gzip,hashlib,json,re
from pathlib import Path
D=Path(os.environ['OUT']);D.mkdir(exist_ok=True,parents=True)
base='1f86809486d83a35fc0c2828353fcb285ba6edd9:new/joint-acquisition-frontier/core-concordance-v1/'
def get(p):return subprocess.check_output(['git','show',base+p])
def sha(b):return hashlib.sha256(b).hexdigest()
def fold(m):
    expr=m.group(1)
    args=[];start=0;depth=0
    for j,c in enumerate(expr+','):
        if c==',' and not depth:args.append(expr[start:j]);start=j+1
        depth+=int(c=='(')-int(c==')')
    if len(args)<=3:return m.group()
    z=args[0]
    for other in args[1:]:z='enact('+z+','+other+')'
    return z
def load(name):
    blob=get(name+'.obl.gz.b64')
    b=gzip.decompress(base64.b64decode(blob));manifest=get('STATE-GEOMETRY-SHA256.txt').decode()
    for ext,data in [('.obl',b),('.obl.gz.b64',blob)]:assert sha(data)+'  '+name+ext in manifest
    return b
def replay():
 R=[]
 for name in ['StateGeometry','LocalGeometry']:
    b=load(name)
    for k,s in enumerate(re.split('(?m)(?=^model )',b.decode())[1:]):
        f=D/(name+str(k)+'.obl')
        z=re.sub('(?m)(?<= = )enact\\((.*)\\)$',fold,s)
        f.write_text(z)
        p=subprocess.run([os.environ['OBL'],'run',f],capture_output=True)
        assert p.returncode==0,p.stderr[-300:]
        j=json.loads(p.stdout)['payload']['result']
        assert j['all_satisfied']
        n=len(j['judgments'])
        assert n==len(re.findall('(?m)^(?:prove|refute) ',s))
        print(name,k,n)
        R.append([name,k,n,sha(b),sha(f.read_bytes()),sha(p.stdout)])
 assert sum(r[2] for r in R)==2426
 (D/'port.json').write_text(json.dumps(R,indent=1)+'\n')
if __name__=='__main__':replay()
