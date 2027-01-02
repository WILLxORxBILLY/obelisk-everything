from native import run
def bit(i):return 1<<i
def nz(r):
 while r:
  u=r&-r
  yield u.bit_length()-1
  r^=u
def act(A,v):
 y=0
 for x in nz(v):y^=A[x]
 return y
def square(A):return [act(A,a) for a in A]
def insert(b,v):
 while v:
  i=v.bit_length()-1
  if i not in b:b[i]=v;return True
  v^=b[i]
 return False
def base(n):
 A=[0]*(7*n)
 for i in range(n):
  a=7*i
  u=[a,a+1,a+2,a+3,a+5,a+6,7*((i-1)%n)+5,7*((i-1)%n)+6]
  v=[a+3,a+4]
  for x in u:
   for y in v:A[x]^=bit(y);A[y]^=bit(x)
 assert square(A)==A
 return A
def augment(P,n,k):
 if k==0:return P.copy()
 A=P.copy()
 for i in range(n):
  j=(i+(n>>(k+1)))%n
  for r in range(3):
   for s in range(3):
    if r==s:continue
    x=7*i+r;y=7*j+s
    A[x]^=bit(y);A[y]^=bit(x)
 return A
def checkgraph(A):
 assert all((r>>i)&1==0 and bin(r).count("1")%2==0 and bin(r).count("1")<=8 for i,r in enumerate(A))
 assert all(A[j]>>i&1 for i,r in enumerate(A) for j in nz(r))
 unseen=(1<<len(A))-2;front=1
 while front:
  f=0
  for i in nz(front):f|=A[i]
  front=unseen&f;unseen^=front
 assert not unseen
def model(K):
 n=2**(K+1);P=base(n)
 graphs=[augment(P,n,k) for k in range(K+1)]
 for i,A in enumerate(graphs):
  checkgraph(A);assert square(A)==graphs[max(i-1,0)]
  assert {bin(x).count("1") for x in A}==({2,4,8} if not i else {4,6,8})
 b={};v=1
 while insert(b,v):v=act(graphs[-1],v)
 assert len(b)==2**K+1
 b2={}
 for G in graphs:assert insert(b2,G[0])
 count=0
 for G in graphs[1:]:count|=G[0]
 assert bin(count).count("1")==2+4*K
 print(K,len(P),len(b),len(b2),bin(count).count("1"))
 return graphs
def main():
 print('depth vertices rank(power orbit) rank(time rows) distinct neighbors of a in past')
 for K in range(1,10):G=model(K)
 # Each level of this smaller graph is a distinct whole-world record.
 G=model(7);n=len(G)
 # The final merger in the 28-vertex world.
 P,N=model(1)
 ys=[P,N];records=[list(nz(square(x)[0])) for x in ys]
 assert P!=N and square(P)==square(N)
 r=run('erasures',[('finite',dict(records=records,targets=[0,1],probes=[[int(bin(A[0]).count("1")==6) for A in ys]])),('finite',dict(records=[int(i==0) for i in range(n)],targets=list(range(n)),actions=[[max(0,i-1) for i in range(n)]]))])
 assert r[0]['repair']['minimum']==1 and r[1]['memory']['states']==n
if __name__=='__main__':main()
