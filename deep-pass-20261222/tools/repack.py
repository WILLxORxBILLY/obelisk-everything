"""Rebuild the unread packs (areas C to I) without files that are almost only numbers, hashes or generated tables.
Every file left out is listed in DATA-FILES-NOT-READ.csv. usage: python3 -I repack.py PACKS_DIR DEEP_PASS_DIR"""
import csv,glob,os,re,sys,shutil,collections
P,D=sys.argv[1:3]; LIM=480_000
wr=re.compile(r"[A-Za-z][a-z']{2,}")
def share(b):
    n=q=0
    for l in b.split('\n'):
        w=wr.findall(l); n+=len(l)+1
        if len(w)>=5 and sum(map(len,w))>0.45*len(l.replace(' ','')): q+=len(l)+1
    return q/max(n,1)
areas=collections.defaultdict(list); out=[]
old=[p for p in sorted(glob.glob(P+'/*.txt')) if os.path.basename(p)[0] in 'CDEFGHI']
for p in old:
    a=re.sub(r'-\d+$','',os.path.basename(p)[:-4])
    for b in re.split(r'\n\n(?======FILE )',open(p,encoding='utf8').read()):
        b=b.strip('\n')
        if not b.startswith('=====FILE'): continue
        h=b.split('\n',1)[0]; s=share(b)
        if (len(b)>60000 and s<0.25) or (len(b)>8000 and s<0.10):
            m=re.match(r'=====FILE (.*) \| archive-date (.*) \| part (.*)$',h); out.append([m[1],m[3],len(b),f'{s:.0%}']); continue
        areas[a].append(b)
N=P+'.new'; shutil.rmtree(N,ignore_errors=True); os.makedirs(N)
for a,bs in sorted(areas.items()):
    k=0; buf=[]; sz=0
    for b in bs:
        if buf and sz+len(b)>LIM*1.1: open(f'{N}/{a}-{k:03d}.txt','w').write('\n\n'+'\n\n'.join(buf)); k+=1; buf=[]; sz=0
        buf.append(b); sz+=len(b)
    if buf: open(f'{N}/{a}-{k:03d}.txt','w').write('\n\n'+'\n\n'.join(buf)); k+=1
    print(a,k,'packs',sum(map(len,bs))/1e6)
for p in old: os.remove(p)
for p in glob.glob(N+'/*.txt'): os.replace(p,P+'/'+os.path.basename(p))
w=csv.writer(open(D+'/DATA-FILES-NOT-READ.csv','w')); w.writerow(['source file','part','characters','share that is sentences']); w.writerows(out)
print(len(out),'data files left out,',sum(o[2] for o in out)/1e6,'M characters')
