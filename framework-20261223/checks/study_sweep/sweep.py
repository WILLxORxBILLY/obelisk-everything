"""Compile the cited studies' Lean files against the built v6 corpus, resolving imports to
sibling files first, then to the nearest file anywhere in the collection whose path gives
the module name. Every compile uses Lean 4.36.0 and Mathlib v4.36.0 (the corpus's own pins)."""
import os, re, subprocess, json, time, glob
from collections import Counter
import sys
S=sys.argv[1]; REPO=sys.argv[2]   # WORK (after build_v6core.sh and build_v6root.sh), and the repo
LEAN=S+'/lean-4.36.0-linux/bin/lean'
base=subprocess.run(['bash','-c',f'cd {S}/v6root && PATH={S}/lean-4.36.0-linux/bin:$PATH lake env printenv LEAN_PATH'],capture_output=True,text=True).stdout.strip()
built=set()
for p in glob.glob(S+'/v6root/.lake/build/lib/lean/**/*.olean',recursive=True):
    built.add(os.path.relpath(p,S+'/v6root/.lake/build/lib/lean')[:-6].replace('/','.'))
EXT=('Mathlib','Std','Lean','Init','Batteries','Aesop','Qq','Plausible','ProofWidgets','LeanSearchClient','ImportGraph')
def external(m): return m in built or m.split('.')[0] in EXT
allfiles=[l for l in subprocess.run(['git','-C',REPO,'ls-files','*.lean'],capture_output=True,text=True).stdout.split('\n') if l and ('3-studies/' in l or '1-obl-language/' in l)]
OUT=S+'/sweep4_out'; SRC=S+'/sweep4_src'; os.makedirs(OUT,exist_ok=True)
status={}   # file -> (state, note)
modfile={}  # module name in OUT -> file
log=open(S+'/sweep4.log','w')
def candidates(m, near):
    rel=m.replace('.','/')+'.lean'
    cs=[f for f in allfiles if f.endswith('/'+rel)]
    def score(f):
        a=near.split('/'); b=f.split('/'); k=0
        while k<min(len(a),len(b)) and a[k]==b[k]: k+=1
        return -k
    return sorted(cs,key=score), rel
def compile_file(f, mod, depth=0):
    if f in status: return status[f][0] in ('ok','ok_sorry')
    if depth>12: status[f]=('fail','import depth'); return False
    status[f]=('working','')
    if not os.path.exists(REPO+'/'+f):
        txt=subprocess.run(['git','-C',REPO,'show','HEAD:'+f],capture_output=True,text=True).stdout
    else: txt=open(REPO+'/'+f).read()
    ims=re.findall(r'^import\s+(\S+)',txt,re.M)
    for m in ims:
        if external(m) or m in modfile: continue
        cs,rel=candidates(m,f)
        ok=False
        for c in cs[:3]:
            if compile_file(c,m,depth+1): ok=True; break
        if not ok:
            status[f]=('unresolved',m); return False
    root=SRC+'/'+mod.replace('.','_'); os.makedirs(root,exist_ok=True)
    rel=mod.replace('.','/')+'.lean'; os.makedirs(os.path.dirname(root+'/'+rel) or root,exist_ok=True)
    open(root+'/'+rel,'w').write(txt)
    ol=OUT+'/'+mod.replace('.','/')+'.olean'; os.makedirs(os.path.dirname(ol),exist_ok=True)
    t=time.time()
    try:
        p=subprocess.run([LEAN,'-R',root,'-o',ol,root+'/'+rel],cwd=root,capture_output=True,text=True,timeout=1200,env=dict(os.environ,LEAN_PATH=base+':'+OUT))
        out=p.stdout+p.stderr
        err=[l for l in out.splitlines() if 'error' in l]
        if p.returncode==0 and not err:
            status[f]=('ok_sorry' if "declaration uses 'sorry'" in out else 'ok',''); modfile[mod]=f
        else: status[f]=('fail',(err[0] if err else out[:200])[:300])
    except subprocess.TimeoutExpired: status[f]=('timeout','')
    print(status[f][0],mod,f,round(time.time()-t,1),file=log,flush=True)
    return status[f][0] in ('ok','ok_sorry')
targets=[l.strip() for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'targets.txt')) if l.strip()]
final={}
_OUT0,_SRC0=OUT,SRC
for f in targets:
    d0=os.path.dirname(f).replace('/','_')
    if globals().get('_cur')!=d0:
        _cur=d0; status.clear(); modfile.clear()
        OUT=_OUT0+'/'+d0; SRC=_SRC0+'/'+d0; os.makedirs(OUT,exist_ok=True)
    d=os.path.dirname(f); mod=os.path.basename(f)[:-5]
    # a file's own module name: path relative to its study folder
    sub=os.path.relpath(f,[x for x in [d] ][0])
    compile_file(f, mod if '/' not in os.path.relpath(f,d) else os.path.relpath(f,d)[:-5].replace('/','.'))
    final[f]=status[f]
json.dump(final,open(S+'/sweep4_results.json','w'),indent=0)
c=Counter(v[0] for k,v in final.items())
print('targets:',dict(c)); print('all compiled incl. dependencies:',dict(Counter(v[0] for v in status.values())))
