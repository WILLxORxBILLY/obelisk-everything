from pathlib import Path
import json,sys,itertools,math,collections,re
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
base=Path('../obl-reconciliation-20261220/proof')
A=json.load(open(base/'privacy.json'))['studies']
J=json.load(open('../BlindSpots62/joint.json'))
Path('store').mkdir(exist_ok=True)
def solve(s,j):
 i=s['study'];p=Path('../BlindSpots62/models')/f'{i}.obl'
 assert len(j['clique'])==j['k'] and all([x,y] in j['edges'] for x,y in itertools.combinations(j['clique'],2))
 assert s['demands']==j['demands'] and s['any']==j['k']
 src=p.read_text();V,receipt=kernel.run(src,'.');assert receipt==j['receipt']
 def cols(expr):
  return sum([cols(re.search(r'read\s+'+x+r'\s*=\s*\[([^]]+)\]',src)[1]) if isinstance(V[x][0],list) else [x] for x in re.findall(r'\w+',expr)],[])
 def val(a):return list(zip(*(V[x]for x in cols(a))))
 ds=[(val(a),val(b))for a,b in s['demands']]
 n=s['rows'];pairs=list(itertools.combinations(range(n),2))
 assert [[x,y] for x,y in pairs if any(a[x]==a[y] and b[x]!=b[y]for a,b in ds)]==j['edges']
 groups=[g['readers']for g in s['groups']]
 orig=[g['label']for g in s['groups']]
 upper=len(set(zip(*orig)))
 assert sorted(sum(groups,[]))==list(range(len(ds)))
 def trial(w,groups):
  outputs=[]
  for group in groups:
   v=w.copy()
   for d in group:
    a,b=ds[d]
    for x,y in pairs:
     if a[x]==a[y] and b[x]==b[y] and v[x]!=v[y]:
      lo,hi=v[x],v[y];v=[lo if z==hi else z for z in v]
   if any(a[x]==a[y] and b[x]!=b[y] and v[x]==v[y] for d in group for a,b in [ds[d]] for x,y in pairs):return
   outputs.append(v)
  return outputs
 def test(groups):
  trials=0
  for size in range(j['k'],upper):
   def visit(w):
    nonlocal trials
    x=len(w)
    if x==n:
     trials+=1
     return trial(w,groups)
    for c in range(min(size,max(w,default=-1)+2)):
     if any(y<x and h==x and w[y]==c for y,h in j['edges']):continue
     r=visit(w+[c])
     if r:return r
   r=visit([])
   if r:return size,r,trials
  return upper,orig,trials
 k,outs,trials=test(groups)
 single,alt,tries=test([[d]for d in range(len(ds))])
 if i==61:
  # Keep both emitted channels binary while preserving three joint states.
  outs=[outs[0],orig[1]]
  alt=[outs[0],outs[1],outs[1],outs[1]]
 assert all(len(set(v))<=g['count']for v,g in zip(outs,s['groups']))
 lines=[src.rstrip()]
 for name,gs,labels in [('fixed',groups,outs),('split',[[d]for d in range(len(ds))],alt if alt is not orig else [orig[next(h for h,g in enumerate(groups)if d in g)]for d in range(len(ds))])]:
  lut={};w=[lut.setdefault(z,len(lut))for z in zip(*labels)]
  assert len(lut)==(k if name=='fixed' else single)
  lines.append(kernel.col(name,w))
  lines.append(('refute' if j['need']>1 else 'prove')+' covers(['+','.join(j['panel'])+'],'+name+')')
  lines.append('prove covers(['+','.join(j['panel']+['acquired'])+'],'+name+')')
  for h,(g,values) in enumerate(zip(gs,labels)):
   col=name+'Output'+str(h)
   lines.extend([kernel.col(col,values),f'prove covers({name},{col})'])
   for d in g:
    a,b=s['demands'][d]
    lines.extend(['prove covers(['+','.join(cols(a)+[col])+'],'+b+')','prove covers(['+','.join(cols(a)+cols(b))+'],'+col+')'])
 code='\n'.join(lines)+'\n'
 Path(f'store/{i}.obl').write_text(code)
 digest=kernel.run(code,'.')[1]
 return dict(i=i,public=j['k'],original=upper,fixed=k,split=single,trials=[trials,tries],groups=groups,receipt=digest,checks=len(re.findall(r'^\s*(?:prove|refute) ',code,re.M)))
R=[solve(s,j)for s,j in zip(A,J)]
assert len(R)==62
json.dump(R,open('store.json','w'),indent=1)
for key in ['public','original','fixed','split']:
 v=[r[key]for r in R];z=math.prod(v);print(key,collections.Counter(v),z,(z-1).bit_length())
print([r for r in R if r['original']!=r['public']])
print(sum(r['checks']for r in R))
