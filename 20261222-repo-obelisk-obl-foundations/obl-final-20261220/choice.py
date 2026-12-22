"""A receiver knows a menu of eight possible forms. It does not know its realized index.
Compile the exact set of shortest first requests through four steps, fully in .obl."""
from policies import *
from functools import lru_cache
from itertools import product
from collections import Counter
menus=get(D/'public.json')
pairs=list(combinations(range(5),2))
data=['model StrictChoice { case ['+','.join('t'+str(j) for j in range(96))+'] }']
def let(name,expr):
 data.append('read '+name+' = '+expr);return name
def lit(name,v):return let(name,'['+','.join(map(str,v))+']')
unit=lit('unit',[1]*96);zero=let('nilBit','other(unit,unit)')
def bit(i,k):return lit('e'+str(i)+'b'+str(k),[(m['menu'][i]>>k)&1 for m in menus])
bases=[[bit(i,j) for j in range(10)] for i in range(8)]
@lru_cache(None)
def op(a,b,f):return let('v'+str(len(data)),f+'('+a+','+b+')')
def xor(a,b):return op(*sorted((a,b)),'other')
def neg(a):return xor(a,unit)
def both(a,b):return op(*sorted((a,b)),'change')
def fold(v):
 if len(v)==1:return v[0]
 return both(fold(v[:len(v)//2]),fold(v[len(v)//2:]))
def anyof(v):return neg(fold([neg(a) for a in v]))
def linear(vec,x,y):
 terms=[vec[j] for j,(a,b) in enumerate(pairs)if ((x>>a&y>>b)^(x>>b&y>>a))&1]
 acc=terms[0]
 for e in terms[1:]:acc=xor(acc,e)
 return acc
winners={};eligible={};checks=[];found=zero
def recur(row,pre,ok):
 for j in range(4):
  word=pre+(j,)
  v=[linear(b,row[j],row[j+1])for b in bases]
  q=[xor(a,b[2])for a,b in zip(v,bases)]
  winners[word]=both(ok,anyof([fold(q),fold(list(map(neg,q)))]))
  if len(word)<4:
   u=row[:];u[j:j+2]=[row[j]^row[j+1],row[j]]
   recur(u,word,both(ok,fold(v)))
recur([1,2,4,8,16],(),unit)
for depth in range(1,5):
 for a in range(4):
  possible=anyof([z for w,z in winners.items() if len(w)==depth and w[0]==a])
  eligible[a,depth]=both(neg(found),possible)
 found=anyof([found]+[eligible[a,depth] for a in range(4)])
picks=[let('first'+str(a),anyof([eligible[a,h]for h in range(1,5)]))for a in range(4)]
tie=let('tie',anyof([both(a,b)for a,b in combinations(picks,2)]))
fail=let('unresolved',neg(found))
# Verification side only. Direct update of entire candidate arrays, independent of symbolic compiler.
from exposure import jump,view
records=[]
for m in menus:
 best=[]
 for h in range(1,5):
  for w in product(range(4),repeat=h):
   v=m['menu']
   for j in w[:-1]:
    if any(view[j][x]==0 for x in v):break
    v=[jump[j][x] for x in v]
   else:
    if len({view[w[-1]][x]^b for x,b in zip(v,m['target'])})==1:best.append(w)
  if best:break
 assert (len(best[0]) if best else 0)==len(m['best']or ())
 records.append(dict(i=m['i'],first=sorted({x[0]for x in best}),words=best))
for i,x in enumerate(picks+[tie,fail]):
 y=lit('witness'+str(i),[int((i in r['first'])if i<4 else (len(r['first'])>1 if i==4 else not r['first']))for r in records])
 checks.append('prove force(unit,1,other('+x+','+y+'),0)')
file=D/'Choice.obl';file.write_text('\n'.join(data+checks)+'\n')
assert sha(B.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
raw=subprocess.check_output([B,'run',file])
assert json.loads(raw)['payload']['result']['all_satisfied']
save('selection.json',records);print(len(data),Counter(tuple(x['first']) for x in records),flush=True)
x,l=translate(file,sha(raw))
for i,r in enumerate(records):
 assert sorted(w for w,k in winners.items()if x['values'][k][0][i] and len(w)==len(menus[i]['best']or ()))==r['words']
batch('Selector',[(x,l)])
