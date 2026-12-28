"""Fill in a missing speaker label in claims/*.jsonl. A plain label, nothing is weighed by it.
usage: python3 -I label_speakers.py UNIQ_TSV CLAIMS_DIR [OLD_CLAIMS_DIR]   (old labels are reused when the quote is the same)"""
import csv,json,sys,glob,re,os,collections
csv.field_size_limit(10**9)
idx={r['label']:r['disk'] for r in csv.DictReader(open(sys.argv[1]),delimiter='\t')}
ws=lambda t: re.sub(r'\s+',' ',t).strip()
cache={}
def msgs(f):
    if f not in cache:
        t=open(idx[f],encoding='utf8',errors='replace').read() if f in idx else ''
        rx=r'(?m)^\d+ \S+ ([A-Z]) ' if re.search(r'Grand150/src|GrandRead/history',f) else r'(?m)^\*\*(Request|Answer) ·|^## Entry \d+ — (User|Assistant)'
        m=list(re.finditer(rx,t))
        cache[f]=[(next(g for g in x.groups() if g),ws(t[x.start():m[i+1].start() if i+1<len(m) else len(t)])) for i,x in enumerate(m)]
    return cache[f]
def label(e):
    q=ws(e.get('quote',''))
    for role,body in msgs(e.get('file','')):
        if q and q in body: return 'billy-typed' if role in('U','Request','User') else 'ai'
    return 'unclear'
for p in sorted(glob.glob(sys.argv[2]+'/*.jsonl')):
    old={}
    if len(sys.argv)>3 and os.path.exists(sys.argv[3]+'/'+os.path.basename(p)):
        for l in open(sys.argv[3]+'/'+os.path.basename(p)):
            if l.strip(): e=json.loads(l); old[ws(e['quote'])]=e.get('speaker')
    L=[json.loads(l) for l in open(p) if l.strip()]; n=collections.Counter()
    for e in L:
        if not e.get('speaker'): e['speaker']=old.get(ws(e.get('quote',''))) or label(e); n[e['speaker']]+=1
    if n:
        open(p,'w').write(''.join(json.dumps(e,ensure_ascii=False)+'\n' for e in L)); print(os.path.basename(p),'filled',dict(n))
