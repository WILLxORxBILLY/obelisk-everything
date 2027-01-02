"""Certified three-turn echo with a single physical comparison plane.
Decorations are installed, never returned to or queried by the issuer."""
from itertools import permutations,combinations,product as cart
from math import factorial
from route import bank
from resident import save,emit,read,diff,extract,profile,inv,native,combine,vec
from slack import add,dot,apply,product,rank
import json

def run(n):
    J,E,U=bank(n);I=inv(J);u=(1<<n)-1;X=apply(I,u)
    V=sorted(set(E+U))
    def B(a,b):return dot(apply(J,a),b)
    codes=[1,2,4,8]+([3,5] if n==6 else [3,5,10,12])
    mask=tuple(add(1<<i for i,x in enumerate(codes) if x>>k&1)for k in range(4))
    s={v:add(dot(v,w)<<k for k,w in enumerate(mask))for v in V}
    assert len(set(s.values()))==n+4 and all(0<s[v]<15 for v in V)
    assert all(dot(X,w) for w in mask)
    # Verify row formula by actual component turns over all decoration pairs.
    def T(v,p,y,t):
        h=B(v,y)^int(p!=0 and t!=0 and p!=t)
        return y^(v*h),t^(p*h)
    P=range(1,4)
    tables={}
    for a,d,p,q in cart(V,V,P,P):
        out=0
        for k,w in enumerate(mask):
            y=apply(I,w);r=dot(a,w);c=B(X,y)
            b,l=T(a,p,y,0)
            m,t=T(X,0,b,l)
            g,h=T(d,q,m,t)
            assert g^y==a*r^X*(c^r)^d*(dot(d,w)^c^((1^B(a,d)^int(p!=q))*r))
            out|=(g!=m)<<k
        tables[a,d,p,q]=out
        assert out==15^s[d]^(s[a]*(1^B(a,d)^int(p!=q)))
    # For fixed first decoration the counts factor by lane.
    counts={}
    for a,d in cart(V,V):
        K={sum(tables[a,d,p,q]==15 for q in P) for p in P}
        assert K=={int(a==d)}
        counts[a,d]=K.pop()
    total=passed=0
    for A,D in cart([E,U],repeat=2):
        for perm in permutations(D):
            total+=3**n
            r=1
            for a,d in zip(A,perm):r*=counts[a,d]
            assert r==int(A==perm)
            passed+=r
    assert total==4*factorial(n)*3**n and passed==2
    # Necessary: first four distinct nonzero 3-bit codes, as well as their complements.
    possible=[]
    for row in combinations(range(1,8),4):
        t=add(row)
        if t and t not in row:possible.append(row)
    assert not possible
    print(n,'| four mixed-effect probes',mask,'| E/U codes',[s[v]for v in V])
    print(len(tables),'local decorated triples x 4 | grouped return choices per fixed ingress assignment',total,'accepted',passed)
    short=json.load(open('routes.json'))[n//2-3]['panels'][2][1]
    shortCode=lambda v:add(dot(v,w)<<k for k,w in enumerate(short))
    pair=next((F,i,j) for F in [E,U] for i,j in combinations(range(n),2) if shortCode(F[i])==shortCode(F[j]))
    # A native control on the same occupied plane. Tag 1 for ingress. Both distinct
    # shadow polarities are possible, one per trial. The tag never enters a read.
    names=['v'+str(v)for v in V]+['p','q']
    table=[[B(a,d)for d in V]+[0,0] for a in V]+[[0]*len(V)+[0,1],[0]*len(V)+[1,0]]
    z=['model Hook {',' port '+vec(names),' compare = '+vec(vec(row)for row in table),'}','zero = other(p,p)']
    lit=lambda v,p:emit(z,'other(v'+str(v)+','+['zero','p','q','other(p,q)'][p]+')')
    wbase=[emit(z,profile(v,E)) for v in I]
    def load(x):return emit(z,profile(apply(I,x),E))
    def echo(A,D,zx,y):
        return emit(z,combine(f'other(turn({d},turn({zx},turn({a},{y}))),{y})' for a,d in zip(A,D)))
    out=[];answer=[];labels=[];first=[];again=[]
    for F in [E,U]:
        A=[lit(a,1)for a in F]
        def sample(R,probes,label):
            D=[lit(a,p)for a,p in R];zx=load(u);k=0
            for j,w in enumerate(probes):
                out.append(echo(A,D,zx,load(w)))
                delta=add(d for a,(d,q) in zip(F,R) if dot(a,w) and not(B(a,d)^int(q!=1)))
                answer.append(delta^(X*dot(u,w))^(u*dot(X,w)))
                if delta!=w:k|=1<<j
            labels.append((label,k))
            return k
        assert sample([(a,1)for a in F],mask,'honest')==0
        for j in (2,3):assert sample([(a,j if i==0 else 1)for i,a in enumerate(F)],mask,'copy')==s[F[0]]
        if F==pair[0]:
            _,i,j=pair
            R=[(a,1)for a in F];p=1+B(F[i],F[j])
            R[i]=(F[j],p);R[j]=(F[i],p)
            assert sample(R,short,'evades three')==0
            assert sample(R,mask,'caught by four')!=0
        # Only pure public data axes used for L and inverse. They strip terminal tags.
        axes=[emit(z,profile(e,E))for e in E]
        def L(y):return emit(z,combine(diff(v,y) for v in axes))
        ax=load(17)
        def probe(y):
            t=echo(A,A,ax,y)
            return emit(z,combine([t,diff(ax,L(y)),L(diff(ax,y))]))
        a=probe(load(2));first.append(a)
        again.append(probe(emit(z,combine(diff(v,a)for v in wbase))))
    read(z,'raw',out,J);read(z,'first',first,J);read(z,'again',again,J)
    t='\n'.join(z)+'\n';save('Pole'+str(n)+'.obl',t);o=native(t)
    assert extract(o,'raw',n)==answer
    assert extract(o,'first',n)==extract(o,'again',n)==[0,12]
    print('Native failing masks',labels,'| short panel transposition',pair[1:], 'on',pair[0], 'alternative polarity',p)
    print('Actual normalized repetition',extract(o,'first',n),extract(o,'again',n),'| source turns',t.count('turn('))
    return dict(mask=mask,trip=short,collision=pair,polarity=p,count=total)
if __name__=='__main__':
    for k in range(1,20):
        assert rank([((1<<k)-1)^(1<<j)for j in range(k)])==k-k%2
    save('pole.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
