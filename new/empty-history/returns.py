"""Discover cycles on three current slots by the native-derived local update."""
from derive import *
rule=json.loads((data/'law.json').read_text())['table']
def paths(g,n):
 def go(r,v,w):
  if len(w)==n:
   if v==[1,2,4] and w[-1]!=(0,1):
    assert r==g
    yield w
   return
  for i,j in it.permutations(range(3),2):
   if not w and (i,j)!=(0,1) or w and w[-1]==(i,j):continue
   hot=(r[i]>>j)&1
   if not hot:continue
   k=3-i-j
   b=rule[(r[j]>>k&1)+2*(r[i]>>k&1)+4*hot]
   t=r.copy();x=v.copy();x[j]^=x[i]
   if b!=(r[j]>>k&1):t[j]^=1<<k;t[k]^=1<<j
   yield from go(t,x,w+[(i,j)])
 yield from go(g,[1,2,4],[])
def main():
 cases=[];charged=[v for v in V if src['q'][v]]
 for name,g in [('Out',[6,1,1]),('In',[2,5,2]),('Tri',[6,5,3])]:
  u=next(t for t in it.permutations(charged,3) if reduce(xor,t) and
   [sum(B(x,y)<<i for i,y in enumerate(t)) for x in t]==g)
  words=[];lines=head+['case bank = [p0,p1,p2,p3,p4,p5,p6,p7]','read zero = '+vec([0]*8),'read nil = [0]']
  tests=[]
  for n in range(1,8):
   w=next(paths(g,n),None)
   if n<4:
    assert w is None
    continue
   terms=list(map(expr,u));words.append(w)
   for step,(i,j) in enumerate(w):
    k=f'x{n}_{step}'
    lines+=['case '+k+' = ['+terms[j]+']']
    tests.append((True,f'force(nil,0,compare({terms[i]},{k}),1)'))
    terms[j]=f'turn({terms[i]},{terms[j]})'
   for x,e in zip(u,terms):
    tests.append((True,f'force(zero,0,other(compare({e},bank),compare({expr(x)},bank)),0)'))
  checks('Return'+name,lines,tests)
  cases.append(dict(name=name,rows=g,embedded=u,words=words))
 save('returns',cases)
 for c in cases:print(c['name'],c['embedded'],[' '.join(f'{a}{b}'for a,b in w)for w in c['words']])
if __name__=='__main__':main()
