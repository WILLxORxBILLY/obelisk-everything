"""Check every quote in claims/*.jsonl word for word against its source file.
usage: python3 -I verify_quotes.py LABELS_TSV CLAIMS_DIR OUT_CSV [EXTRACTED_TSV]
LABELS_TSV gives the disk path of every file; EXTRACTED_TSV gives the text taken out of PDFs, web pages and data files
exact = same characters after collapsing white space; loose = same letters and digits only; missing = not in that file"""
import csv,json,sys,glob,re,os,collections
csv.field_size_limit(10**9)
idx={r['label']:r['disk'] for r in csv.DictReader(open(sys.argv[1]),delimiter='\t')}
alt=collections.defaultdict(list)
if len(sys.argv)>4:
    for r in csv.DictReader(open(sys.argv[4]),delimiter='\t'): alt[r['label']].append(r['disk'])
cache={}
def ws(t): return re.sub(r'\s+',' ',t).strip()
def al(t): return re.sub(r'[\W_]+','',t).lower()
def src(f):
  if f not in cache:
    p=idx.get(f)
    t=open(p,encoding='utf8',errors='replace').read() if p else None
    if f in alt: t=(t or '')+'\n'+'\n'.join(open(q,encoding='utf8').read() for q in alt[f])
    cache[f]=(None if t is None else (ws(t),al(t)))
  return cache[f]
w=csv.writer(open(sys.argv[3],'w')); w.writerow(['id','result','speaker','date','file','line','quote'])
tot=collections.Counter()
for p in sorted(glob.glob(sys.argv[2]+'/*.jsonl')):
  c=collections.Counter()
  for n,l in enumerate(open(p),1):
    if not l.strip(): continue
    try: e=json.loads(l)
    except Exception: c['bad-json']+=1; continue
    s=src(e.get('file','')); q=e.get('quote','')
    r='no-such-file' if s is None else 'exact' if ws(q) and ws(q) in s[0] else 'loose' if len(al(q))>20 and al(q) in s[1] else 'missing'
    c[r]+=1; w.writerow([e.get('id'),r,e.get('speaker'),e.get('date'),e.get('file'),e.get('line'),q])
  print(os.path.basename(p),dict(c)); tot+=c
print('TOTAL',dict(tot))
