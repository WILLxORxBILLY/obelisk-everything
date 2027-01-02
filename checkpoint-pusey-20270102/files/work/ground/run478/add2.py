import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
import EvenRingScan as E
from add import cuts
from multiprocessing import Pool
def turn(a): # is all that is left over silent to everything?
    net,F=a; adj=[list(l) for l in E.line(net)]; n=len(net)
    for i in range(n):
        if F>>i&1: adj[i].append(n)
    adj.append([i for i in range(n) if F>>i&1]); A,_,P=E.left(adj); return F,all(E.silent_all(A,x) for x in P)
if __name__=='__main__':
    for nm,net in (('three squares in a row, 2 by 4',E.grid(2,4)),('four squares, 3 by 3',E.grid(3,3)),('a cube',[(a,b) for a,b in itertools.combinations(itertools.product((0,1),repeat=3),2) if sum(x!=y for x,y in zip(a,b))==1])):
        P=sorted({p for l in net for p in l}); C=cuts(net)
        with Pool(4) as p: T=[F for F,t in p.map(turn,[(net,F) for F in C if F],chunksize=2) if t]
        big=[F for F in T if min(C[F])>=3]
        print(nm,': points',len(P),'; borders',len(C)-1,'; still a turn',len(T),', with three points or more on each side',len(big),'; links crossed and sides',sorted({(bin(F).count('1'),tuple(sorted(C[F]))) for F in big}),flush=True)
        for F in big[:3]:
            S=[0]*0; c={P[0]:0}; t=[P[0]]
            while t:
                q=t.pop()
                for i,(a,b) in enumerate(net):
                    if q in (a,b):
                        o=b if q==a else a
                        if o not in c: c[o]=c[q]^(F>>i&1); t.append(o)
            print('   the one side:',[q for q in P if c[q]])
