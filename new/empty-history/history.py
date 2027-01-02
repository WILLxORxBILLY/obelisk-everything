"""Extract concrete resident words with the quotient renamings undone."""
from audit import load
from derive import *
T=load()
tally=json.loads((data/'census.json').read_text())
X=range(8)
def edges(g):return [(i,j)for i,j in it.combinations(X,2) if g[i]>>j&1]
def walk(i,lab=tuple(X)):
 if i==0:yield [];return
 for a,t,j,p in T[i]['edges']:
  if T[j]['distance']+1==T[i]['distance']:
   for suf in walk(j,tuple(lab[u] for u in p)):
    yield [(lab[a],lab[t])]+suf
def replay(i,word):
 g=T[i]['rows'];h=[g];basis=E.copy();frames=[basis[:]]
 for a,t in word:
  assert g[a]>>t&1
  basis[t]^=basis[a]
  def comp(x,y):return sum(p(r&y)for b,r in zip(E,h[0])if b&x)%2
  g=[sum(b*comp(x,y)for b,y in zip(E,basis))for x in basis]
  h.append(g);frames.append(basis[:])
 return h,frames
def native(i,word,tag):
 h,frames=replay(i,word)
 lines=['model Resident { port [p0,p1,p2,p3,p4,p5,p6,p7]','compare = '+vec(h[0])+' }',
        'read zero = '+vec([0]*8)]
 tests=[];terms=['p'+str(i)for i in X]
 for step,g in enumerate(h):
  if step:
   a,t=word[step-1];terms[t]=f'turn({terms[a]},{terms[t]})'
  lines+=['case bank'+str(step)+' = '+vec(terms)]
  for j in X:
   key=f'e{step}_{j}';lines+=['read '+key+' = '+vec(g[j]>>k&1 for k in X)]
   tests.append((True,f'force(zero,0,other({key},compare({terms[j]},bank{step})),0)'))
 checks(tag,lines,tests)
 return h
def main():
 i=tally['tree'];words=list(walk(i));assert len(words)==len(set(map(tuple,words)))==85
 n=tally['largest_group']
 sortcube=next(p for p in it.permutations(X) if tuple(sum(((G[a]>>b)&1)<<j for j,b in enumerate(p)) for a in p)==tuple(T[0]['rows']))
 paths={}
 for r,w,tag in [(i,words[0],'Tree'),(n,next(walk(n)),'Dense'),(0,[(0,1),(0,1)],'Twice')]:
  h=native(r,w,tag)
  assert any(tuple(sum(((G[a]>>b)&1)<<j for j,b in enumerate(p))for a in p)==tuple(h[-1]) for p in it.permutations(X))
  paths[tag]=dict(word=w,tables=h)
 counts=Counter()
 for word in words:
  h,_=replay(i,word)
  m=sum(g[a].bit_count()%2==0 for (a,j),g in zip(word,h))
  assert m%2==1
  counts[m]+=1
 save('paths',dict(paths=paths,tree_shortest=words,even_actor_hits=counts))
 print('tree first',dict(Counter(w[0]for w in words)),'even-degree counts',counts)
if __name__=='__main__':
 from collections import Counter
 main()
