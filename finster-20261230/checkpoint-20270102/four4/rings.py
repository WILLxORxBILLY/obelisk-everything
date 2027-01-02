"""Sign tables on four open ways, with the pairing {0,1 | 2,3} marked by a record.  A law singles out nothing that the record does not:
each allowed shuffle changes the table at most by turning ways round.  Compare: shuffles that keep thing and record each, and those that may exchange them."""
import itertools,collections,numpy as np
Q=list(itertools.combinations(range(4),2)); turn=[np.array(e) for e in itertools.product((1,-1),repeat=4)]
keep=[p for p in itertools.permutations(range(4)) if {p[0],p[1]}=={0,1}]; both=[p for p in itertools.permutations(range(4)) if {p[0],p[1]} in ({0,1},{2,3})]
def tab(v):
    a=np.zeros((4,4)); 
    for (i,j),x in zip(Q,v): a[i,j]=a[j,i]=x
    return a
def fair(a,G): return all(any(np.array_equal(a[np.ix_(p,p)],a*np.outer(e,e)) for e in turn) for p in G)
def sig(a): ev=np.linalg.eigvalsh(a); return (int((ev>1e-9).sum()),int((ev<-1e-9).sum()))
for name,G in (('thing and record each kept, %d shuffles'%len(keep),keep),('they may be exchanged, %d shuffles'%len(both),both)):
    T=collections.Counter()
    for s in itertools.product((1,-1),repeat=6):
        a=tab(s)
        if fair(a,G): T[('rings alike' if len({a[i,j]*a[j,k]*a[k,i] for i,j,k in itertools.combinations(range(4),3)})==1 else 'rings not alike',sig(a))]+=1
    print(name,dict(T))
    T=collections.Counter()
    for v in itertools.product((-3,-2,-1,1,2,3),repeat=6):
        if abs(v[1])!=abs(v[2]) or abs(v[1])!=abs(v[3]) or abs(v[1])!=abs(v[4]): continue
        a=tab(v)
        if fair(a,G): T['2|across| > |inside|: %s'%(4*v[1]**2>abs(v[0]*v[5])),sig(a) if sig(a)[0]!=3 else (1,3)]+=1
    print('   with sizes 1, 2, 3:',dict(T))
