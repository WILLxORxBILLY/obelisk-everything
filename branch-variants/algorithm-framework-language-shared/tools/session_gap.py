"""Find request (U) and answer (A) text in GrandRead/history/<n> and in the saved session files (.js) that is in no reading pack.
A message counts as missing when at least half of its 8-word runs appear in no pack. Writes packs M-gap-*.
usage: python3 -I session_gap.py REPO SCRATCH"""
import re,sys,os,glob,json,csv,zlib,collections
import numpy as np
from multiprocessing import Pool
R,S=sys.argv[1:3]; O='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'
W=re.compile(r"[a-z0-9]+"); MU=np.array([pow(1000003,j,2**64) for j in range(8)],dtype=np.uint64); C={}
def sh(t):
    w=W.findall(t.lower()); n=len(w)-7
    if n<1: return np.empty(0,np.uint64)
    a=np.empty(len(w),np.uint64)
    for i,x in enumerate(w):
        v=C.get(x)
        if v is None: v=C[x]=zlib.crc32(x.encode())*2654435761+1
        a[i]=v
    h=np.zeros(n,np.uint64)
    for j in range(8): h+=a[j:n+j]*MU[j]
    return h
def idx(p): return np.unique(sh(open(p,encoding='utf8',errors='replace').read()))
def msgs(t):
    m=list(re.finditer(r'(?m)^(\d+) (\S+) ([A-Z]) ',t))
    return [(x[2],x[3],t[x.end():m[i+1].start() if i+1<len(m) else len(t)].strip()) for i,x in enumerate(m)]
if __name__=='__main__':
    with Pool(4) as P: K=np.unique(np.concatenate(P.map(idx,sorted(glob.glob(S+'/packs/*.txt')),chunksize=6)))
    tm={f"{r['number in Grand150']}.{r['segment']}.{r['line']}":r['time'] for r in csv.DictReader(open(S+'/message-times.tsv'),delimiter='\t')}
    def missing(t):
        h=sh(t)
        if len(h)<3: return False
        u=np.unique(h); i=np.searchsorted(K,u); i[i==len(K)]=0
        return (K[i]!=u).sum()>=0.5*len(u)
    found=collections.OrderedDict(); st=collections.Counter(); per=collections.Counter()
    for f in sorted(glob.glob(f'{R}/{O}GrandRead/history/*'),key=lambda p:(not os.path.basename(p).isdigit(),int(os.path.basename(p)) if os.path.basename(p).isdigit() else 0,p)):
        lab=os.path.relpath(f,R)
        for k,r,b in msgs(open(f,encoding='utf8',errors='replace').read()):
            if r in 'UA' and not b.startswith('[withheld]') and k not in found and missing(b):
                found[k]=(lab,r,b); st[r]+=len(b); per[lab]+=len(b)
    tx=json.load(open(S+'/message-times.tsv.text.json')); rows=json.load(open(f'{R}/{O}Grand150/start.json'))['rows']; sid={str(x['i']):x['id'] for x in rows}
    for k,b in tx.items():
        n=k.split('.')[0]
        if k in found or n not in sid or not b or b.startswith('[metadata'): continue
        for d in ('4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions',O+'Pass62/sessions',O+'Observatory-01a289a3/sessions'):
            if os.path.exists(f'{R}/{d}/{sid[n]}.js'): lab=f'{d}/{sid[n]}.js'; break
        role=None
        for d in ('src','history'):
            pass
        if missing(b):
            found[k]=(lab,'?',b); st['js']+=len(b); per[lab]+=len(b)
    print({k:round(v/1e3) for k,v in st.items()},'KB in',len(found),'messages')
    for l,v in per.most_common(16): print(round(v/1e3),'KB',l[-70:])
    json.dump(found,open(S+'/gap.json','w'))
