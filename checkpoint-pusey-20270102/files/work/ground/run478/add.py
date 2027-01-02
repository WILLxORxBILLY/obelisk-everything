# a net of links and one thing f more, other to any set F of the links. When does f leave all ring signs alone? When is the round of all ways still a turn (all that is left over silent to everything)? When is there a record?
import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
import EvenRingScan as E, AskingSides as S
from multiprocessing import Pool
def cuts(net):
    P=sorted({p for l in net for p in l}); out={}
    for m in range(1<<len(P)-1):
        R={P[i+1] for i in range(len(P)-1) if m>>i&1}; F=sum(1<<i for i,(a,b) in enumerate(net) if (a in R)!=(b in R)); out.setdefault(F,(len(R),len(P)-len(R)))
    return out
def cycles_even(net,F): # does every closed way meet F evenly: colour the points by F
    P={p for l in net for p in l}; c={}; 
    for s in P:
        if s in c: continue
        c[s]=0; t=[s]
        while t:
            p=t.pop()
            for i,(a,b) in enumerate(net):
                if p in (a,b):
                    q=b if p==a else a; v=c[p]^(F>>i&1)
                    if q not in c: c[q]=v; t.append(q)
                    elif c[q]!=v: return False
    return True
def look(a):
    net,F=a; adj=[list(l) for l in E.line(net)]; n=len(net)
    for i in range(n):
        if F>>i&1: adj[i].append(n)
    adj.append([i for i in range(n) if F>>i&1]); A,_,P=E.left(adj); return F,all(E.silent_all(A,x) for x in P),S.ellis(adj)
if __name__=='__main__':
    ring=lambda n:[(i,(i+1)%n) for i in range(n)]
    nets=[('row of 6 points',[(i,i+1) for i in range(5)]),('square',ring(4)),('square with a tail of 2',ring(4)+[(0,4),(4,5)]),('two squares',E.grid(2,3)),('ring of 6',ring(6)),('square, one link, square',ring(4)+[(0,4)]+[(4,5),(5,6),(6,7),(7,4)])]
    with Pool(4) as p:
        for nm,net in nets:
            C=cuts(net); R=p.map(look,[(net,F) for F in range(1,1<<len(net))],chunksize=8); even={F for F in range(1,1<<len(net)) if cycles_even(net,F)}
            assert even=={F for F in C if F}
            t=[F for F,a,b in R if a]; r=[F for F,a,b in R if b]; both=[F for F,a,b in R if a and b]
            print(nm,': ways to add f',len(R),'; leaves all rings alone = the border of a region',len(even),'; still a turn',len(t),', of these borders',sum(F in even for F in t),'; a record',len(r),', as a border',sum(F in even for F in r),'; turn and record',len(both),', as a border',sum(F in even for F in both),'; the links they cross and the two sides',sorted({(bin(F).count('1'),tuple(sorted(C[F]))) for F in both if F in C}))
