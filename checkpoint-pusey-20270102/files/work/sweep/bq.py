import json,glob,re,sys
seen=set();rows=[]
for f in sorted(glob.glob('claims/*.jsonl')+glob.glob('missing-pass/*.jsonl')+glob.glob('prior-tests/*.jsonl')):
    for l in open(f):
        try:d=json.loads(l)
        except: continue
        sp=str(d.get('speaker',''))
        q=d.get('quote','')
        if 'billy' in sp.lower() and q and q not in seen:
            seen.add(q); rows.append((str(d.get('date','')),d.get('id',''),sp,q,d.get('file',''),d.get('line','')))
rows.sort(reverse=True)
import pickle
json.dump(rows,open('/tmp/claude-0/s/503938981348/scratchpad/work/sweep/bq.json','w'))
print(len(rows))
from collections import Counter
print(Counter(r[2] for r in rows)); print(Counter(r[0][:7] for r in rows))
