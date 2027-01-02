from spin import *
rng=np.random.default_rng(2); part=int(sys.argv[1]); w=[0]*5; cnt=0; exact=0; tot=0; right=[]
tri=[(a,b,c) for a in range(2,9) for b in range(2,9) for c in range(2,9) if (a+b+c)%2==0 and a<b+c and b<a+c and c<a+b and a*b*c<=200]
for t,(a,b,c) in enumerate(tri):
    if t%3!=part: continue
    ns=[2,a,b,c]; V,JJ=code(ns); k=V.shape[1]; assert k==2,(ns,k); I=np.eye(2); K=[]
    for i in(1,2,3): K.append(V.conj().T@(2*sum(JJ[0][x]@JJ[i][x] for x in range(3)))@V+I/2)
    n=(a,b,c); w[0]=max(w[0],np.abs(sum(K)).max()); w[1]=max(w[1],max(np.abs(K[i]@K[i]-n[i]**2/4*I).max() for i in range(3)))
    w[2]=max(w[2],np.abs(K[0]@K[2]+K[2]@K[0]-(b*b-a*a-c*c)/4*I).max()); s=(a+b+c)/2; ar2=s*(s-a)*(s-b)*(s-c); w[3]=max(w[3],np.abs(com(K[0],K[2])@com(K[0],K[2])+ar2*I).max())
    if b*b==a*a+c*c: right.append((a,b,c))
    for A in cuts(4):
        tot+=1; r=areaop(V,ns,A,rng,harlow=1)
        if r is None: continue
        exact+=1
        if len(A)==2: i=A[1]-1; ok=r[1]==[round(math.log2(n[i]-1),4)+0,round(math.log2(n[i]+1),4)] and np.abs(r[0]-(math.log2(n[i]**2-1)/2*I+math.log2((n[i]+1)/(n[i]-1))/n[i]*K[i])).max()<1e-6
        else: ok=r[1]==[round(math.log2(ns[A[0]]),4)]
        w[4]+=not ok
    cnt+=1
print("part",part,"triangles",cnt,"| cuts exact",exact,"of",tot,"| wrong area operators",w[4],"| errors: sum %.0e, squares %.0e, cosine law %.0e, commutator^2+Area^2 %.0e"%tuple(w[:4]),"| right angle at K2,K4:",right)
