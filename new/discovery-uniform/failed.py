import itertools
X,Y,x,z,t=[sum((j>>i&1)<<j for j in range(32)) for i in range(5)]
def span(V):
 s=[0]
 for v in V:s+=[a^v for a in s]
 return s
def find():
 # paired wire X|Y. Nonconstant gates can be homogeneous after affine adjustment.
 W=[X+(Y<<32),x,z,t,x<<32,z<<32,t<<32]
 S=span(W)
 def fold(a):return (a^(a>>32))&0xffffffff
 e=span([fold(j) for j in W[:4]])
 print(len(e))
 gs={u&v for u in S for v in S}
 print(len(gs))
 for g in gs:
    # collision sets with nonzero flag1
    for i,u in enumerate(e):
        mask=0xfffffffe^(fold(g)^u)
        if mask.bit_count()%2==0:continue_0=0
        if mask.bit_count()!=15:continue
        if not any((mask&v).bit_count()%2 for v in e):pass
        good={mask^(v&mask):j for j,v in enumerate(e)}
        for k,v in enumerate(S):
            for l,w in enumerate(S):
                h=fold((g^v)&w)&mask
                if h in good:
                    a,b=next((a,b) for a in range(128) for b in range(128) if S[a]&S[b]==g)
                    print(a,b,i,k,l,good[h],flush=True);return
find()
