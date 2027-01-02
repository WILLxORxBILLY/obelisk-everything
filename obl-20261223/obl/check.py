#!/usr/bin/env python3
"""Agent-written, 2026-12-25. Rebuild the .obl compiler from this repo and check everything in obl-20261223.

    python3 -I obl-20261223/obl/check.py            everything
    python3 -I obl-20261223/obl/check.py --no-lean  without Lean
    python3 -I obl-20261223/obl/check.py --live     also run the things in running/ (a minute more)
    python3 -I obl-20261223/obl/check.py --write    also write new receipts and certificates to obl/checked

Needs: cargo (it gets serde_json and sha2 from crates.io) and, for the Lean part, `lean` 4.36.0 on the PATH.
It works in a temporary folder, or in the folder named by WORK. It changes no collected file.
Files run one after another by number. Add a program as NN-Name.obl and it is picked up.
"""
import glob,json,os,re,shutil,subprocess,sys,tempfile,time
from concurrent.futures import ThreadPoolExecutor,wait,FIRST_COMPLETED
HERE=os.path.dirname(os.path.abspath(__file__)); BASE=os.path.dirname(HERE); ROOT=os.path.dirname(BASE)
W=os.environ.get('WORK') or tempfile.mkdtemp(prefix='obl-check-'); os.makedirs(W,exist_ok=True)
WRITE='--write' in sys.argv; NOLEAN='--no-lean' in sys.argv; bad=[]; t0=time.time()
def say(ok,msg):
    print(('ok    ' if ok else 'FAIL  ')+msg,flush=True)
    if not ok: bad.append(msg)
def find(tail,inside):
    """The collection has been sorted before and may be sorted again. So look for the folder by its name."""
    for r,ds,_ in os.walk(ROOT):
        ds[:]=[d for d in ds if d not in ('.git','node_modules','target')]
        if r.endswith(tail) and os.path.exists(f'{r}/{inside}'): return r
    sys.exit('not found in this repo: '+tail)
def sh(cmd,**k): return subprocess.run(cmd,capture_output=True,text=True,**k)

# 1. the compiler
F=find('fundamental-9d56c052','rust/src/engine.rs'); P=W+'/w/fundamental'; C=W+'/obelisk-v8/rust/crates/obelisk-core'
for d in ('rust','examples','lean'): shutil.copytree(f'{F}/{d}',f'{P}/{d}',dirs_exist_ok=True)
shutil.copytree(HERE+'/obelisk-core-stand-in',C,dirs_exist_ok=True)
env=dict(os.environ,CARGO_TARGET_DIR=W+'/target'); r=sh(['cargo','build'],cwd=P+'/rust',env=env); B=W+'/target/debug/obelisk-lang'
say(r.returncode==0,'compiler built from the collection, with the stand-in for obelisk-core')
if r.returncode: sys.exit(r.stderr[-1500:])
res=lambda s:json.loads(s)['payload']['result']
same=0; ex=sorted(glob.glob(P+'/examples/*.obl'))
for e in ex:
    a=json.loads(sh([B,'run',e]).stdout)['payload']; b=json.load(open(f"{F}/certs/{os.path.basename(e)[:-4]}.receipt.json"))['payload']; b['result'].pop('lean_kernel',None); same+=a==b
say(same==len(ex)==5,f'its five example programs give the results saved in the collection: {same} of {len(ex)}')
say(sh([B,'dict']).stdout==open(F+'/certs/dictionary.receipt.json').read(),'its dictionary receipt is the saved one, byte for byte')

# 2. the programs, and every claim turned round
num=lambda p:int(re.match(r'\d+',os.path.basename(p)).group()); progs=sorted(glob.glob(HERE+'/[0-9]*.obl'),key=num); claims=0; rec={}
for p in progs:
    n=os.path.basename(p)[:-4]; r=sh([B,'run',p]); ok=r.returncode==0
    if ok: rec[n]=r.stdout; claims+=len(res(r.stdout)['judgments'])
    old=f'{HERE}/checked/{n}.receipt.json'; fresh=ok and os.path.exists(old) and open(old).read()==r.stdout
    if WRITE and ok: open(old,'w').write(r.stdout); fresh=True
    if not(ok and fresh): say(False,f'{n}: '+(r.stderr.strip()[:200] if not ok else 'the saved receipt is old. Run with --write'))
