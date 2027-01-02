"""Three ensembles on the same 32-dimensional port, from the same native polar form."""
from random import Random
import sys
from bracket import B10, V, A, make, verify_pairs, rpc, here, q10, axes

def minus(x):
    return q10(x)^((x>>8)&1)^((x>>9)&1)

pure = [x for x in V if minus(x)]
sym = [x for x in V if x and not minus(x)]
seeds=axes+[262,518]
H8=[243,181,5,178,208,753,78,617]
H9=[990,479,843,495,875,355,777,503,754]
C9=[109,497,350,154,1005,579,122,987,550]
base=[6,33,9,18,105,106,151,255,256,512]

def generate():
    return make(seeds,pure,sym,[H8,H9,C9])

def trial(rng,H=True):
    """Uniform conjugation by an isometry, using no physical conjugator."""
    remaining=list(V)[1:]
    image=[]
    for i in range(5):
        can=[x for x in remaining if not H or minus(x)==(i==4)]
        a=rng.choice(can)
        hit=[x for x in can if B10(x,a)]
        b=rng.choice(hit)
        assert (len(can),len(hit))==([(495,256),(119,64),(27,16),(5,4),(3,2)][i]
                if H else (4**(5-i)-1,4**(5-i)//2))
        image.extend([a,b])
        remaining=[x for x in remaining if not B10(x,a) and not B10(x,b)]
    change={0:0}
    for x,y in zip(base,image):
        change.update({u^x:v^y for u,v in change.items()})
    assert len(change)==len(set(change.values()))==1024
    assert all(B10(x,y)==B10(change[x],change[y]) for x in A for y in A)
    if H:assert all(minus(x)==minus(change[x]) for x in V)
    w=rng.choice([H8,H9]) if H else C9
    return rng.choice(V),[change[x] for x in w]

def check(exe):
    path=here/'fields.obl'
    assert path.read_text()==generate()
    values=rpc(exe,path)['values']
    t=values['whole']
    assert t['is_reversible'] and t['class_of']==list(V)
    assert len(pure)==528 and len(sym)==495 and {x^y for x in pure for y in pure}==set(V)
    for v,T in zip(seeds,t['transitions'],strict=True):
        assert T==[x^v if B10(x,v) else x for x in V]
    verify_pairs(t['transitions'],pure,sym)
    for i,w in enumerate([H8,H9,C9]):
        t=values['rot'+str(i)]
        assert t['class_of']==list(V) and t['is_reversible']
        P=list(V)
        for v,T in zip(w,t['transitions'][10:],strict=True):
            assert T==[x^v if B10(x,v) else x for x in V]
            P=[T[x] for x in P]
        sets=[pure,sym] if i<2 else [list(V)[1:]]
        count=tuple(sum(fn(x,P[x]) for x in sector) for fn in (int.__eq__,B10) for sector in sets)
        assert count==[(2,1,256,256),(0,1,288,256),(1,512)][i]
        print('HHC'[i],len(w),'pulses, fixed then hit',count)
    rng=Random(710)
    for H in (True,False):
        draws=[trial(rng,H) for _ in range(64)]
        print('H' if H else 'C','first of 64 sampled masks and words',draws[0])

if __name__=='__main__':check(sys.argv[1])
