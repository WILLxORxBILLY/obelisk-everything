"""Cross-check fresh proof reports, the table of joins, counts, and PDF/atlas bindings."""
from pathlib import Path
import re, json, collections, csv, itertools, hashlib, os
here=Path(__file__).resolve().parent
os.chdir(here)
fresh=Path('fresh')
log=(fresh/'check.log').read_text()
assert log.strip().endswith('\nPASS')
accepted={'propext','Quot.sound','Classical.choice'}
rows=[]
for f in sorted(fresh.glob('*.lean')):
 text=f.read_text()
 assert not re.search(r'\b(sorry|admit|native_decide|unsafe|extern|axiom|implemented_by)\b',text),f
 decls=re.findall(r'^(?:private )?theorem (\w+)',text,re.M)
 for n in decls:
  match=re.findall(r"^'([^'\n]*\."+n+r")' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",re.split(r'\n(?:\./|/)[^\n]+[.]lean\n',log.split('/' +f.name+'\n',1)[1],1)[0],re.M)
  assert len(match)==1,(f,n,match)
  name,labels=match[0];deps=set(labels.replace(',',' ').split())
  assert deps<=accepted,(n,deps)
  rows.append([f.name,name,', '.join(sorted(deps)),hashlib.sha256(f.read_bytes()).hexdigest()])
 print(f.name,len(decls),'theorems checked')
with open(fresh/'reports.tsv','w',newline='') as h:
 t=csv.writer(h,delimiter='\t');t.writerow(['file','name','axioms','source_sha256']);t.writerows(rows)
print(len(rows),'fresh statements including support checks')
study=json.loads(Path('cases.json').read_text())
assert len(study)==44 and sum(m['tested'] for m in study)==391
assert sum(len(s['joint_support']) for s in study)==264
for m in study:
 sup=m['joint_support']
 assert all(i<len(m['record_keys']) and j<len(m['target_keys']) for i,j in sup)
 assert (len(set(i for i,j in sup))==len(sup))==(m['verdict']=='recovers')
trials=(fresh/'Trials.lean').read_text()
assert all(str([tuple(pair) for pair in m['joint_support']]) in trials.split('theorem '+m['name']+' : ',1)[1].split(' := by',1)[0] for m in study)
print('Trial verdicts',collections.Counter(m['verdict'] for m in study))
data=Path('subsets.txt').read_text().splitlines()
assert [x[::-1] for x in re.findall('0x([0-9]{64})',(fresh/'Joins.lean').read_text())]==data
atlas=Path('../Atlas.html').read_text()
assert json.loads(re.search(r'const bags=(\[.*?\]);',atlas)[1])==data
x=range(4)
opt=[(a,b) for a in x for b in x if a*b and a!=b]
for code,s in enumerate(data):
 d=dict(zip(itertools.product(x,repeat=3),map(int,s)))
 assert len(d)==64 and sum(d.values())==96
 assert all(n for a,n in d.items() if len(set(a))<3)
 for u,v in itertools.combinations(range(3),2):
  for j,k in itertools.product(x,repeat=2):
   assert sum(n for a,n in d.items() if (a[u],a[v])==(j,k))==4+8*(j==k)
 joins={(i^j,j^k) for (i,j,k),n in d.items() if n}
 assert sum(2**i for i,a in enumerate(opt) if a in joins)==code
 assert len(joins)==10+bin(code).count('1')
print('64 join witnesses matched the atlas, Lean, all 48 frequencies and the requested mask.')
tex=Path('../Otherness.tex').read_text()
ids=re.findall(r'^\\ch\{([^}]+)\}',tex,re.M)
for page,key in re.findall(r'^\\route\{([0-9]+)\}\{([^}]+)\}',tex,re.M):
 assert ids[int(page)-2]==key,(page,key)
assert len(ids)==35
plates=[int(x) for x in re.findall(r'\\pic\{([0-9]+)\}',tex)]+[1]
assert sorted(plates)==list(range(1,18))
print('36 pages, 17 plate bindings, content references match.')
print('PASS')
