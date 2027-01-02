import json,glob,re,sys
pat=re.compile(sys.argv[1],re.I); ex=re.compile(sys.argv[2],re.I) if len(sys.argv)>2 and sys.argv[2] else None
seen=set();n=0
for f in sorted(glob.glob('/home/user/obelisk-everything/deep-pass-20261222/claims/*.jsonl')):
    if 'WRITE-UP' in f: continue
    for l in open(f):
        try:d=json.loads(l)
        except: continue
        if 'billy' in str(d.get('speaker','')): continue
        t=str(d.get('claim',''))+' '+str(d.get('quote',''))
        if pat.search(t) and not(ex and ex.search(t)) and not str(d.get('date','')).startswith(('2026-11','2026-10','2026-09')):
            k=d['quote'][:80]
            if k in seen: continue
            seen.add(k); n+=1
            print(d['id'],str(d['date'])[:10],'|',d['claim'][:260],'|',d['quote'][:200].replace('\n',' '),'|',str(d['file'])[-75:],d['line'])
print(n)
