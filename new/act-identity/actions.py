"""Ask the original evaluator for movements. Decode actor profiles from the resulting actions."""
from source import contacts,vec,checks,run,data
from itertools import combinations
from functools import reduce
import json,os,subprocess
E=[1<<i for i in range(8)]
X=range(1,256)
def save(n,d):(data/(n+'.json')).write_text(json.dumps(d,indent=1)+'\n')
def term(x):
 return reduce(lambda a,b:f'other({a},{b})',[f'p{i}'for i in range(8)if x>>i&1]) if x else 'other(p0,p0)'
def head(g):
 return ['model Acts { port '+vec('p'+str(i) for i in range(8))+' compare = '+vec(g)+' }',
  'case basis = '+vec('p'+str(i) for i in range(8)),'read zero = '+vec([0]*8),
  'read nil = [0]']+[f'a{i} = {term(i)}'for i in range(256)]
def eq(a,b):return f'force(zero,0,other(compare({a},basis),compare({b},basis)),0)'
def B(g,x,y):return sum((g[i]&y).bit_count()for i in range(8)if x>>i&1)%2
def price(cols,lo,n,tag):
 v=list(range(lo,256));cols=[c[lo:]for c in cols]
 lines=[f'model Detect {{ case {len(v)} }}','read which = '+vec(v)]
 labels=[f't{i}'for i in range(8)]
 lines += ['read '+k+' = '+vec(c)for k,c in zip(labels,cols)]
 qs=[(k==n,f'covers({vec(ch)},which)')for k in (n-1,n)for ch in combinations(labels,k)]
 checks(tag,lines,qs)
 req=dict(op='finite',input=dict(records=[0]*len(v),targets=v,probes=cols))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==n
 save(tag+'Core',dict(request=req,reply=reply))
def main():
 g=contacts()
 h=head(g);qs=[eq(f'turn(a{a},p{i})',f'p{i}')for i in range(8)for a in range(256)]
 ans=run('AskAction',h+['prove '+q for q in qs],2)
 bits=[int(not j['satisfied'])for j in ans]
 assert len(bits)==2048
 checks('Movement',h,list(zip([not k for k in bits],qs)))
 out=[];cert=[];moved=[]
 for i,p in enumerate(E):
  b=bits[256*i:256*i+256]
  assert all(b[x]==B(g,x,p) for x in range(256))
  moved.append(b)
  col=[p^x if bit else p for x,bit in enumerate(b)]
  out.append(col)
  for a,y in enumerate(col):
   cert.append((True,eq(f'turn(a{a},p{i})',f'a{y}')))
 for x in X:
  cert.extend([(True,eq(f'turn(a{x},a{x})',f'a{x}')),(True,eq(f'produce(a{x},a{x})','a0'))])
 checks('Actions',h,cert)
 # Determine identity on the full menu, on the nonzero promise, and from movement bits only.
 price(out,0,8,'All');price(out,1,7,'Positive');price(moved,1,8,'Bits')
 labels=[f'm{i}'for i in range(8)]
 lines=['model Decode { case 256 }']+['read '+k+' = '+vec(c)for k,c in zip(labels,moved)]
 lines += [f'read c{i} = '+vec(a>>i&1 for a in range(256))for i in range(8)]
 checks('Decode',lines,[(True,f'derive({vec(labels)},c{i})')for i in range(8)])
 assert len(set(zip(*out)))==256
 save('actions',dict(g=g,outputs=out))
 print('Native actions 256 distinct, Core minima 8 full, 7 nonzero, 8 movement bits alone')
if __name__=='__main__':main()
