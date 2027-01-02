"""All valid segmentations of the same positive fine trace."""
from bank import *
from atlas import choose
def edges(w,x,C,strict):
 path=run(w,x);assert all(a!=b for a,b in zip(path,path[1:]))
 out=[]
 for i in range(len(w)):
  for j in range(i+1,len(w)+1):
   s=w[i:j]
   if strict and (len(set(s))<len(s)or len(set(path[i:j+1]))<=len(s)):break
   if len(s)%2==0:continue
   h=plus(s)
   if not Q(h) or not par(path[i]&h):continue
   if strict and j>i+1 and h in s:continue
   d=1<<((j-i-1)//2)
   if literal(s,C)=={0:d,h:d}:out.append((i,j,h))
 return out
def count(w,x,C,strict):
 e=edges(w,x,C,strict)
 n=len(w);p=[1]+[0]*n;q=[0]*n+[1]
 for a,b,_ in e:p[b]+=p[a]
 for a,b,_ in e[::-1]:q[a]+=q[b]
 assert p[n]==q[0]
 return dict(total=p[n],fixed=[i for i in range(n+1)if p[i]*q[i]==p[n]],edges=[t for t in e if t[1]>t[0]+1])
def test():
 C=cocycle(S)
 table=json.loads(Path('evidence/parent.json').read_text())['32']
 u=choose(table,96)[0];v=choose(table,242)[0]
 assert run(u,96)[-1]==242 and run(v,242)[-1]==96
 assert len(set(u+v))==9
 w=(u+v)*2
 data=[count(w,96,C,i)for i in [True,False]]
 assert data[0]['edges']==[(i,i+7,32)for i in range(0,28,7)]
 assert data[0]['total']==16 and data[0]['fixed']==[0,7,14,21,28]
 assert data[1]['total']>16
 assert count(u,96,C,False)['total']==2
 assert count([32,64],96,C,False)['total']==1
 for k in range(1,17):
  y=((u+v)*8)[:k*7];z=count(y,96,C,True)
  assert z['total']==2**k and z['fixed']==list(range(0,k*7+1,7))
 print('Strict trace',len(w),'hits, parses',data[0]['total'],'unrestricted signed parses',data[1]['total'])
 blocks=[[113,49,177,211,162,83,192,113],[19,76,83,46,61,95,49,19]]
 cycle=sum(blocks,[])
 trace=run(cycle,219)
 assert trace[8]==244 and trace[-1]==219 and not pair(19,113)
 assert all(a!=b for a,b in zip(cycle,cycle[1:]+cycle[:1]))
 assert len(set(cycle))==12
 for i in [0,1]:
  z=run(blocks[i],[219,244][i]);assert len(set(z))==9
  for strict in [True,False]:
   assert count(blocks[i],z[0],C,strict)['edges']==[(0,7,[19,113][i]),(1,8,[19,113][i])]
  for w0 in [[19,113],[113,19]]:
   assert run(w0,z[0])[-1]==z[-1]
 for k in range(1,15):
  w0=(cycle*7)[:8*k];case=count(w0,219,C,True)
  assert case['total']==3**k and case['fixed']==list(range(0,k*8+1,8))
  assert case['edges']==[(8*i+j,8*i+j+7,[19,113][i%2])for i in range(k) for j in range(2)]
 print('Eight-hit boundary collision, 14 blocks, strict parses',case['total'],'minimal parses',2**14)
 save('parses',dict(forward=u,reverse=v,strict=data[0],open=data[1],blocks=blocks,trace=trace))
if __name__=='__main__':test()
