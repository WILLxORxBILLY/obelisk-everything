# Basis centered at the common ideal. Sets give XOR sums, -1 denotes constant 1.
def encoder(a,b,c):
 assert a>=b>=c>=1
 t=b-c
 gates=[]; cols=[{i} for i in range(a+b)]
 def mul(u,v):
  gates.append((u,v));return {a+b+len(gates)-1}
 U=cols[:a];V=cols[a:a+b]
 shared=[u^v for u,v in zip(U,V)]+U[b:]
 flags=[]
 # 5 matched bits, 2 gates and 2 flags, saving three output bits.
 blocks=min(t//3,(c-int(t%3!=0))//2)
 if t%3==0 and 2*blocks==c and 3*blocks<t:blocks-=1
 blocks=max(0,blocks)
 for i in range(blocks):
  x,y,_,w,t0=U[5*i:5*i+5]
  z2,w2=V[5*i+2:5*i+4]
  g=mul(y^z2,{-1}^x^w2)
  h=mul(g^x^w,{-1}^t0^z2)
  flags.extend([g^x,h^t0])
 n=5*blocks; rest=t-3*blocks
 if rest:
  flag=set()
  for j,w in enumerate(V[n:n+rest+1]):
   flag=flag^w^(mul(flag,w) if j else set())
  flags.append(flag);n+=rest+1
 flags+=V[n:]
 assert len(flags)==c
 return gates,shared+flags
def evalw(a,b,gates,out,u,v):
 X=[(u>>i)&1 for i in range(a)]+[(v>>i)&1 for i in range(b)]
 def xor(S):return sum(1 if i==-1 else X[i] for i in S)%2
 for A,B in gates:X.append(xor(A)&xor(B))
 return sum(xor(S)<<i for i,S in enumerate(out))
if __name__=='__main__':
 total=0; words=0; tight=0
 for b in range(1,13):
  for a in [b,b+1]:
   for c in range(1,b+1):
    g,out=encoder(a,b,c)
    assert len(out)==a+c
    size=len({evalw(a,b,g,out,u,0) for u in range(1<<a)}|{evalw(a,b,g,out,0,v) for v in range(1<<b)})
    assert size==2**a+2**b-1,(a,b,c,size)
    assert (b-c==0 and not g) or len(g)>0 and b-c<=2*len(g)-1
    if not g or len(g)==(b-c+2)//2 or (a==b and c==1 and len(g)==b-1):tight+=1
    words+=size;total+=1
 print('full alphabet tests, input records, matching combined bounds:',total,words,tight)
 for b,c in [(2,1),(5,2),(7,3),(10,4),(5,1)]:
  g,out=encoder(b,b,c);print('level',b,'bits',b+c,'gates',len(g),'lower',max((b-c+2)//2,(b-1 if c==1 else 0)))
