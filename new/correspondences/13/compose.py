"""Full composite checks. The late fault is applied AFTER collecting the answer."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from carrier import *
def switch(V,i,j,d):
 assert not hit(V[i],V[j])
 if d:V[i],V[j]=cross((V[i],V[j]),0)
def check(tag,m,w,s,f,late):
 R=roots(tag,m)
 V=enter(tag,m)
 n=N(tag); a=6
 assert mul(V[n],V[n])==256 and hit(V[7],V[n])
 x=V[7]
 U=V[:];gate(U,w,f)
 answer=s^f
 assert U[7]==x^(answer<<8)
 # A. Genuine A child, both correction tariffs and outsider trick
 for kind in ['central','ABC','NN']:
    T=V[:];born(T,7,a);gate(T,w,f)
    t=mul(inv(T[9]),mul(T[7],T[a]))
    assert t==answer<<8
    T[7]^=late<<8
    if t:
        if kind=='central':T[7]^=256
        else:
            for actor in ([n,n] if kind=='NN' else [6,1,8]*2):
                move(T,actor,7)
    assert (T[9]!=mul(T[7],T[a]))==bool(late)
    if late: # guarded compare refuses, emergency recovery in a protected suffix
        for _ in range(2):move(T,n,7)
    close(T,7,a)
    assert T==V
    exitbank(tag,T);assert T==R
 # B. single equal-grade alignment, with either repeated or inverse N
 T=V[:];born(T,7,n);gate(T,w,f);move(T,n,7)
 assert hit(T[n],T[7]) and T[-1]^T[7]==answer<<8
 t=(T[-1]^T[7])>>8
 T[7]^=late<<8
 move(T,n,7,not t)
 assert T[7]==x^(late<<8)
 if late:move(T,n,7);move(T,n,7)
 close(T,7,n);exitbank(tag,T);assert T==R
 # C. temporal readings on the same restored target. F19 swaps only.
 i,j,p=(3,4,0) if tag=='E' else (0,4,6)
 T=V[:];assert hit(T[i],T[p])==0 and hit(T[j],T[p])==1
 switch(T,i,j,T[7]>>8)
 gate(T,w,f)
 switch(T,i,j,T[7]>>8)
 t=hit(T[i],T[p]);assert t==answer
 switch(T,i,j,t)
 assert T==U
 T[7]^=late<<8
 if t:move(T,n,7);move(T,n,7)
 exitbank(tag,T)
 # Original junction closes with a late fault. No target guard remains.
 assert T==R[:7]+[R[7]^(late<<8)]
def combined(tag,w,s,f):
 T=enter(tag,0);V=T[:]
 a,b=pair(tag)
 born(T,7,6) # index 9
 for i,j in [(b,a),(a,10),(10,b),(11,10)]:born(T,i,j)
 I=[a,b,12,13,11,10]
 C=tuple(T[i] for i in I)
 assert C==prepared(T[a],T[b])
 for k,j in enumerate(w):
    if k==4:assert not hit(T[7],T[grades(T).index(H[4])])
    move(T,grades(T).index(H[j]),7)
    for d in data['letters'][j]:
        i=int(d);u,v=I[i:i+2]
        T[u],T[v]=cross((T[u],T[v]),0)
 T[7]^=f<<8
 raw=tuple(T[i] for i in I)
 sign=mul(inv(T[9]),mul(T[7],T[6]))
 assert sign==(s^f)<<8 and hit(raw[0],raw[3])==s
 node=policy['0'+str(s)][2]
 while isinstance(node,list):node=node[1+central(raw,node[0])]
 for d in node:
    i=int(d);u,v=I[i:i+2]
    T[u],T[v]=cross((T[u],T[v]),0)
 assert tuple(T[i] for i in I)==C
 for i,j in [(11,10),(10,b),(a,10),(b,a)]:close(T,i,j)
 if sign:move(T,N(tag),7);move(T,N(tag),7)
 close(T,7,6)
 assert T==V
 exitbank(tag,T);assert T==roots(tag,0)
def laws():
 # Classification of birth tables on the four signed input pairs.
 forms=Counter()
 for t in product(range(2),repeat=4):
    left=all(t[i]^t[i^2] for i in range(4))
    right=all(t[i]^t[i^1] for i in range(4))
    forms[left,right]+=1
    assert left==all(t[2*a+b]^t[2*(a^d)+b]==d for a,b,d in product(range(2),repeat=3))
 assert forms[True,True]==2 and forms[True,False]==2
 print('binding tables',sorted(forms.items()))
 # Compare against the joint replay's hyperbolic section
 pairs=[(6,33),(9,18),(105,106),(151,255)]
 def coc(x,y):return sum(hit(x,a)*hit(y,b) for a,b in pairs)%2
 def diff(x,y):return coc(x,y)^(mul(x,y)>>8)
 d=[sum(diff(1<<i,1<<j) for i,j in combinations(range(8),2) if x>>i&x>>j&1)%2 for x in range(256)]
 assert all(diff(i,j)==d[i]^d[j]^d[i^j] for i,j in product(range(256),repeat=2))
 # adversarial equality and provenance. Last fault after read passes outer closure.
 for tag in tags:
    V=enter(tag,0)
    for w,s in words():
        for pos in range(8):
            for c in [0,1,2]:
                v=V[:];h=H[w[pos]];i=grades(v).index(h)
                for j,k in enumerate(w):
                    m=grades(v).index(H[k]);A=v[m]
                    if j==pos:
                        b=V[5];A=mul(mul(A,b),b) # identical by another construction
                        if c:A^=256
                    elif c==2 and m==i:A^=256
                    assert hit(v[7],A);v[7]=mul(v[7],A)
                assert v[7]^V[7]==(s^(c==1))<<8
    # right positive replay instead of inverse
    U=V[:]
    for i,j in reversed(ops[tag]):move(U,i,j)
    move(U,6,8,t=0)
    print(tag,'incorrect forward undo sign mask',sum((a^b)>>8<<i for i,(a,b) in enumerate(zip(U,roots(tag,0)+[mul(*roots(tag,0)[:2])]))))
    assert U[:8]!=roots(tag,0) or U[8]!=mul(U[0],U[1])
 print('PASS section conversion and 2112 occurrence substitutions')
def repeated(tag):
 C=Counter()
 for w,s in words():
    for v,t in words():
        for f,g in product(range(2),repeat=2):
            R=enter(tag,255);V=R[:];born(V,7,6)
            for word,fault,expect in [(w,f,s^f),(v,g,s^f^t^g)]:
                gate(V,word,fault)
                bit=mul(inv(V[9]),mul(V[7],V[6]))>>8
                assert bit==expect
            if bit:move(V,N(tag),7);move(V,N(tag),7)
            close(V,7,6);assert V==R
            exitbank(tag,V);assert V==roots(tag,255)
            C[s^f,t^g]+=1
 return sorted(C.items())
if __name__=='__main__':
 policy=json.load(open('cleanup.json'))
 laws()
 W=words()
 assert len(W)==44 and sum(len(set(w[:4]))==4 for w,s in W)==16
 for tag in tags:
    print(tag,'two-block pairs',repeated(tag))
    for w,s in W:
        for f in range(2):combined(tag,w,s,f)
        for m,f,late in product(range(256),range(2),range(2)):
            check(tag,m,w,s,f,late)
 print('PASS 90112 worlds x 5 tariffs, 176 combined carrier runs')