say(len(rec)==len(progs),f'{len(rec)} of {len(progs)} programs accepted, {claims} claims')
def turned(a):
    p,i=a; L=open(p).read().split('\n'); m=re.match(r'(prove|refute) (.*)',L[i]); L[i]=('refute ' if m[1]=='prove' else 'prove ')+m[2]
    q=f'{W}/turned-{num(p)}-{i}.obl'; open(q,'w').write('\n'.join(L)); c=sh([B,'run',q]).returncode; os.remove(q); return c!=0
todo=[(p,i) for p in progs for i,l in enumerate(open(p).read().split('\n')) if re.match(r'(prove|refute) ',l)]
with ThreadPoolExecutor(4) as x: refused=sum(x.map(turned,todo))
say(refused==len(todo)==claims,f'each claim turned round is refused: {refused} of {len(todo)}')
# a `force` claim about a record value that never occurs tests nothing, unless it says "infeasible" on purpose
empty=[(n,j['goal']) for n,s in rec.items() for j in res(s)['judgments'] if j['head']=='force' and 'infeasible' in json.dumps(j['evidence'])]
say(len(empty)<=1,f'claims about a record value that never occurs: {len(empty)} (the one in 4-Force is on purpose)')

L_=sorted(glob.glob(BASE+'/running/sessions/*/*.obl')); say(all(sh([B,'run',p]).returncode==0 for p in L_),f'states left by AI sessions: {len(L_)}, all claims about them hold')
# 3. the plain-code checks
def script(p):
    a=[sys.executable,'-I',p]+([B] if os.path.basename(p) in('all_pairs.py','all_orders.py','contact_mutation_checks.py','reading_mutation_checks.py','realify_checks.py') else []); r=sh(a,cwd=os.path.dirname(p)); log=p[:-3]+'.log'
    good=r.returncode==0 and not re.search(r'\bFalse\b|\bFAIL\b(?!:? 0)|Traceback',re.sub(r'line across ever: False|\d+: False(?=[,}])','',r.stdout))
    return os.path.basename(p),good,(not os.path.exists(log)) or open(log).read()==r.stdout
S=glob.glob(HERE+'/*_checks.py')+[HERE+'/all_pairs.py',HERE+'/all_orders.py']+[p for p in glob.glob(BASE+'/checks/*_checks.py')]
with ThreadPoolExecutor(4) as x: R=list(x.map(script,S))
for n,g,l in R:
    if not(g and l): say(False,f'{n}: '+('failed' if not g else 'output differs from its log'))
say(all(g and l for _,g,l in R),f'{len(R)} plain-code check scripts')
# the generators of the contact programs reproduce them byte for byte (so a hand-edited program, with claims dropped, is caught)
for g_,o_ in (('emit_obl.py','55-Contact.obl'),('emit_square.py','56-Square.obl'),('emit_reading.py','57-Reading.obl'),('emit_realreading.py','58-RealReading.obl')):
    r=sh([sys.executable,'-I',os.path.join(BASE,'contact',g_)],cwd=os.path.join(BASE,'contact'))
    say(r.returncode==0 and r.stdout==open(os.path.join(HERE,o_)).read(),f'contact/{g_} writes obl/{o_} byte for byte')

