"""Single live signed service. Integer signs are affine functions of the eight arbitrary root orientations."""
from service import *
from front import faults,err
from stream import record,actual,marked,advance,back,restore
def original(t):
    return [(x,2<<i)for i,x in enumerate(begin(dict(tag='EU'[t],h=67))[:8])]
def shear(V,i,j,undo=False,quiet=False):
    assert B(V[i][0],V[j][0])==1-int(quiet)
    V[j]=mul(V[j],inv(V[i]) if undo else V[i])
def birth(V,i,j):
    assert B(V[i][0],V[j][0])
    V.append(mul(V[i],V[j]))
def close(V,i,j):
    assert V[-1]==mul(V[i],V[j]);V.pop()
def install(t,p):
    V=original(t)
    birth(V,0,1);shear(V,6,8,quiet=True)
    for i,j in ops[t]:shear(V,i,j)
    assert grades(V)==O[t]
    for a,b in p['pairs']:birth(V,a,b)
    assert grades(V)==p['grades']
    return V
def discharge(t,V,p):
    for a,b in p['pairs'][::-1]:close(V,a,b)
    for i,j in ops[t][::-1]:shear(V,i,j,undo=True)
    shear(V,6,8,True,True);close(V,0,1)
    assert V==original(t)
def marker(V,p):
    return tuple(reduce(xor,(V[j][1]for j in p['slots'] if p['mark'][j]>>i&1),0)for i in range(p['d']))
def inspect(V,p):
    s=0
    for j,row in enumerate(p['rows']):
        x,b=reduce(mul,[V[a] for a in row])
        assert x==0 and b<2
        s|=b<<j
    return s
def probe(V,p,initial,cal,lookup):
    y=inspect(V,p)^cal;d=marker(V,p)
    t=0
    for j,(a,b)in enumerate(zip(initial,d)):
        assert (a^b)<2
        t|=(a^b)<<j
    return lookup[y,t]
def change(V,i):
    if i!=-1:V[i]=neg(V[i])
def execute(t,p,Q,seq,colors):
    V=install(t,p);a=marker(V,p)
    st=(0,0)
    for j,letter in enumerate(seq,1):
        actor=O[t].index(actual(letter))
        # A bound transfer, with a once-only equality test on an optional old same-grade audit view.
        previous=restore(*st,Q)
        u=Q[st[0]]
        assert u['g']==V[7][0] and u['depth']==len(previous)
        live=B(V[actor][0],V[7][0])
        assert live==(len(previous)!=4)
        if live:shear(V,actor,7)
        old=[128]
        for c in previous:old.append(T(actual(c),old[-1]))
        audit=j if letter.isupper()else old.index(V[7][0])
        mismatch=colors[audit]!=colors[j]if V[7][0] in old else False
        reply='ABCDE'[H.index(V[actor][0])]
        if mismatch:reply=reply.lower()
        st=advance(*st,reply,Q);assert Q[st[0]]['g']==V[7][0]
        # Separate authorized inverse test at every prefix, including the negative step.
        U=V[:];q,r=st;rev=''
        while q:
            q,r,z=back(q,r,Q)
            rev=z+rev
            k=O[t].index(actual(z))
            if z.upper()=='E':assert not B(U[k][0],U[7][0])
            else:shear(U,k,7,True)
        assert rev==seq[:j] and U==install(t,p)
    return V,a,st
def run():
    bank=load('data/front.json')['plans']
    obj=load('data/stream.json')
    out=Counter()
    for t in range(2):
        for p in bank[t]:
            V0=install(t,p)
            cal=inspect(V0,p)
            lookup={(y,u):(b,j)for y,u,b,j in p['locator']}
            assert rank([v>>1 for v in marker(V0,p)])==p['d']
            for n in [2,16,44]:
                Q=obj[str(n)]['new']['q']
                colors=obj[str(n)]['stamp']['tags']
                for h in population(n):
                    for seq in marked(h):
                        V,a,st=execute(t,p,Q,seq,colors)
                        assert V[7][1]^V0[7][1]==h['p']
                        out['admitted']+=1
                        for tau,errpos in faults(p['k']):
                            U=V[:]
                            if tau:change(U,7)
                            change(U,errpos)
                            # Only the classified observations enter the response.
                            theta,loc=probe(U,p,a,cal,lookup)
                            receipt=st,theta,loc
                            if theta:change(U,7)
                            change(U,loc)
                            assert U==V0
                            discharge(t,U,p)
                            # Invert the receipt with neither the offered script nor an inverse-side actuator name.
                            assert restore(*receipt[0],Q)==seq
                            assert (theta^h['p'],loc)==(tau,errpos)
                            out['diagnosed and restored']+=1
                            out['nonidentity repairs']+=theta+int(loc>=0)
    # The supplementary numerical shift sector has the original target-only fault promise.
    for t,z,h,v,delta in it.product(range(2),Z,W,[0,1],[0,1]):
        if B(z,128) and delta:continue
        for menu in ['uniform','local']:
            frames,sign=play(t,z,h,v,delta,menu)
            if sign is not None:assert sign==(h['p']^delta)
            out['stress runs']+=1
    print(out)
    save('runs',out)
if __name__=='__main__':run()
