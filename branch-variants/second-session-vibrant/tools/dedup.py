# paragraph-level dedupe across unique prose files, newest areas first; writes packed reading files with source markers
import csv,re,hashlib,os,sys,collections
csv.field_size_limit(10**9)
pri=['1-obl-language','5-conversations','7-background','3-studies','2-core-and-proofs','4-outside-problems','6-older']
rows=[]
for r in csv.DictReader(open('uniq.tsv'),delimiter='\t'):
  l=r['label'].lower(); base=l.rsplit('/',1)[-1]; sz=int(r['size'])
  if r['text']!='1' or sz>12e6 or sz<40: continue
  if not(l.endswith(('.md','.txt','.tex','.obl')) or ('.' not in base and re.search(r'grand150/src|grandread/history|/notes/|/reports?/|/receipts/',l) and '/receipts/' not in l)): continue
  if re.search(r'ocr|sha256|license|/node_modules/|requirements\.txt|cmakelists|lexicon|p-codes|r-codes',l): continue
  rows.append(r)
rows.sort(key=lambda r:(pri.index(r['label'].split('/')[0]), 0 if 'grand150/src' in r['label'].lower() or '/conversation/' in r['label'].lower() else 1, r['label']))
seen=set(); st=collections.defaultdict(lambda:[0,0,0]); 
w=csv.writer(open('dd.tsv','w'),delimiter='\t'); os.makedirs('dd',exist_ok=True)
for n,r in enumerate(rows):
  t=open(r['disk'],encoding='utf8',errors='replace').read()
  out=[];line=1
  for p in re.split(r'(\n\s*\n)',t):
    k=re.sub(r'\W+','',p).lower()
    if len(k)>25:
      h=hashlib.blake2b(k.encode(),digest_size=12).digest()
      if h not in seen: seen.add(h); out.append((line,p.strip()))
    line+=p.count('\n')
  u=sum(len(p) for _,p in out); top=r['label'].split('/')[0]; ext=os.path.splitext(r['label'])[1].lower()
  a=st[(top,ext)]; a[0]+=1; a[1]+=len(t); a[2]+=u
  if u: w.writerow([n,r['label'],r['disk'],r['date'],len(t),u]); open(f'dd/{n}','w').write('\n\n'.join(f'[L{l}] {p}' for l,p in out))
for k,v in sorted(st.items()): print(k,v[0],round(v[1]/1e6,2),round(v[2]/1e6,2))
print(len(rows),sum(v[2] for v in st.values())/1e6)
