"""All initial profiles, installed rosters, one actual history, hidden sign and clean receipt."""
from gate import *
from carrier import X,Y,word,run as braid,flip,undo,read as orientation
pairs=[(6,33),(9,18),(105,106),(151,255)]
@lru_cache(None)
def cocycle(a,b):
    return sum(B(a,p)*B(b,q)for p,q in pairs)%2
def square(a):return cocycle(a,a)
def signed(v,s,i,j,reverse=False):
    assert B(v[i],v[j])
    s[j]^=s[i]^cocycle(v[j],v[i])^(square(v[i])*reverse)
    v[j]^=v[i]
def audit():
    assert all(cocycle(x,y)^cocycle(y,x)==B(x,y)for x,y in it.product(range(256),repeat=2))
    levels=[set()for _ in range(20)]
    adaptive=set()
    table=set();wide=set();count=0
    # Nine arbitrary signs. Coefficients 1..9 are independent formal inputs.
    seed=[2<<i for i in range(9)]
    for r,z in it.product(L,Z):
        for j,h in enumerate(W):
            v=begin(r,z);s=seed.copy()
            for i,k in r['ops']:signed(v,s,i,k)
            b=v.copy();before=s[7];slots=[v.index(i^z)for i in H]
            assert all(square(v[a])==square(z)for a in slots)
            roles=numbers(h['w']);ok=B(v[slots[roles[0]]],128)
            if ok:
                for k,a in enumerate(roles):
                    if k==4:assert not B(v[slots[4]],v[7])
                    signed(v,s,slots[a],7)
                assert s[7]^before==h['p'] and b==v
                u,t,e,f=read(b,z);real=t and not(e if u else f)
                x=t^B(h['g'][1]^z,16)
                y=u^B(h['g'][3]^z,b[1])
                m=B(h['g'][6],H[1]^z)
                ell=1^B(h['g'][7]^z,H[0]^z)
                for err,a in it.product((0,1),(0,1)):
                    rail=(X,Y)[a]
                    after=braid(rail,word(h['w']))
                    if err:after=flip(after)
                    sig=orientation(rail)^orientation(after)
                    assert sig==h['p']^err and braid(after,undo if sig else '')==rail
                    s2=s.copy();v2=v.copy();s2[7]^=err
                    assert s2[7]^before==sig
                    s2[7]^=sig
                    for i,k in r['ops'][::-1]:signed(v2,s2,i,k,True)
                    assert s2==seed and v2==begin(r,z)
                    count+=1;wide.add((real,j,sig))
                    if j>=16:continue
                    code=(x,y,m,ell)
                    table.add((real,code,sig))
                    for k in range(5):levels[k].add(())
                    levels[5].add((a,))
                    if real:
                        assert t==1 and B(h["g"][2],H[0]^z)==x
                        adaptive.add((a,real,u))
                    else:adaptive.add((a,real,u,x))
                    for k in [6,7]:levels[k].add((a,real,x,u))
                    for k in range(8,12):levels[k].add((a,real,x,y))
                    levels[12].add((a,real,x,y,m))
                    levels[13].add((a,real,code))
                    for k in range(14,20):levels[k].add((sig,real,code))
            else:
                for i,k in r['ops'][::-1]:signed(v,s,i,k,True)
                assert s==seed and v==begin(r,z)
                adaptive.add(('abort',))
                for k in range(6,12):levels[k].add(('abort',))
    assert len(table)==64 and len(wide)==176 and count==14080
    widths=list(map(len,levels))
    assert widths==[1]*5+[2]+[17]*6+[32]+[64]*7 and sum(widths)==589
    early=widths.copy();early[6]=len(adaptive)
    assert len(adaptive)==13 and sum(early)==585
    # Every single row with a nonzero x coefficient agrees across the two true layouts.
    for k in [1,2]:
        for i in (1,6):
            for j in range(9):
                if j==7:continue
                cols=[{B(w['g'][k],L[i]['final'][j])for w in W[:16]if int(w['w'][0]=='C')==x and w['w'][1]=='B'}for x in (0,1)]
                if cols[0].isdisjoint(cols[1]):
                    assert all(B(w['g'][k],L[1]['final'][j])==B(w['g'][k],L[6]['final'][j])for w in W[:16])
    print('adaptive clock',early,sum(early))
    print('signed and F19, histories × shifts × orientations × interventions',count)
    print('raw terminal counts',len(table)+1,len(wide)+1,'internal levels',widths,sum(widths))
    save('joint',dict(adaptive=early,levels=widths,narrow=len(table)+1,wide=len(wide)+1,
        cases=count,polynomialBasis=pairs,grade=[18,10],depth=[19,11]))
if __name__=='__main__':audit()
