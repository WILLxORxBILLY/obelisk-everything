import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
import AskingSides as S, OneMotionScan as O, AllWaysScan as Q
from rings import rings,silent_all
def line(net): return [[j for j,f in enumerate(net) if j!=i and set(e)&set(f)] for i,e in enumerate(net)]
def quiet(adj):
    n=len(adj); A=Q.bits(adj); U={}
    def go(i,m,w):
        if i==n: U[w[0]]=w[1]; return
        go(i+1,m,w)
        if not A[i]&m: go(i+1,m|1<<i,O.mul(A,(1<<i,1),w))
    go(0,0,(0,1)); return A,U
def left(adj):
    A,I=quiet(adj); P={}; st=[(x,k*O.mul(A,(x,1),(x,1))[1]) for x,k in I.items()]
    for x,k in I.items():
        for y,l in st: z,s=O.mul(A,(x,1),(y,1)); P[z]=P.get(z,0)+k*l*s
    return A,I,{x:k for x,k in P.items() if k}
grid=lambda a,b:[((x,y),(x+1,y)) for x in range(a-1) for y in range(b)]+[((x,y),(x,y+1)) for x in range(a) for y in range(b-1)]
cube=[(a,b) for a,b in itertools.combinations(itertools.product((0,1),repeat=3),2) if sum(x!=y for x,y in zip(a,b))==1]
K=lambda n: list(itertools.combinations(range(n),2))
if __name__=='__main__':
    for nm,net in (('square',grid(2,2)),('two squares',grid(2,3)),('four squares',grid(3,3)),('cube',cube),('K4, all links of four points',K(4)),('all links of five points',K(5)),('honeycomb cell with legs',[(i,(i+1)%6) for i in range(6)]+[(i,i+6) for i in range(6)])):
        adj=line(net); A,I,P=left(adj); ok=all(silent_all(A,x) for x in P)
        # sizes over all signs of what is left: independent central words
        words=[x for x in P if x]; basis=[]; 
        for x in sorted(words):
            y=x
            for b in basis: y=min(y,y^b)
            if y: basis.append(y)
        sizes=set()
        if ok and len(basis)<12:
            for sg in itertools.product((1,-1),repeat=len(basis)):
                v={0:1}
                for b,s in zip(basis,sg):
                    for x,k in list(v.items()): z=O.mul(A,(x,k),(b,s)); v[z[0]]=z[1]
                sizes.add(sum(k*v[x] for x,k in P.items()))
        print(nm,': links',len(net),'; ways left',len(I),'; words left over',len(P),'; all silent to everything',ok,'; the number, for the signs round the rings',(min(sizes),max(sizes)) if sizes else '-')
    L=[a for n in range(2,7) for a in S.linked(n)]; c={}
    for a in L:
        R=rings(a); A,I,P=left(a); cen=all(silent_all(A,x) for x in P); k=('even ring' if R else 'none',cen,S.ellis(a)); c[k]=c.get(k,0)+1
    print('(even ring?, a turn once the ring signs are facts, can keep a record) :',c)
    ex=[a for a in L if rings(a) and S.ellis(a) and all(silent_all(Q.bits(a),x) for x in left(a)[2])]; print('with an even ring, a turn, and a record:',ex[:4])
