"""Collect progress notes (role C) from Grand150/src, GrandRead/history and the saved session files that hold text in no reading pack.
Writes packs N-notes-*. usage: python3 -I notes_gap.py REPO SCRATCH"""
import re,sys,os,glob,json,csv,collections
import numpy as np
from multiprocessing import Pool
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from session_gap import sh,idx,msgs
R,S=sys.argv[1:3]; O='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'
if __name__=='__main__':
    with Pool(4) as P: K=np.unique(np.concatenate(P.map(idx,sorted(glob.glob(S+'/packs/*.txt')),chunksize=6)))
    tm={f"{r['number in Grand150']}.{r['segment']}.{r['line']}":(r['role'],r['time']) for r in csv.DictReader(open(S+'/message-times.tsv'),delimiter='\t')}
    tx=json.load(open(S+'/message-times.tsv.text.json')); rows=json.load(open(f'{R}/{O}Grand150/start.json'))['rows']; sid={str(x['i']):x['id'] for x in rows}
    cand={}
    for d in ('Grand150/src','GrandRead/history'):
        for f in glob.glob(f'{R}/{O}{d}/*'):
            lab=os.path.relpath(f,R)
            for k,r,b in msgs(open(f,encoding='utf8',errors='replace').read()):
                if r=='C' and not b.startswith('[withheld]') and len(b)>len(cand.get(k,('','',''))[2]): cand[k]=(lab,'C',b)
    for k,b in tx.items():
        if tm.get(k,('',''))[0]=='C' and b and not b.startswith('[metadata') and len(b)>len(cand.get(k,('','',''))[2]):
            n=k.split('.')[0]
            for d in ('4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions',O+'Pass62/sessions',O+'Observatory-01a289a3/sessions'):
                if n in sid and os.path.exists(f'{R}/{d}/{sid[n]}.js'): cand[k]=(f'{d}/{sid[n]}.js','C',b); break
    keep={}
    for k,(lab,r,b) in cand.items():
        h=sh(b)
        if len(h)<3: continue
        u=np.unique(h); i=np.searchsorted(K,u); i[i==len(K)]=0
        if (K[i]!=u).sum()>=0.5*len(u): keep[k]=(lab,r,b)
    print(len(cand),'progress notes;',len(keep),'with new text,',round(sum(len(v[2]) for v in keep.values())/1e6,2),'M characters')
    def order(k): return [int(x) if x.isdigit() else 0 for x in k.split('.')]
    by=collections.OrderedDict()
    for k in sorted(keep,key=order): by.setdefault(keep[k][0],[]).append(k)
    for p in glob.glob(S+'/packs/N-*.txt'): os.remove(p)
    LIM=480_000; n=0; buf=''; os.makedirs(S+'/notestxt',exist_ok=True); w=csv.writer(open(S+'/notestxt.tsv','w'),delimiter='\t'); w.writerow(['label','disk'])
    def flush():
        global n,buf
        if buf: open(f'{S}/packs/N-notes-{n:03d}.txt','w').write(buf); n+=1; buf=''
    for i,(lab,ks) in enumerate(by.items()):
        q=f'{S}/notestxt/{i}.txt'; open(q,'w').write('\n\n'.join(keep[k][2] for k in ks)); w.writerow([lab,q])
        body='\n\n'.join(f'[{k} | C | {tm.get(k,("","no time"))[1]}]\n{keep[k][2]}' for k in ks)
        parts=[body[j:j+LIM] for j in range(0,len(body),LIM)]
        for j,z in enumerate(parts):
            if len(buf)+len(z)>LIM*1.1: flush()
            buf+=f'\n\n=====FILE {lab} | archive-date n/a | part {j+1}/{len(parts)}\n{z}'
    flush(); print(n,'packs')
