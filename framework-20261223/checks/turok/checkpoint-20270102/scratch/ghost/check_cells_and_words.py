from ghost_model import *
import itertools, time
t=time.time()
# classification on one ghost cell, G=Z: T = z Z + i x X + i y Y, T^2 = z^2-x^2-y^2
rng=np.random.default_rng(3); bad=0
for trial in range(600):
    kind=trial%3; th=rng.uniform(0,2*np.pi); a=rng.uniform(.3,1.5)
    z={0:np.cosh(a),1:1,2:np.sinh(a)}[kind]*rng.choice([-1,1]); r={0:np.sinh(a),1:1,2:np.cosh(a)}[kind]
    T=z*Z+1j*r*(np.cos(th)*X+np.sin(th)*Y)
    d=decide([T],Z); want='NEGATIVE' if kind==2 else 'POSITIVE'
    ok=d['verdict']==want and (want=='NEGATIVE' or (d['err']<1e-5 and d['pos']>0 and d['null']==(1 if kind==1 else 0)))
    bad+=not ok
    if not ok and bad<4: print(kind,d['verdict'],d.get('err'),d.get('pos'),d.get('null'))
print('one cell, one T: wrong verdicts',bad,'of 600')
# two non-parallel T: always negative
bad=0
for _ in range(300):
    Ts=[]
    for k in range(2):
        th=rng.uniform(0,2*np.pi);a=rng.uniform(0,1);Ts.append(np.cosh(a)*Z+1j*np.sinh(a)*(np.cos(th)*X+np.sin(th)*Y))
    bad+=decide(Ts,Z)['verdict']!='NEGATIVE'
print('one cell, two different safe T together: not negative',bad,'of 300')
# words
def span(g):
    S={tuple([(0,0)]*len(g[0]))} if g else None
    for w in g: S|={tuple(((a+c)%2,(b+d)%2) for (a,b),(c,d) in zip(w,s)) for s in S}
    return S
for n in (1,2):
    subs=set();W=words(n)
    for k in range(0,2*n+1):
        for g in itertools.combinations(W[1:],k):
            subs.add(frozenset(span(list(g)) if g else {W[0]}))
    bad=0;c=0
    for V in subs:
        for k in W[1:]:
            v=decide([word(w) for w in V],word(k))['verdict']; bad+=(v=='POSITIVE')!=all(B(w,k)==0 for w in V); c+=1
    print('n=',n,'word families',len(subs),'x kappa =',c,'verdict differs from "all silent to kappa":',bad)
print(round(time.time()-t,1),'s')
