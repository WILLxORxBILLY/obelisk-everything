"""Complete a four-turn collision with orthogonal plane mates."""
from pair import *
from itertools import product
def mate(a):
    W=np.array(E['charged'])
    A=B[np.ix_(a,W)]
    menus=[W[np.all(A==v[:,None],axis=0)].tolist() for v in np.eye(4,dtype=int)]
    for p in product(*menus):
        if all(not B[x,y] for x,y in combinations(p,2)):yield p
def action(w):
    x=np.array([1<<i for i in range(8)])
    for g in w:x^=B[g,x]*g
    return tuple(map(int,x))
orig=tuple(1<<i for i in range(8))
T=action(orig)
def many(w):
    n=len(w)
    ans=np.tile(np.asarray(orig,dtype=np.int64),(n,1))
    for j in np.asarray(w).T:
        ans^=B[j[:,None],ans]*j[:,None]
    return ans
def go():
    pairs=candidate();counts=Counter()
    plans={};o=[]; shared={}
    commonstock=set(E["common"])
    for x,y in pairs:
        if not np.bitwise_xor.reduce(x):continue
        for a,b in ((x,y),(y,x)):
            mates=list(mate(a))
            assert len(mates)==128
            for p,r in zip(mates,many([a+p for p in mates])):
                t=tuple(map(int,r))
                common=set(p)<=commonstock
                if common and len(shared)<4480:
                    options=[]
                    for i in range(16):
                        tail=tuple(v for z,v in enumerate(p) if not i>>z&1)
                        head=tuple(v for z,v in enumerate(p) if i>>z&1)
                        options.append((head+a+tail,head+b+tail))
                    for r,w in zip(many([l for l,_ in options]),options):
                        shared.setdefault(tuple(map(int,r)),w)
                if t==T:o.append((common,a,b,p,np.array_equal(gate(a+p),gate(orig))))
                counts[True,t]+=1
                if common:counts[False,t]+=1
                if t not in plans or common and not plans[t][0]:plans[t]=[common,a,b,p]
    print("T",T,"completions",len(o),"exact original signed matches",sum(z[-1] for z in o))
    print('counts',len(plans),Counter(q[0] for q in plans.values()),[sum(v for (which,t),v in counts.items() if which==u) for u in (True,False)])
    print("shared after cuts",len(shared))
    return plans,shared

def audit():
    from lift import lift,minimal,L
    h= minimal()
    plans,shared=go()
    assert set(plans)==set(shared) and len(shared)==4480
    t=np.stack([np.arange(256,dtype=np.int64)]*len(plans))
    cols=np.array(list(shared))
    table=np.zeros_like(t)
    for i in range(8):
        table^=cols[:,i,None]*((t>>i)&1)
    assert np.array_equal(np.take_along_axis(table,table,axis=1)^table,t)
    assert np.all(B[t,table]==np.isin(np.arange(256),E['charged']))
    assert np.all(np.sort(table,axis=1)==t)
    rows=[]
    for key,(a,b) in sorted(shared.items()):
        assert action(a)==action(b)==key
        assert set(a+b)<=set(E['common'])
        for s in J,K:assert np.array_equal(gate(a,s),gate(b,s))
        left,right=lift(a),lift(b)
        assert np.array_equal(left,-right)
        z=int((left@left@left)[0,0])
        assert abs(z)==1 and np.array_equal(left@left@left,z*L)
        rows.append([key,a,b,z])
    print('4480 exact paired matrices in E and U, opposite integral lifts, full-domain charge and cube tests PASS')
    print('original grade action example',next(row for row in rows if row[0]==T))
    (dst/'twins.json').write_text(json.dumps(dict(original=orig,repair=h,table=rows),separators=(',',':'))+'\n')
if __name__=='__main__':audit()
