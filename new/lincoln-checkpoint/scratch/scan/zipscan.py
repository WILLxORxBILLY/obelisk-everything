import zipfile, io, re, os, sys, glob, bisect, hashlib
from multiprocessing import Pool
ROOT='/home/user/obelisk-everything'
PAT=re.compile(rb'(?i)(three (fermion |particle |matter )?(generations|families) of (fermion|quark|lepton|matter|particle)|number of (fermion |particle |matter )?generations|fermion generations|generations of (fermions|quarks|leptons|matter|particles)|\bpreons?\b|hypercharge|SU\(3\)\s*(\\times|x|\xc3\x97)|quarks? and leptons?|leptons? and quarks?|particle content|fermion content|weinberg angle|\bCKM\b|Koide|Don Lincoln)')
class Parts(io.RawIOBase):
    def __init__(s,files):
        s.f=files; s.off=[0]
        for x in files: s.off.append(s.off[-1]+os.path.getsize(x))
        s.p=0; s.h={}
    def readable(s): return True
    def seekable(s): return True
    def seek(s,o,w=0):
        s.p=o if w==0 else s.p+o if w==1 else s.off[-1]+o; return s.p
    def tell(s): return s.p
    def readinto(s,b):
        n=len(b)
        if s.p>=s.off[-1]: return 0
        i=bisect.bisect_right(s.off,s.p)-1
        if i not in s.h: s.h[i]=open(s.f[i],'rb')
        h=s.h[i]; h.seek(s.p-s.off[i]); d=h.read(min(n,s.off[i+1]-s.p)); b[:len(d)]=d; s.p+=len(d); return len(d)
TXT=('.md','.lean','.tex','.txt','.obl','.jsonl','.json','.csv','.tsv','.html','.js','.py','.rst','.org','.yaml','.yml','.toml','')
def scan(z,label,depth,names=None):
    out=[];n=0
    for i in (names if names is not None else z.infolist()):
        nm=i.filename
        ext=os.path.splitext(nm)[1].lower()
        if i.file_size>80_000_000 or i.is_dir(): continue
        try:
            if ext=='.zip' and depth<3:
                zz=zipfile.ZipFile(io.BytesIO(z.read(i))); a,b=scan(zz,label+'!'+nm,depth+1); out+=a;n+=b; continue
            if ext not in TXT: continue
            d=z.read(i)
        except Exception as e: continue
        n+=1; k=0
        for m in PAT.finditer(d):
            c=d[max(0,m.start()-160):m.end()+200].decode('utf8','replace').replace('\n',' ')
            out.append((label+'!'+nm,m.group(0).decode('utf8','replace'),c)); k+=1
            if k>=6: break
    return out,n
def job(a):
    kind,p,k,K=a
    try:
        z=zipfile.ZipFile(p) if kind=='z' else zipfile.ZipFile(io.BufferedReader(Parts(sorted(glob.glob(p+'/part-*'))),1<<20))
    except Exception as e: return [],0,f'{p}: {e}'
    L=z.infolist()[k::K]
    o,n=scan(z,os.path.relpath(p,ROOT),0,L); return o,n,None
jobs=[]
for dp,dn,fn in os.walk(ROOT):
    if '.git' in dn: dn.remove('.git')
    if dp.endswith('.zip.parts'): jobs+=[('p',dp,k,16) for k in range(16)]
    for f in fn:
        if f.endswith('.zip'): jobs.append(('z',os.path.join(dp,f),0,1))
if __name__=='__main__':
    seen=set(); N=0
    with Pool(max(2,os.cpu_count()-1)) as P, open(sys.argv[1],'w') as w:
        for o,n,e in P.imap_unordered(job,jobs):
            N+=n
            if e: print('ERR',e,flush=True)
            for a,b,c in o:
                h=hashlib.md5(c.encode()).hexdigest()
                if h in seen: continue
                seen.add(h); w.write(f'{a}\t{b}\t{c}\n')
    print('text files scanned',N,'distinct hits',len(seen))
