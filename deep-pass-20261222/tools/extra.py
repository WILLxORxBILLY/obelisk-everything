"""Find text that exists only in PDFs, web pages, office files, JSON, tables or Lean comments, and not in the packs.
Keeps a passage when at least half of its 8-word runs appear nowhere in the packs. usage: python3 -I extra.py SCRATCH"""
import csv,re,sys,os,json,glob,html,zipfile,zlib,collections
import numpy as np
from multiprocessing import Pool
S=sys.argv[1]; csv.field_size_limit(10**9)
W=re.compile(r"[a-z0-9]+"); M=np.array([pow(1000003,j,2**64) for j in range(8)],dtype=np.uint64); C={}
def sh(t):
    w=W.findall(t.lower()); n=len(w)-7
    if n<1: return np.empty(0,np.uint64)
    a=np.empty(len(w),np.uint64)
    for i,x in enumerate(w):
        v=C.get(x)
        if v is None: v=C[x]=zlib.crc32(x.encode())*2654435761+1
        a[i]=v
    h=np.zeros(n,np.uint64)
    for j in range(8): h+=a[j:n+j]*M[j]
    return h[h%np.uint64(4)==0]
def idx(p): return np.unique(sh(open(p,encoding='utf8',errors='replace').read()))
def strs(o):
    st=[o]; out=[]
    while st:
        x=st.pop()
        if isinstance(x,str):
            if x.count(' ')>=11: out.append(x)
        elif isinstance(x,dict): st.extend(reversed(list(x.values())))
        elif isinstance(x,list): st.extend(reversed(x))
    return out
def pieces(r):
    l=r['label'].lower(); p=r['disk']; e=os.path.splitext(l)[1]
    if e=='.pdf':
        q=f"{S}/pdftxt/{r['sha'][:16]}.txt"
        return [(f'p.{i+1}',t) for i,t in enumerate(open(q,encoding='utf8',errors='replace').read().split('\f'))] if os.path.exists(q) else []
    if e in('.docx','.xlsx'):
        z=zipfile.ZipFile(p); return [(n,re.sub(r'<[^>]+>',' ',re.sub(r'</w:p>|</si>','\n',z.read(n).decode('utf8','replace')))) for n in z.namelist() if n.endswith(('document.xml','sharedStrings.xml'))]
    t=open(p,encoding='utf8',errors='replace').read()
    if e=='.html':
        t=re.sub(r'(?is)<(script|style|svg)\b.*?</\1>',' ',t); t=html.unescape(re.sub(r'(?s)<(?:p|div|li|h\d|tr|br|section|td|pre)\b[^>]*>','\n\n',t)); t=re.sub(r'(?s)<[^>]+>',' ',t)
        return [(f'block {i+1}',b) for i,b in enumerate(re.split(r'\n\s*\n',t))]
    if e=='.json':
        try: return [(f'text {i+1}',s) for i,s in enumerate(strs(json.loads(t)))]
        except Exception: return []
    if e=='.jsonl':
        o=[]
        for n,x in enumerate(t.split('\n'),1):
            try: o+=[(f'L{n}',s) for s in strs(json.loads(x))]
            except Exception: pass
        return o
    if e in('.csv','.tsv'):
        o=[]
        try:
            for n,x in enumerate(csv.reader(t.split('\n'),delimiter='\t' if e=='.tsv' else ','),1): o+=[(f'row {n}',c) for c in x if c.count(' ')>=11]
        except Exception: pass
        return o
    if e=='.lean': return [(f'L{t.count(chr(10),0,m.start())+1}',m[1]) for m in re.finditer(r'(?s)/-[-!](.*?)-/',t) if m[1].count(' ')>=11]
    return []
def work(r):
    K=np.load(f'{S}/corpus.npy',mmap_mode='r'); keep=[]; seen=set()
    try: ps=pieces(r)
    except Exception as x: return r['label'],repr(x)[:80],0,[]
    tot=0
    for loc,t in ps:
        t=t.strip(); 
        if len(t)<60: continue
        tot+=len(t); h=sh(t)
        if len(h)<3: continue
        u=np.unique(h); i=np.searchsorted(K,u); i[i==len(K)]=0; new=u[K[i]!=u]
        if len(new)>=0.5*len(u):
            f=[int(x) for x in new]
            if sum(x in seen for x in f)>0.5*len(f): continue
            seen.update(f); keep.append((loc,t[:60000],f))
    return r['label'],'',tot,keep
if __name__=='__main__':
    G='/home/user/obelisk-everything/7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src'
    fs=glob.glob(S+'/packs.before-repack/*.txt')+glob.glob(G+'/*')
    with Pool(4) as P: K=np.unique(np.concatenate(P.map(idx,fs,chunksize=8)))
    np.save(S+'/corpus.npy',K); print('corpus runs',len(K),flush=True)
    rows=[r for r in csv.DictReader(open(S+'/uniq.tsv',newline=''),delimiter='\t') if os.path.splitext(r['label'].lower())[1] in('.pdf','.docx','.xlsx','.html','.json','.jsonl','.csv','.tsv','.lean') and int(r['size'])<80e6 and not re.search(r'node_modules|package-lock|sha256',r['label'].lower())]
    A=['1','5','3','2','4','7','6']; rows.sort(key=lambda r:(A.index(r['label'][0]),r['label'])); rk={r['label']:i for i,r in enumerate(rows)}
    res=[]
    with Pool(4) as P:
        for x in P.imap_unordered(work,sorted(rows,key=lambda r:-int(r['size'])),chunksize=4): res.append(x)
    res.sort(key=lambda x:rk[x[0]]); seen=set(); st=collections.defaultdict(lambda:[0,0,0,0]); o=open(S+'/extra.txt','w'); err=[]
    d={r['label']:r['date'] for r in rows}
    for l,e,tot,keep in res:
        k=(l[0],os.path.splitext(l.lower())[1]); st[k][0]+=1; st[k][1]+=tot
        if e: err.append((l,e))
        out=[]
        for loc,t,f in keep:
            if sum(x in seen for x in f)>0.5*len(f): continue
            seen.update(f); out.append(f'[{loc}] {t}')
        if out:
            b='\n\n'.join(out); st[k][2]+=1; st[k][3]+=len(b); o.write(f'\n\n=====FILE {l} | archive-date {d[l] or "n/a"} | part 1/1\n{b}')
    for k,v in sorted(st.items()): print(k,'files',v[0],'text',round(v[1]/1e6,1),'M | files with new text',v[2],'new',round(v[3]/1e6,2),'M')
    print('total new',sum(v[3] for v in st.values())/1e6,'M; errors',len(err),err[:5])
