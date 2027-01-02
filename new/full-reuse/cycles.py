"""Fresh simulation from the two named programs."""
from search import *
PROGRAMS={
 'Four':((0,0,1,0),[1,12,30,23]),
 'Six':((0,0,1,2,1,2),[2,13,15,20,51,41,13,21,12,32,23,43,3,30,50,5,45,54])}
SWAP=[2,20,1,10,1,21,12]
def moves(w):return [divmod(i,10)for i in w]
def run(x,w):
    v=list(x);hits=[];path=[x]
    for i,j in moves(w):
        hits.append(int(v[j]!=v[i]))
        v[j]=(-v[j]-v[i])%3
        path.append(tuple(v))
    return dict(out=tuple(v),hits=hits,states=path)
def words(y,d):
    return {tuple(y[(i+j)%len(y)] for j in range(d)) for i in range(len(y))}
def close(R):
    return {tuple((-x-y)%3 for x,y in zip(a,b))for a in R for b in R}
def debruijn(k):
    # Euler circuit on overlap states.
    v=(0,)*(k-1);p=[v];avail={t:[2,1,0]for t in product(range(3),repeat=k-1)}
    seq=[]
    while p:
        u=p[-1]
        if avail[u]:p.append(u[1:]+(avail[u].pop(),))
        else:seq.append(p.pop()[0])
    return seq[::-1][:-1]
def record(s,w):
    A=[run(s,w)]
    while A[-1]['out']!=s:
        assert len(A)<3**len(s)
        A.append(run(A[-1]['out'],w))
    assert all(run(t['out'],w[::-1])['out']==t['states'][0]for t in A)
    y=[r['states'][0][0] for r in A];assert full(y)
    R=words(y,3)
    u,v,g=next((u,v,z)for u in sorted(R)for v in sorted(R)
               for z in [tuple((-x-y)%3 for x,y in zip(u,v))]if z not in R)
    assert len(R)==len(A)==12
    print(len(s),'occupants',len(w),'turns',sum(sum(b['hits'])for b in A),'hits',len(R),'triples',u,v,g)
    return dict(start=s,word=moves(w),rounds=A,y=y,missing=[u,v,g])
def history():
    out={}
    for k in range(2,7):
        y=debruijn(k)
        assert len(y)==len(words(y,k))==3**k
        r=words(y,k+1)
        # Combine one chosen window with every other until an exclusion appears.
        g=next((a,b,u)for a in sorted(r)for b in sorted(r)
              for u in [tuple((-x-y)%3 for x,y in zip(a,b))]if u not in r)
        z=[]
        for x,b in zip(y,roll(y,1)):
            z.extend((x,next(j for j in range(3)if j not in (x,b))))
        # Reverse bubble order, interchanging consecutive *original token names*
        # by adjacent label transpositions amplified through a route table.
        # Multiplication by (i,i+1) on token values in ascending order sends i to i-1.
        # Descending order sends i to i+1.
        loc=list(range(len(z)));bank=z.copy();W=[]
        for j in range(len(z)-2,-1,-1):
            a,b=loc[j],loc[j+1]
            assert bank[a]!=bank[b]
            for p,q in [(a,b),(b,a),(a,b)]:
                bank[q]=(-bank[p]-bank[q])%3;W.append((p,q))
            loc[j],loc[j+1]=b,a
        assert bank==roll(z,1)
        # Disjointness holds under every cyclic offset.
        assert all(x!=b for x,b in zip(z,roll(z,1)))
        out[k]=dict(y=y,bridge=z,miss=g,swaps=W)
    print('Euler tours and positive lifts',[len(v['y'])for v in out.values()])
    return out

def gram(M,x,y):return sum((r&y).bit_count() for i,r in enumerate(M) if x>>i&1)%2
def roots(M):
    r=[1<<i for i in range(len(M))]
    for a in r:
        for b in r:
            if gram(M,a,b) and a^b not in r:r.append(a^b)
    return sorted(r)
def pairs_on_banks():
    out={}
    for name,d in json.load(open('inputs.json')).items():
        if name not in ['E6','U6','E8','U8']:continue
        G=d['turn']['start'];X=roots(G)
        N={x:{y for y in X if gram(G,x,y)}for x in X}
        W=[];counts={}
        for x,y in product(X,repeat=2):
            c=N[x]&N[y];v=min(c);a=x^v;b=y^v
            assert a in X and b in X and gram(G,a,x) and gram(G,b,v)
            W.append([x,a,v,b,y])
            k='same' if x==y else 'edge' if y in N[x]else 'silent'
            counts.setdefault(k,set()).add(len(c))
        out[name]=dict(q=len(X),paths=W,counts={k:sorted(v) for k,v in counts.items()})
        print(name,len(W),'ordered two-hit paths',out[name]['counts'])
    return out
if __name__=='__main__':
    r={k:record(s,w)for k,(s,w) in PROGRAMS.items()}
    assert all(min(t['hits'])==1 for t in r['Six']['rounds'])
    for x,y,z in product(range(3),repeat=3):
        if z not in (x,y):
            t=run((x,y,z),SWAP)
            assert t['out']==(y,x,z)and min(t['hits'])==1
    put('cycles',r);put('windows',history());put('roots',pairs_on_banks())
