from connected import square,nz,bit,act
def example(k):
 m=2**(k-1);d=m+1;n=2*d
 def pair(x,y):
  return ((x&y&1)+sum((y>>(2*d-1-i))&1 for i in nz(x)))%2
 def shift(x):
  return (x&~(bit(m)|bit(2*d-1)))<<1
 E=[1,1^bit(2*d-1)]
 for i in range(1,d):
  x=E.pop();a=bit(i);b=bit(2*d-1-i)
  E.extend([x^a,x^b,x^a^b])
 assert all(pair(a,b)==int(i==j) for i,a in enumerate(E) for j,b in enumerate(E))
 A=[sum(bit(i) for i,x in enumerate(E) if pair(x,shift(y))) for y in E]
 assert all((x>>i)&1==0 and bin(x).count("1")%2==0 and all(A[j]>>i&1 for j in nz(x)) for i,x in enumerate(A))
 reached=front=1
 while front:
  z=0
  for i in nz(front):z|=A[i]
  front=z&~reached;reached|=front
 assert reached==bit(n)-1
 unions=[0]*n
 for j in range(k):
  unions=[x|y for x,y in zip(unions,A)]
  if j==k-1:assert any(A)
  A=square(A)
 assert not any(A)
 # separate cycle, degree two, exact lifetime count
 L=2**(k+1);C=[bit((i-1)%L)|bit((i+1)%L) for i in range(L)]
 u=0
 for j in range(k):
  u|=C[0];C=square(C)
 assert not any(C) and bin(u).count('1')==2*k
 print(k,n,L,bin(u).count('1'))
print('depth smallest_component cycle_size contacts')
for k in range(1,9):example(k)
