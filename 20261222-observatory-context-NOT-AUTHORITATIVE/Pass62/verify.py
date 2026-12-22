from review import *
import collections,subprocess,hashlib
a=json.load(open('lineage.json'))['records']
q=collections.Counter();total=0
for t in a:
 d=rows(t['id']);assert collections.Counter(r[1]for r in d)==t['counts'];q.update(t['counts'])
 for p,n,h in t['segments']:
  g=hashlib.sha256()
  f=subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE,stderr=subprocess.DEVNULL) if p.endswith('zst') else None
  with (f.stdout if f else open(p,'rb')) as b:
   for _ in range(n):g.update(b.readline())
  if f:f.wait()
  assert g.hexdigest()==h,p
  total+=n
print(len(a),sum(len(t['segments'])for t in a),total,q,sum(q.values()),sum(t['masked'] for t in a))
b=set(x.split('\t')[3]for x in open('../obl-blueprint-20261220/pinned/coverage.tsv')if not x.startswith('segment'))-{'thread_id'}
print('roster',len(b),b-set(t['id'] for t in a))
print('repeat occurrence hashes',sum(n-1 for n in collections.Counter(l.strip().split('\t')[-1]for l in open('occurrences.tsv')).values()))
for prefix,uid in [('a685d232','01a29203'),('706afae7','01a29078')]:
 f=next((Path.home()/'.codex/attachments').glob(prefix+'*/Pasted*'));s=f.read_text()
 print(uid,len(s.splitlines()),hashlib.sha256(f.read_bytes()).hexdigest())
 print('last',s.splitlines()[-1][:65])
 print('cut',rows(uid)[-1][:5])
 print('messages with exact 45-character prefix present',sum(z[5].strip()[:45] in s for z in rows(uid)))