# 4. Lean
def lean(args,cwd,path=''): return sh(['lean']+args,cwd=cwd,env=dict(os.environ,LEAN_PATH=path))
if NOLEAN: print('skip  Lean, as asked')
elif not shutil.which('lean'): say(False,'`lean` is not on the PATH. Get Lean 4.36.0 (leanprover/lean4:v4.36.0), or use --no-lean')
else:
    v=sh(['lean','--version']).stdout; say('4.36.0' in v,'Lean version '+v.strip()[:40])
    idx={}
    for r_,ds,fs in os.walk(ROOT):
        ds[:]=[d for d in ds if d not in ('.git','node_modules')]
        for f in fs:
            m=f.endswith('.lean') and re.search(r'core/((?:Obelisk|ObeliskV6)/.*)\.lean$',os.path.join(r_,f))
            if m: idx.setdefault(m[1].replace('/','.'),[]).append(os.path.join(r_,f))
    imp=lambda p:re.findall(r'^import (\S+)',open(p,errors='ignore').read(),re.M); need={}; q=['ForceDictionary']
    while q:
        m=q.pop()
        if m in need: continue
        own=f'{P}/lean/{m}.lean'; need[m]=own if os.path.exists(own) else sorted(idx[m],key=lambda x:('obelisk-v7' not in x,len(x),x))[0]; q+=imp(need[m])
    T,O=W+'/tree',W+'/olean'
    def comp(m):
        s,o=(f"{d}/{m.replace('.','/')}.{e}" for d,e in((T,'lean'),(O,'olean')))
        for f in(s,o): os.makedirs(os.path.dirname(f),exist_ok=True)
        shutil.copyfile(need[m],s); return m,lean(['-o',o,s],T,O)
    done=set(); run={}; err=None
    with ThreadPoolExecutor(4) as x:
        while len(done)<len(need) and not err:
            for m in need:
                if m not in done and m not in run.values() and all(i in done for i in imp(need[m])): run[x.submit(comp,m)]=m
            for f in wait(run,return_when=FIRST_COMPLETED)[0]:
                m,r=f.result(); del run[f]; done.add(m)
                if r.returncode: err=m+': '+(r.stdout+r.stderr)[:300]
    say(not err,f'{len(done)} Lean files of the collection built'+(' '+err if err else ''))
    # proofs of the record that the programs lean on, as they were written
    def was(t):
        d,f=t; d=find(d,f); shutil.copyfile(f'{d}/{f}',f'{W}/{f}'); r=lean(['-DwarningAsError=true',f'{W}/{f}'],W); return f,r.returncode==0 and 'sorryAx' not in r.stdout,len(re.findall('Quot|propext|does not depend',r.stdout))
    with ThreadPoolExecutor(4) as x: O_=list(x.map(was,[('obl-reconciliation-20261220/proof','Release.lean'),('obl-final-20261220','Conservation.lean'),('obl-a1-a2-derivation','Boundary.lean'),('concord-29159','Exact.lean')]))
    say(all(g for _,g,_ in O_),'earlier proofs that the programs lean on: '+', '.join(f for f,g,_ in O_ if g))
    big=['-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
    def cert(p):
        n=os.path.basename(p)[:-4]; f=f'{W}/{n}.cert.lean'; sh([B,'certify',p,f],env=dict(os.environ,LEAN_PATH=O))
        t=re.sub(r'^import StandardComplexity\n','',open(f).read(),flags=re.M); open(f,'w').write(t); r=lean(big+[f],W,O); k=f'{HERE}/checked/{n}.cert.lean'
        if WRITE: open(k,'w').write(t)
        return n,r.returncode==0 and 'sorryAx' not in r.stdout,len(re.findall('axioms',r.stdout)),os.path.exists(k) and open(k).read()==t
    with ThreadPoolExecutor(4) as x: own_=x.submit(lean,[BASE+'/checks/Obl.lean'],BASE+'/checks'); ask_=[(n,x.submit(lean,[BASE+f'/checks/{n}.lean'],BASE+'/checks')) for n in('Ask','Stop','Network','Ring','Done','Keep','Amounts','TwoSides','Meeting','Three','Port','Groups','GroupsAll','Axes','Wiring','WiringAll','LeastLink','MixedFrames','AxisCount','Pairing','Futures','Ports','Counts','Distance','RecordTurn','Arrangements','Law','Order','Next','Halves','ManySides','GroupRun','Unlink','SpentLines','Links','PortRing','Fields','Least','ManyQuestions','Contact','Square','RealTurns','SparePair')]; K=list(x.map(cert,progs)); o=own_.result()
    for n,g,c,k in K:
        if not(g and k): say(False,f'{n}: '+('Lean refuses the certificate' if not g else 'the saved certificate is old. Run with --write'))
    say(all(g and k for _,g,_,k in K),f'Lean accepts {sum(g for _,g,_,_ in K)} of {len(K)} certificates, {sum(c for _,_,c,_ in K)} theorems, no gaps')
    say(o.returncode==0 and o.stdout==open(BASE+'/checks/Obl.log').read() and 'sorryAx' not in o.stdout,f"checks/Obl.lean: {len(re.findall('axioms',o.stdout))} theorems, same as its log")
    for n_,f_ in ask_:
        a_=f_.result(); say(a_.returncode==0 and a_.stdout==open(BASE+f'/checks/{n_}.log').read() and 'sorryAx' not in a_.stdout,f"checks/{n_}.lean: {len(re.findall('axioms',a_.stdout))} theorems, same as its log")
# 5. the things that run, if asked
if '--live' in sys.argv:
    for n_,*a_ in(('live','4'),('stop','16','3')):
        r=sh([sys.executable,'-I',BASE+f'/running/{n_}.py',B,*a_]); say(r.returncode==0 and 'ALL GOOD' in r.stdout,f'running/{n_}.py'+('' if r.returncode==0 else ': '+(r.stdout+r.stderr)[-400:]))
print(f'\n{"ALL GOOD" if not bad else str(len(bad))+" PROBLEM(S)"} in {time.time()-t0:.0f} s. Compiler: {B}'); sys.exit(bool(bad))
