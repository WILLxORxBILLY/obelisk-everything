import re,subprocess,sys,os,json
from concurrent.futures import ThreadPoolExecutor
S='/tmp/claude-0/s/264500764425/scratchpad'; LEAN=S+'/lean/lean-4.15.0-linux/bin/lean'
CK='/home/user/obelisk-everything/framework-20261223/checks'; K=S+'/kern'
T=int(os.environ.get('KT','240'))
def blocks(lines):
    out=[];i=0
    while i<len(lines):
        if lines[i].startswith('#eval'):
            j=i+1
            while j<len(lines) and lines[j].strip() and lines[j][0] in ' \t)]': j+=1
            out.append((i,j)); i=j
        else: i+=1
    return out
def run(path,timeout):
    try:
        p=subprocess.run([LEAN,path],cwd=K,capture_output=True,text=True,timeout=timeout)
        return p.returncode,p.stdout+p.stderr
    except subprocess.TimeoutExpired: return -9,'TIMEOUT'
jobs=[];meta={}
for name in sys.argv[1:]:
    src=open(f'{CK}/{name}.lean').read().split('\n'); bl=blocks(src)
    cap=list(src)
    for k,(i,j) in reversed(list(enumerate(bl))): cap.insert(i,f'#eval "@@{k}"')
    open(f'{K}/{name}_cap.lean','w').write('\n'.join(cap))
    rc,out=run(f'{K}/{name}_cap.lean',1500)
    vals={};cur=None;buf=[]
    for l in out.split('\n'):
        m=re.fullmatch(r'"@@(\d+)"',l.strip())
        if m:
            if cur is not None: vals[cur]='\n'.join(buf).strip()
            cur=int(m.group(1));buf=[];continue
        if re.match(r'^\S+\.lean:\d+:\d+: ',l) or l.startswith('note:'): continue
        buf.append(l)
    if cur is not None: vals[cur]='\n'.join(buf).strip()
    noeval=[l for n,l in enumerate(src) if not any(i<=n<j for i,j in bl)]
    for k,(i,j) in enumerate(bl):
        body='\n'.join([src[i][5:]]+src[i+1:j])
        v=vals.get(k,'')
        thm=f'def {name.lower()}_val_{k} :=\n  {body}\n\ntheorem {name.lower()}_eval_{k} : {name.lower()}_val_{k} = ({v}) := by decide +kernel'
        meta[(name,k)]=dict(line=i+1,value=v,thm=thm)
        if not v or re.search(r'\d\.\d',v): meta[(name,k)]['result']='skip: float or no value'; continue
        # environment: everything before the eval, evals removed
        pre=[l for n,l in enumerate(src[:i]) if not any(a<=n<b for a,b in bl)]
        path=f'{K}/{name}_k{k}.lean'; open(path,'w').write('\n'.join(pre)+'\n'+thm+'\n')
        jobs.append((name,k,path))
def go(job):
    name,k,path=job; rc,out=run(path,T)
    err=[l for l in out.split('\n') if ': error' in l]
    return name,k,('ok' if rc==0 and not err else ('timeout' if rc==-9 else 'fail: '+(err[0][err[0].find('error'):][:140] if err else out[:140])))
with ThreadPoolExecutor(int(os.environ.get('KJ','4'))) as ex:
    for name,k,r in ex.map(go,jobs):
        meta[(name,k)]['result']=r; print(name,k,r,flush=True)
json.dump({f'{a}:{b}':v for (a,b),v in meta.items()},open(f'{K}/results_{"_".join(sys.argv[1:])}.json','w'),indent=1)
