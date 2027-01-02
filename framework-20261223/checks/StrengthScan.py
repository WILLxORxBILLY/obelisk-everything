"""How strong gravity is, in a world that closes on itself (CHAIN step 382). Agent-written, Jan 2, 2027. Proofs: Strength.lean.
1. Closed surfaces of flat triangles, put together by lot, with lengths by lot. All bends together, in turns.
2. Three closed spaces of equal cells: 5, 16 and 600 cells, with 5, 8 and 120 points. One thing at each point, at rest. The strength is length times bend over all links, over the number of things. Next to it a smooth round space of the same size a, where that sum is 6 pi^2 a [standard].
3. Nature, roughly: how long would a link be, if each place held one thing with the energy of one quantum for each beat?"""
import math, random, itertools, numpy as np
TURN=2*math.pi
def grow(T,n,r):
    T=list(T); v=1+max(map(max,T))
    for _ in range(n): a,b,c=T.pop(r.randrange(len(T))); T+=[(a,b,v),(b,c,v),(a,c,v)]; v+=1
    return T
def flips(T,n,r):
    T=[tuple(sorted(t)) for t in T]
    for _ in range(n):
        t=r.choice(T); x,y=r.sample(t,2); two=[u for u in T if x in u and y in u]; p,q=[sum(u)-x-y for u in two]
        if p==q or any(p in u and q in u for u in T): continue
        for u in two: T.remove(u)
        T+=[tuple(sorted((p,q,x))),tuple(sorted((p,q,y)))]
    return T
def bends(T,r):
    l={}; at={}
    for t in T:
        for e in itertools.combinations(t,2): l.setdefault(e,r.uniform(1,1.95))
    for a,b,c in T:
        A,B,C=l[b,c],l[a,c],l[a,b]
        for p,x,y,z in ((a,A,B,C),(b,B,A,C),(c,C,A,B)): at[p]=at.get(p,0)+math.acos((y*y+z*z-x*x)/(2*y*z))/TURN
    return sum(1-x for x in at.values())
def part1():
    m=5; P=lambda i,j:(i%m)*m+j%m; ball=[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]; ring=[t for i in range(m) for j in range(m) for t in ((P(i,j),P(i+1,j),P(i+1,j+1)),(P(i,j),P(i,j+1),P(i+1,j+1)))]
    for name,T in (('ball',ball),('ring',ring)):
        o=[bends(flips(grow(T,r.randrange(5,60),r),300,r),r) for r in map(random.Random,range(40))]; print('  closed like a',name,': 40 surfaces, all bends together',{round(x,9)+0. for x in o},'turns')
    print('   equal triangles, one thing at each point:',', '.join(f'{n} points {1-k/6:.4f} turns for each thing (2/{n} = {2/n:.4f})' for n,k in ((4,3),(6,4),(12,5))))
def points():
    f=(1+5**.5)/2; s=[]
    yield '5 points',[tuple(float(i==j) for j in range(5)) for i in range(5)]
    yield '8 points',[tuple(float(x)*(i==j) for j in range(4)) for i in range(4) for x in (1,-1)]
    for i in range(4): s+=[tuple(2.*x*(i==j) for j in range(4)) for x in (1,-1)]
    s+=[tuple(map(float,x)) for x in itertools.product((1,-1),repeat=4)]
    for p in itertools.permutations(range(4)):
        if sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2==0: s+=[tuple((x*f,y*1.,z/f,0.)[p[i]] for i in range(4)) for x,y,z in itertools.product((1,-1),repeat=3)]
    yield '120 points',s
def part2():
    for name,X in points():
        X=np.array(X); D=np.linalg.norm(X[:,None]-X[None],axis=2); near=(D<D[D>1e-9].min()*1.001)&(D>1e-9); n=len(X); nb=[set(map(int,np.flatnonzero(near[i]))) for i in range(n)]
        E=[(i,j) for i in range(n) for j in nb[i] if j>i]; C=[(i,j,k,l) for i,j in E for k in nb[i]&nb[j] if k>j for l in nb[i]&nb[j]&nb[k] if l>k]; rnd={e:0 for e in E}
        for c in C:
            for e in itertools.combinations(c,2): rnd[e]+=1
        w=sum(TURN-k*math.acos(1/3) for k in rnd.values()); a=(len(C)*2**.5/12/(2*math.pi**2))**(1/3)
        print('  ',name,': links',len(E),', cells',len(C),', cells round a link',set(rnd.values()),', length times bend over all links %.3f'%w,', smooth round space %.3f'%(6*math.pi**2*a),', strength %.3f'%(w/n),'links for each thing')
def part3():
    h,c,G=1.0546e-34,2.998e8,6.674e-11; H=67.4e3/3.0857e22; e=3*H*H/(8*math.pi*G)*c*c; l=(h*c/e)**.25
    print('   energy in a cubic metre %.1e J, so one link would be %.2f mm'%(e,1000*l),'; lengths down to about 1e-16 mm are measured')
if __name__=='__main__': print('1. surfaces'); part1(); print('2. spaces, one thing at each point, at rest'); part2(); print('3. nature'); part3()
