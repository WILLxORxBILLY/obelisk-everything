from pathlib import Path as P
import re,collections
src=P('../open-probs-filed/P02-c4-helix-paulis-ext/CarbonHelixProbe.lean').read_text()
def read(s,n):
 it=iter(re.findall(r'\.(?:empty|leaf(?:16)?|branch)|\d+',s.split('def chTrie'+str(n)+' :')[1].split(':=',1)[1]))
 d={}
 def rec(k):
  t=next(it)
  if t=='.empty':return
  if t=='.branch':
   rec(k+'0');rec(k+'1');return
  assert t in ('.leaf','.leaf16') and len(k)==n,(t,k)
  if n==20:d[k]=int(next(it)),int(next(it))
  else:
   v=int(next(it))
   for i in range(16):
    x=v>>(8*i)&255;d[k+format(i,'04b')[::-1]]=x%8,x//8
 rec('')
 return d
a=read(src,20); b=read(P('FinalTail.lean').read_text(),16)
print(len(a),len(b),len(a.keys()^b.keys()),sum(x!=b.get(k) for k,x in a.items()),sum(x[0]!=b.get(k,[-1])[0] for k,x in a.items()))
for d in [a,b]:print(collections.Counter(x[0] for x in d.values()),max(x[1] for x in d.values()))
