import csv,os,sys,collections,re
from multiprocessing import Pool
S=sys.argv[1]; csv.field_size_limit(10**9)
order=['1-obl-language','2-core-and-proofs','3-studies','4-outside-problems','5-conversations','6-older','7-background']
seen={}
for d in order:
  for r in csv.DictReader(open(f'{S}/scan/{d}/all.tsv'),delimiter='\t'):
    lab=d+'/'+(r['container']+'!' if r['container'] else '')+r['path']
    if r['sha256'] in seen: seen[r['sha256']][0]+=1; continue
    seen[r['sha256']]=[1,lab,int(r['size']),r['member_date'],r['disk']]
def t(p):
  try: b=open(p,'rb').read(65536)
  except Exception: return False
  if b'\0' in b: return False
  try: b.decode('utf8'); return True
  except UnicodeDecodeError as e: return e.start>len(b)-4
items=list(seen.items())
with Pool(4) as P: ok=P.map(t,[v[4] for k,v in items],chunksize=500)
w=csv.writer(open(f'{S}/uniq.tsv','w'),delimiter='\t'); w.writerow('sha copies label size date text disk'.split())
E=collections.defaultdict(lambda:[0,0]); T=collections.defaultdict(lambda:[0,0])
for (k,v),o in zip(items,ok):
  w.writerow([k,v[0],v[1],v[2],v[3],int(o),v[4]])
  e=os.path.splitext(v[1])[1].lower()
  a=E[(o,e)]; a[0]+=1;a[1]+=v[2]
  if o and e in('.md','.txt','.tex','.html','.jsonl','.json','.lean','.obl','.py','.rs','.csv','.tsv'): b=T[(v[1].split('/')[0],e)]; b[0]+=1;b[1]+=v[2]
print(len(items))
for k,v in sorted(E.items(),key=lambda x:-x[1][1])[:30]: print(k,v[0],round(v[1]/1e6,1))
print()
for k,v in sorted(T.items()): print(k,v[0],round(v[1]/1e6,1))
