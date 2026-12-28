"""Build reading packs L from requests and answers that are marked [withheld] in Grand150/src but have their text in the saved session files.
usage: python3 -I withheld.py REPO SCRATCH"""
import re,json,sys,glob,os,csv,collections
R,S=sys.argv[1:3]; O='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'; B=f'{R}/{O}Grand150/'
tx=json.load(open(S+'/message-times.tsv.text.json')); rows=json.load(open(B+'start.json'))['rows']; sid={str(x['i']):x['id'] for x in rows}; title={str(x['i']):x['title'] for x in rows}
tm={f"{r['number in Grand150']}.{r['segment']}.{r['line']}":r['time'] for r in csv.DictReader(open(S+'/message-times.tsv'),delimiter='\t')}
def js(n):
    for d in ('4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions',O+'Pass62/sessions',O+'Observatory-01a289a3/sessions'):
        if os.path.exists(f'{R}/{d}/{sid[n]}.js'): return f'{d}/{sid[n]}.js'
os.makedirs(S+'/jstxt',exist_ok=True); per=collections.OrderedDict(); stat=collections.Counter(); left=[]
for f in sorted(glob.glob(B+'src/*'),key=lambda p:int(os.path.basename(p)) if os.path.basename(p).isdigit() else 999):
    t=open(f,encoding='utf8',errors='replace').read(); m=list(re.finditer(r'(?m)^(\d+) (\S+) ([A-Z]) ',t)); lastu=''
    for i,x in enumerate(m):
        b=t[x.end():m[i+1].start() if i+1<len(m) else len(t)].strip(); k=x[2]; n=k.split('.')[0]; hid=b.startswith('[withheld]') and len(b)<40
        if hid and k in tx: b2=tx[k]
        else: b2=None
        if x[3]=='U': lastu=(b2 or b)[:700]
        if not hid: continue
        stat[x[3],bool(b2)]+=1
        if not b2:
            if x[3] in 'UA': left.append((k,x[3],os.path.basename(f)))
            continue
        if x[3] in 'UA':
            if any(k==q[0] for q in per.get(n,[])): continue
            per.setdefault(n,[]).append((k,x[3],b2,'' if x[3]=='U' else lastu))
LIM=480_000; k=0; buf=''; idx=csv.writer(open(S+'/jstxt.tsv','w'),delimiter='\t'); idx.writerow(['label','disk'])
for p in glob.glob(S+'/packs/L-*.txt'): os.remove(p)
def flush():
    global k,buf
    if buf: open(f'{S}/packs/L-withheld-{k:03d}.txt','w').write(buf); k+=1; buf=''
tot=0
for n,ms in per.items():
    lab=js(n); body='\n\n'.join(f'[{q} | {r} | {tm.get(q,"no time")}]'+(f' (the request before it: {u!r})' if u else '')+f'\n{b}' for q,r,b,u in ms); tot+=len(body)
    p=f'{S}/jstxt/{n}.txt'; open(p,'w').write('\n\n'.join(b for _,_,b,_ in ms)); idx.writerow([lab,p])
    parts=[body[i:i+LIM] for i in range(0,len(body),LIM)]
    for j,z in enumerate(parts):
        if len(buf)+len(z)>LIM*1.1: flush()
        buf+=f'\n\n=====FILE {lab} | archive-date n/a | part {j+1}/{len(parts)}\n(session {n}, "{title.get(n)}")\n{z}'
flush(); print(dict(stat)); print(k,'packs',round(tot/1e6,2),'M characters from',len(per),'sessions; requests and answers still withheld:',len(left),collections.Counter(q[2] for q in left).most_common(12))
