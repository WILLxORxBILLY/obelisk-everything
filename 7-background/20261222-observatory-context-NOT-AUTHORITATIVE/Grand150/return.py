from pathlib import Path
import json,sys,itertools,math,collections,re
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
base=Path('../obl-reconciliation-20261220/proof')
A=json.load(open(base/'privacy.json'))['studies']
J=json.load(open('../BlindSpots62/joint.json'))
def solve(s,j):
 i=s['study'];p=Path('../ActiveObservatory/store')/f'{i}.obl'
 assert len(j['clique'])==j['k'] and all([x,y] in j['edges'] for x,y in itertools.combinations(j['clique'],2))
 assert s['demands']==j['demands'] and s['any']==j['k']
 src=p.read_text();V,receipt=kernel.run(src,'.');assert receipt==S[i-1]["receipt"]
 def cols(expr):
  return sum([cols(re.search(r'read\s+'+x+r'\s*=\s*\[([^]]+)\]',src)[1]) if isinstance(V[x][0],list) else [x] for x in re.findall(r'\w+',expr)],[])
 def val(a):return list(zip(*(V[x]for x in cols(a))))
 ds=[(val(a),val(b))for a,b in s['demands']]
 lines=[];targets=[];demands=[]
 def check(u,t):
  v,w=val(u),val(t)
  ok=len(set(zip(v,w)))==len(set(v))
  lines.append(('prove' if ok else 'refute')+f' covers({u},{t})')
  return ok
 for d,(a,b)in enumerate(j['demands']):
  R=cols(a);Q=cols(b);targets+=Q
  g=next(h for h,x in enumerate(S[i-1]['groups'])if d in x)
  L='fixedOutput'+str(g)
  demands.append([check(L,b),check(b,L)])
  for x in R:
   rest=[z for z in R if z!=x]
   check('['+','.join(rest+[L])+']',b)
   check('['+','.join(rest+Q)+']',L)
 T='['+','.join(sorted(set(targets)))+']'
 lut={};w=[lut.setdefault(t,len(lut))for t in val(T)]
 lines.extend([kernel.col('afterLoss',w),'prove covers(afterLoss,'+T+')','prove covers('+T+',afterLoss)'])
 for d,(a,b) in enumerate(j['demands']):
  E='returnCode'+str(d);m={};z=[m.setdefault(t,len(m))for t in val(b)]
  lines.extend([kernel.col(E,z),'prove covers(afterLoss,'+E+')','prove covers('+E+','+b+')','prove covers('+b+','+E+')'])
 new=src.rstrip()+'\n'+'\n'.join(lines)+'\n'
 Path(f'return/{i}.obl').write_text(new)
 digest=kernel.run(new,'.')[1]
 return dict(i=i,q=len(lut),demands=demands,receipt=digest,added=sum(x.startswith(('refute','prove'))for x in lines))
Path('return').mkdir(exist_ok=True)
S=json.load(open('../ActiveObservatory/store.json'))
R=[solve(s,j)for s,j in zip(A,J)]
json.dump(R,open('return.json','w'),indent=1)
print(collections.Counter((e,p)for s in R for e,p in s['demands']))
B=math.prod(a['q']for a in R)
print(B,(B-1).bit_length(),sum(a['added']for a in R),[(a['i'],b['fixed'],a['q'])for a,b in zip(R,S)if a['q']!=b['fixed']])
