"""Independent chronological lower bounds, stutter-only sensors and continuation languages."""
import json,csv,itertools,functools,collections
from pathlib import Path
s=Path(__file__).resolve().parent
e=s.parent/'evidence'
data=json.loads((e/'summary.json').read_text())
trees=json.loads((e/'adaptive.json').read_text())
c=json.loads((s/'contract.json').read_text())
rows=list(csv.DictReader((s/'bank.csv').open()))
assert c['cases']==[h['word'] for h in rows]
alphabet=dict(zip("ABCDE",[36,96,67,99,100]))
def bit(x,p):
 return sum((r>>j)&1 for i,r in enumerate(c['form']) if x>>i&1 for j in range(8) if p>>j&1)%2
def anchor(name):
 return functools.reduce(int.__xor__,map(alphabet.get,name))
words=[r['word'] for r in rows]
neg=frozenset(i for i,r in enumerate(rows) if int(r['negative']))
allw=frozenset(range(44))
H={r['h']:r for r in data['prefixes']}
def signatures(h,signed):
 return tuple((w[len(h):],int(i in neg) if signed else 0) for i,w in enumerate(words) if w.startswith(h))
for signed,n in [(False,60),(True,85)]:
 assert len(set(signatures(h,signed) for h in H))==n
 if signed:assert len(set((signatures(h,True),r['s']) for h,r in H.items()))==len(set(r['s'] for r in H.values()))==n
assert len({tuple(r['bits']) for r in data['histories']})==16
res={}
for label,menu in [('single',list(alphabet.values())[:4]),('mixed',range(256))]:
 grades={x:{p:bit(x,p) for p in menu} for x in {r['x'] for r in H.values()}}
 def cut(t,p):
  return frozenset(i for i,w in enumerate(words) if grades[H[w[:t]]['x']][p])
 tests={t:{cut(t,p) for p in menu} for t in range(10)}
 @functools.cache
 def possible(S,t,d):
  if not (S&neg) or not S-neg:return True
  if t==10 or d==0:return False
  if possible(S,t+1,d):return True
  for T in tests[t]:
   if S&T and S-T and possible(S-T,t,d-1) and possible(S&T,t,d-1):return True
  return False
 for target in ['word','sign']:
  obj=trees[label+' '+target];d=obj['depth']
  for i,w in enumerate(words):
   a=obj['tree'];depth=0;time=0
   while isinstance(a,list):
    t,x,l,r=a
    assert time<=t<=9 and anchor(x) in menu
    time=t;depth+=1
    a=r if i in cut(t,anchor(x)) else l
   assert a==(w if target=='word' else str(int(i in neg)))
   assert depth==obj['costs'][i]<=d
  if target=='word':assert 2**(d-1)<44
  else:assert not possible(allw,0,d-1) and possible(allw,0,d)
  print('Verified',label,target,d)
 # A continuously read panel sees simultaneous changes as a single vector and erases zero increments.
 patterns={}
 for p in menu:
  v=tuple(bit(x,p) for x in list(alphabet.values())[:4])
  if any(v):patterns.setdefault(v,p)
 summary=[]
 for k in range(4):
  counts=collections.Counter();best=0;bestp=None;bestlog=None
  for panel in itertools.combinations(patterns,k):
   codes=dict(zip('ABCD',zip(*panel))) if k else dict.fromkeys('ABCD',())
   codes['E']=()
   def log(h):return tuple(codes[a] for a in h if any(codes[a]))
   logs=[log(w) for w in words]
   P=[log(h) for h in H]
   if len(set(P))>best:best=len(set(P));bestp=[patterns[v] for v in panel];bestlog=logs
   counts['tried']+=1
   counts['history']+=int(len(set(logs))==44)
   counts['sign']+=int(len(set(zip(logs,[i in neg for i in allw])))==len(set(logs)))
   counts['prefixWithReceipt']+=int(len(set(zip(P,['E' in h for h in H])))==len(H))
  summary.append(dict(k=k,counts=dict(counts),maxPrefixes=best,example=bestp,exampleCompletions=len(set(bestlog))))
 print(label,len(patterns),summary)
 res[label]=summary
(e/'clockless.json').write_text(json.dumps(res,indent=2))
print('Verified continuation classes and adaptive trees. Native counts:',len(data['core']),list(map(sum,zip(*data['native'].values()))))
# Independent budget feasibility and replay for all local states.
q=json.loads((e/'policy.json').read_text())
for g,table in q['policies'].items():
 @functools.cache
 def wins(h,budget):
  if budget<0:return False
  if len(h)==9:return g=='finish' or (g=='negative')==(words.index(h) in neg)
  children=[h+a for a in q['menu'][h]]
  return bool(children) and (all(wins(k,budget) for k in children) or any(wins(k,budget-1) for k in children))
 for h,p in table.items():
  n=p['cost']
  if n==99:assert not wins(h,9)
  else:
   assert wins(h,n) and not wins(h,n-1)
   action=p['decision']
   if action=='allow':assert all(table[h+a]['cost']<=n for a in q['menu'][h])
   elif action.startswith('choose '):assert action[-1] in q['menu'][h] and table[h+action[-1]]['cost']==n-1
   else:assert len(h)==9
 print(g,table['']['cost'])
for path in e.glob('*.obl'):
 import hashlib
 r=json.loads(path.with_suffix('.json').read_text())['payload']
 assert hashlib.sha256(path.read_bytes()).hexdigest()==r['input']['source_sha256']
 assert all(j['satisfied']==('Reverse' not in path.name) for j in r['result']['judgments'])
with (e/'ambiguous.csv').open('w',newline='') as f:
 writer=csv.writer(f)
 writer.writerow(['observed','lastGrade','deadEnd','successful1','successful2','successful3'])
 def observed(h):return (h.replace('D','').replace('E',''),q['grades'][h])
 count=0
 for h in q['dead']:
  equiv=[w for w in words if observed(h)==observed(w)]
  if equiv:
   assert len(equiv)==3
   writer.writerow([*observed(h),h,*equiv])
   count+=1
 assert count==8
