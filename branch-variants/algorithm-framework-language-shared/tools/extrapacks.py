"""Turn extra.txt (text found only in PDFs, web pages, tables, data files and Lean comments) into reading packs J (current) and K (older).
usage: python3 -I extrapacks.py SCRATCH DEEP_PASS_DIR"""
import re,os,sys,csv,collections,glob
S,D=sys.argv[1:3]; LIM=480_000; wr=re.compile(r"[A-Za-z][a-z']{2,}")
SKIP=re.compile(r'KrylovPBHCert|/em_papers_|/raw/ccc/|blinded\.jsonl|fetch_raw\.jsonl|reads_log\.jsonl|lean-declarations|Declarations\.tsv|formal-declarations|founder-message-locators|/graph\.json|node_modules')
def good(t):
    w=wr.findall(t); return len(w)>=8 and sum(map(len,w))>0.5*len(re.sub(r'\s','',t))
A=['1','5','3','2','4','7','6']; G=collections.defaultdict(list); left=[]; os.makedirs(S+'/exttxt',exist_ok=True); m=csv.writer(open(S+'/exttxt.tsv','w',newline=''),delimiter='\t'); m.writerow(['label','disk']); n=0
for b in re.split(r'\n\n(?======FILE )',open(S+'/extra.txt',encoding='utf8').read()):
    b=b.strip()
    if not b.startswith('=====FILE'): continue
    h,body=b.split('\n',1); l=re.match(r'=====FILE (.*) \| archive-date',h)[1]
    if SKIP.search(l): left.append([l,len(body),'generated or outside data']); continue
    ps=[p for p in re.split(r'\n\n(?=\[(?:p\.|row |text |block |L|word|xl)[^\]]*\] )',body)]; k=[p for p in ps if good(p)]; t='\n\n'.join(k)
    if len(body)-len(t)>20000: left.append([l,len(body)-len(t),'part that is not sentences'])
    if len(t)<200: continue
    n+=1; p=f'{S}/exttxt/{n}.txt'; open(p,'w').write(t); m.writerow([l,p])
    G['K-older-extra' if l[0]=='6' else 'J-extra'].append((A.index(l[0]),h.replace('part 1/1',''),t))
for f in glob.glob(S+'/packs/[JK]-*.txt'): os.remove(f)
for a,fs in sorted(G.items()):
    fs.sort(key=lambda x:x[0]); k=0; buf=''
    def flush():
        global k,buf
        if buf: open(f'{S}/packs/{a}-{k:03d}.txt','w').write(buf); k+=1; buf=''
    for _,h,t in fs:
        parts=[t[i:i+LIM] for i in range(0,len(t),LIM)]
        for j,p in enumerate(parts):
            if len(buf)+len(p)>LIM*1.1: flush()
            buf+=f'\n\n{h}part {j+1}/{len(parts)}\n{p}'
    flush(); c=collections.Counter(os.path.splitext(re.match(r'=====FILE (.*) \| archive-date',h)[1].lower())[1] for _,h,_ in fs); z=collections.Counter()
    for _,h,t in fs: z[h[10]+os.path.splitext(re.match(r'=====FILE (.*) \| archive-date',h)[1].lower())[1]]+=len(t)
    print(a,k,'packs',len(fs),'files',round(sum(len(t) for _,_,t in fs)/1e6,1),'M',[(x,round(y/1e6,2)) for x,y in z.most_common(24)])
w=csv.writer(open(D+'/EXTRA-TEXT-NOT-READ.csv','w')); w.writerow(['source file','characters','why']); w.writerows(sorted(left,key=lambda x:-x[1]))
print('left out',len(left),round(sum(x[1] for x in left)/1e6,1),'M')
