"""Search shortest distinct-actor loops in abstract coordinates. Embed from native contacts."""
from layers import *
from functools import reduce
from itertools import permutations
from operator import xor
def words(w,k,used,s):
 # First independent labels are basis axes in order of encounter.
 if len(w)==7:
  if s and s not in w and k==4:yield w+[s]
  return
 for a in range(1,min(16,(1<<k)+1)):
  if a not in w and not (used>>(s^a))&1:yield from words(w+[a],max(k,a.bit_length()),used|(1<<(s^a)),s^a)
def abstract():
 bank=list(words([1],1,3,1))
 for d in range(1,64):
  t=[0]*16
  for i,(a,b) in enumerate(combinations(range(4),2)):
   if d>>i&1:t[1<<a]|=1<<b;t[1<<b]|=1<<a
  for x in range(1,16):t[x]=t[x&-x]^t[x^(x&-x)]
  b=lambda a,v:(t[a]&v).bit_count()%2
  for w in bank:
   # Test identity against a basis of all linear functionals, even if the span is degenerate.
   def delta(j):
    m=0
    for a in w:
     if (a>>j&1)^b(a,m):m^=a
    return m
   if any(map(delta,range(4))):continue
   R=pull(w,b)
   if not any(all((h&r).bit_count()%2 for r in R)for h in range(1,16,2)):continue
   axes={0:0}
   for x in R:
    if x not in axes:
     axes.update({y^x:z^len(axes) for y,z in axes.items()})
   assert len(axes)==16
   # Relabel the span by an isometry fixing the gate multiset.
   for v in permutations(sorted(set(R)),4):
    if v[0]in w:continue
    U=[reduce(xor,(a for i,a in enumerate(v) if axes[x]>>i&1),0)for x in range(16)]
    if len(set(U))<16 or sorted(U[x]for x in R)!=sorted(R):continue
    if any(b(x,y)!=b(U[x],U[y])for x in w for y in w):continue
    other=[U[x]for x in w]
    if 1 not in other:return w,other,t,len(bank)
 raise AssertionError
def pull(w,B):
 return [action(w[:i][::-1],a,B)[0][-1]for i,a in enumerate(w)]
def main():
 D,c,B=load();Q=D['charge'];g=[D['rows'][e]for e in E]
 u,v,t,n=abstract()
 for extra in combinations(E,3):
  basis=[c,*extra];M=[reduce(xor,(x for i,x in enumerate(basis) if j>>i&1),0)for j in range(16)]
  if len(set(M))<16 or any(B(M[x],M[y])!=(t[x]&y).bit_count()%2 for x,y in combinations(range(16),2)):continue
  L=[[M[x]for x in w]for w in [u,v]]
  if all(Q[x]==Q[y] for x,y in zip(*L)):break
 else:raise AssertionError
 print('candidate shapes',n,'embedding',basis)
 V=range(256);R=[pull(w,B)for w in L];assert sorted(R[0])==sorted(R[1])
 assert L[0][0]==c and c not in L[1] and all(len(set(w))==8 for w in L)
 A=[[action(w,x,B) for x in V]for w in L]
 count=[len(hot)for path,hot in A[0]]
 H=[x for x in V if count[x]==8]
 assert len(H)==16
 for x in V:
  for i,w in enumerate(L):
   path,hot=A[i][x]
   assert path[-1]==x and len(hot)==count[x]
   assert [B(k,x)for k in R[i]]==[int(a in hot)for a in w]
  if x in H:
   assert all(len(set(Z[x][0][:-1]))==8 for Z in A)
   records=[]
   for w,Z in zip(L,A):
    allv=w+Z[x][0]
    records.append(([Q[y]for y in allv],[B(a,b)for a in allv for b in allv]))
   assert records[0]==records[1]
 assert [u,v]==[[1,2,4,8,3,9,14,11],[7,4,2,14,3,9,8,13]]
 for a in X:
  assert -2*sum(h*(-1)**B(a,x)for x,h in enumerate(count))==256*R[0].count(a)
 # Also test abstract identities on every possible initial functional and charge choice.
 b=lambda i,j:(t[i]&j).bit_count()%2
 assert t[1]==14 and all(t[i]==1 for i in (2,4,8))
 for f in range(16):
  for w in [u,v]:
   s=0
   for a in w:
    hot=((f&a).bit_count()%2)^b(a,s)
    if f==1:assert hot
    if hot:s^=a
   assert s==0
 for q in [0,1]:
  def Q4(a):return (a&1)*q^(((a>>1).bit_count()%2)*(1-(a&1)))
  assert list(map(Q4,u))==list(map(Q4,v))
 # Complete endpoint tests, and actually recover every gate from native turn
 # and compare on its own input before summing total movements.
 h=head(g)+['read bank0 = '+vec([0]*256)];ts=[]
 for i,w in enumerate(L):
  for j in range(9):
   h.append(f'case w{i}_{j} = '+vec(termword(w[:j],f'a{x}')for x in V))
   if j<8:
    h.append(f'read b{i}_{j} = compare(a{w[j]},w{i}_{j})')
    ts.append((True,f'force(bank0,0,other(b{i}_{j},compare(a{R[i][j]},w{i}_0)),0)'))
  for e in E:ts.append((True,f'force(bank0,0,other(compare(a{e},w{i}_8),compare(a{e},w{i}_0)),0)'))
 for j,k in enumerate(R[0]):
  q=R[1].index(k)
  ts.append((True,f'force(bank0,0,other(b0_{j},b1_{q}),0)'))
 ts.append((False,'force(bank0,0,other(b0_0,b1_0),0)'))
 checks('TwinMaps',h,ts)
 # Read all 17 x 17 comparisons and prove paired equality on every hot launch.
 h=head(g)+['read pair0 = [0,0]'];ts=[]
 for x in H:
  labels=[[f'a{a}'for a in w]+[termword(w[:j],f'a{x}')for j in range(9)]for w in L]
  # Test each full row in a 17-column bank for both histories.
  for i,row in enumerate(labels):h+=[f'case z{x}_{i} = '+vec(row)]
  for j,(a,b)in enumerate(zip(*labels)):
   ts.append((True,f'force(silent,0,other(compare({a},z{x}_0),compare({b},z{x}_1)),0)'))
 h.append('read silent = '+vec([0]*17))
 checks('TwinGram',h,ts)
 # Two actual words, plus empty control at exactly the same initial probe.
 x=H[0];h=head(g)+['case last = '+vec(termword(w,f'a{x}')for w in [*L,[]]),
     'read isFirst = [1,0,0]','read fired = [1,1,0]','read hits = [8,8,0]']
 names=[f'o{j}' for j in range(8)]
 h+=[f'read o{j} = compare(a{e},last)' for j,e in enumerate(E)]
 checks('First',h,[(False,f'covers({vec(names)},fired)'),(False,'covers([hits],isFirst)'),
    (False,'force(hits,8,isFirst,1)'),(False,'force(hits,8,isFirst,0)'),(True,'force(hits,8,fired,1)')])
 print('words',L,'gates',R,'all hot',H,'distribution',dict(Counter(count)))
 save('twins',dict(words=L,pulled=R,paths=[[p for p,h in Z]for Z in A],counts=count,hot=H,abstract=[u,v],basis=basis))
if __name__=='__main__':main()
