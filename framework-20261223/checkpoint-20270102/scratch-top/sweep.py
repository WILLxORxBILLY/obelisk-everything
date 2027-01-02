import os, re, subprocess, sys, json, time
S='/tmp/claude-0/s/264500764425/scratchpad'; REPO='/home/user/obelisk-everything'
LEAN=S+'/lean436/lean-4.36.0-linux/bin/lean'
base=subprocess.run(['bash','-c',f'cd {S}/v6root && PATH={S}/lean436/lean-4.36.0-linux/bin:$PATH lake env printenv LEAN_PATH'],capture_output=True,text=True).stdout.strip()
files=[l.strip() for l in open(S+'/study_lean.txt') if l.strip()]
bydir={}
for f in files: bydir.setdefault(os.path.dirname(f),[]).append(f)
results={}
for d,fs in bydir.items():
    out=S+'/sweep_out/'+d.replace('/','_'); os.makedirs(out,exist_ok=True)
    src=S+'/sweep_src/'+d.replace('/','_')
    subprocess.run(['rm','-rf',src]); subprocess.run(['mkdir','-p',src])
    for f in fs:
        os.makedirs(os.path.dirname(src+'/'+os.path.relpath(f,d)),exist_ok=True)
        subprocess.run(['cp',REPO+'/'+f,src+'/'+os.path.relpath(f,d)])
    mods={}
    for f in fs:
        rel=os.path.relpath(f,d); mod=rel[:-5].replace('/','.')
        mods[mod]=f
    deps={m:[i for i in re.findall(r'^import\s+(\S+)',open(REPO+'/'+f).read(),re.M) if i in mods] for m,f in mods.items()}
    done=set(); order=[]
    def visit(m,stack=()):
        if m in done or m in stack: return
        for x in deps[m]: visit(x,stack+(m,))
        done.add(m); order.append(m)
    for m in mods: visit(m)
    for m in order:
        f=mods[m]; ol=out+'/'+m.replace('.','/')+'.olean'; os.makedirs(os.path.dirname(ol),exist_ok=True)
        if any(results.get(mods[x],('',))[0]!='ok' for x in deps[m]):
            results[f]=('dep_failed',''); continue
        t=time.time()
        try:
            p=subprocess.run([LEAN,'-R',src,'-o',ol,src+'/'+os.path.relpath(f,d)],cwd=src,capture_output=True,text=True,timeout=900,env=dict(os.environ,LEAN_PATH=base+':'+out))
            txt=p.stdout+p.stderr
            err=[l for l in txt.splitlines() if ': error' in l or 'error:' in l]
            sorry='declaration uses' in txt and 'sorry' in txt
            if p.returncode==0 and not err: results[f]=('ok_sorry' if sorry else 'ok','')
            else:
                first=err[0] if err else txt[:200]
                results[f]=('fail',first[:220])
        except subprocess.TimeoutExpired:
            results[f]=('timeout','')
        print(results[f][0], f, round(time.time()-t,1), flush=True)
json.dump(results,open(S+'/sweep_results.json','w'),indent=0)
from collections import Counter
print(Counter(v[0] for v in results.values()))
