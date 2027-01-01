"""Checked chart compiler. Slot 7 receives the request. Product order is right."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from route import *
def load():
    charts={}
    for line in open('charts.txt'):
        tag,a,x,w=line.split()
        charts[tag,int(a),int(x)]=[(int(i),int(j))for i,j in zip(w[::2],w[1::2])]
    assert sorted(charts)==[(t,a,x) for t in tags for a,x in cases(t)]
    return charts
charts=load()
def probes(V,a):
    X=V[7];A=V[a]
    candidates=[(u,mask(u,V)) for u in range(1,512) if not u&128]
    masks=[(u,v)for u,v in candidates if hit(A,v)]
    ok=[]
    rivals=[r for i,r in enumerate(V) if i not in (a,7) and (hit(r,X) or hit(r,A))]
    for (i,u),(j,v) in combinations(masks,2):
        if i&j==0 and all(not(hit(r,u) and hit(r,v))for r in rivals):
            ok.append(((i|j).bit_count(),i,j,hit(X,u)+2*hit(X,v)))
    return min(ok),min(t for t in ok if not t[-1])
def moves(V):
    return [(i,j)for i,x in enumerate(V)for j,y in enumerate(V)if hit(x,y)]
def star(V):
    return sum(hit(x,V[7])<<i for i,x in enumerate(V))
def panel(V,p):
    return (star(V)&p[1]).bit_count()%2+2*((star(V)&p[2]).bit_count()%2)
def bank(t,a,x):
    V=enter(t,0);V[7]=x
    return V
def proposals(V,a,p):
    # base row is no change, then all positive writes. Destination, actor not given to decoder.
    seen=[]
    for pair in [None]+moves(V):
        W=V[:]
        if pair:move(W,*pair)
        seen.append((pair,star(W),panel(W,p),int(pair==(a,7))))
    assert [r[2] for r in seen if r[3]]==[3-panel(V,p)]
    assert all((r[2]==3-panel(V,p))==r[3] for r in seen)
    return seen
def signed_move(V,i,j,rev=False,expected=1):
    assert hit(V[i],V[j])==expected
    V[j]=mul(V[j],inv(V[i]) if rev else V[i])
def stage(V,a,p):
    W=V[:]
    for n,(i,j)in enumerate(p):
        assert j not in (7,a)
        signed_move(W,i,j,i==7 and hit(W[a],W[j]),int(n!=len(p)-1))
        assert W[j]&255
    J=p[-1][1]
    assert W[7]&255==W[J]&255 and W[7]==V[7] and W[a]==V[a]
    group=[a,7,J]
    assert all(not hit(W[i],W[j])for i in group for j in range(9)if j not in group)
    return W
def teardown(W,a,p):
    # Undo Y <- YX using X^{-1}=A(XA)^{-1} in that order, or X=(XA)A if the preparation used its inverse.
    swaps=0
    for n,(i,j) in enumerate(reversed(p)):
        if i!=7:signed_move(W,i,j,True,int(n!=0))
        elif hit(W[a],W[j]):
            signed_move(W,a,j);signed_move(W,7,j,True)
        else:
            signed_move(W,7,j);signed_move(W,a,j);swaps+=1
    return swaps
def inverse(W,a,p):
    # Reverse the charted operation itself. Determine the substitution order
    # from the comparison with A just before the original X shear.
    Q=grades(W);Q[7]^=Q[a]
    order=[]
    for n,(i,j) in enumerate(p):
        order.append(bool(i==7 and hit(Q[a],Q[j])))
        Q[j]^=Q[i]
    for n,(i,j) in enumerate(p):
        if i!=7:signed_move(W,i,j,False,int(n!=len(p)-1))
        elif order[n]:
            signed_move(W,a,j,True);signed_move(W,7,j,True)
        else:
            signed_move(W,7,j);signed_move(W,a,j,True)
    J=p[-1][1]
    assert hit(W[7],W[J])
    signed_move(W,a,7,True)
    assert not hit(W[7],W[J])
    for n in reversed(range(len(p))):
        i,j=p[n]
        signed_move(W,i,j,not order[n],int(n!=len(p)-1))

def isolate(V,a,p,fault=0):
    W=stage(V,a,p)
    J=p[-1][1]
    offset=(W[J]^W[7])>>8
    assert offset<=1 and not hit(W[J],W[7])
    move(W,a,7)
    W[7]^=fault<<8
    assert hit(W[J],W[7])
    delta=mul(inv(mul(W[J],W[a])),W[7])^(offset<<8)
    assert delta==fault<<8
    W[7]^=delta
    swaps=teardown(W,a,p)
    return W,swaps,offset
def cleancheck():
    db=[];readings=Counter()
    for (t,a,x),p in charts.items():
        V=bank(t,a,x);short,cold=probes(V,a);Q=stage(V,a,p)
        assert sum(i==7 for i,j in p)==1
        R=V[:];move(R,a,7)
        count=[]
        for U in [V,R]:
            for m in [short,cold]:
                variants=proposals(U,a,m)
                assert set(y[2] for y in variants)==set(range(4))
            count.append(len(variants))
        out,f,c=isolate(V,a,p);assert out==R
        J=p[-1][1]
        # Require one incidence with current A and victim X, given held J:
        # check an entire finite closed system in corecheck.py
        db.append(dict(tag=t,a=a,x=x,start=grades(V),prepared=grades(Q),j=J,path=p,swap=f,offset=c,
                       short=short,cold=cold,counts=count))
        for m in range(256):
            U=enter(t,m)
            # target grade forced by the prefix, orientation transported by character
            U[7]=x^((m>>7)<<8)
            for fault in (0,1):
                out,g,c2=isolate(U,a,p,fault)
                T=U[:];move(T,a,7)
                assert out==T and g==f and c2==c
                inverse(out,a,p);assert out==U
                readings['signed']+=1
    print('windows',len(db),'signed cases',readings['signed'],'proposals',sum(sum(r['counts'])for r in db))
    for k in ['short','cold','path','swap','offset']:
        print(k,sorted(Counter((len(r[k])if k=='path'else r[k][0]if k in ('short','cold')else r[k])for r in db).items()))
    for tag,n in product(tags,[2,16,44]):
        vals=[];stops=0
        _,C,F,R=compile0(n)
        for w,P in language(n).items():
            V=enter(tag,0);original=V[:];I=[grades(V).index(h) for h in H]
            cost=swaps=0;rank=C['']
            for l in w:
                i=int(l);a=I[i];rank=F[rank,i]
                if i==4:
                    assert not hit(V[a],V[7]);stops+=1;continue
                p=charts[tag,a,V[7]&255]
                U,f,c=isolate(V,a,p)
                move(V,a,7);assert V==U and rank[0]==V[7]&255
                cost+=2*len(p)+2;swaps+=f
            assert V[7]^original[7]==P<<8
            vals.append((cost,swaps))
            # Rebuild inverse instruction list from grade + local index alone.
            while rank in R:
                rank,i=R[rank]
                if i==4:assert not hit(V[I[i]],V[7]);continue
                a=I[i];inverse(V,a,charts[tag,a,rank[0]])
                assert rank[0]==V[7]&255
            assert original==V
            exitbank(tag,V);assert V==roots(tag,0)
        print(tag,n,'forward structural and order swaps',[(min(c),max(c))for c in zip(*vals)],'refusals',stops)
    return db
if __name__=='__main__':
    s=json.dumps(cleancheck(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:open('windows.json','w').write(s)
    assert open('windows.json').read()==s
