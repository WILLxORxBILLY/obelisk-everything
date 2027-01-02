"""Independent unsigned graph canon, exact signed transport and contact reduction.
Coordinates are for proof. All actual choices transport through every relabeling."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'bearing'))
from fixtures import Program,vec
from untyped import root,K,OPEN,PATH,D,hot,hit,parity,mul,inv,reduce,row,rot,bits,dot,C,B,literal,save,ALL
from functools import lru_cache
from itertools import permutations,combinations,product
from collections import Counter,defaultdict
from operator import xor

P=range(9)
views=json.load(open('../bearing/untyped.json'))
twins={t:{int(i):j for i,j in d.items()}for t,d in json.load(open('../bearing/twins.json')).items()}
def gram(G):return tuple(row(G,v) for v in G)
@lru_cache(None)
def canonical(H):
    # Stable degree refinement, no signs or names.
    r=range(len(H));labels=[0]*len(H)
    while True:
        sig=[(labels[i],tuple(sorted(labels[j]for j in r if hit(H[i],j))))for i in r]
        new=[sorted(set(sig)).index(v) for v in sig]
        if new==labels:break
        labels=new
    orders=defaultdict(list)
    for seq in product(*(permutations([i for i in r if labels[i]==j])for j in range(max(labels)+1))):
        p=sum(seq,())
        key=tuple(sum(hit(H[i],j)<<b for b,j in enumerate(p))for i in p)
        orders[key].append(p)
    c=min(orders)
    return c,orders[c]

def null(H):
    d,=[v for v in range(1,1<<len(H))if all(not parity(v,h)for h in H)]
    return d
def scalar(G,w):
    g,s=reduce(mul,[G[i]for i in w])
    assert g==0 and s in (0,ALL)
    return int(bool(s))
def edge(H,d,a,b,reverse=False):
    assert hit(H[a],b)
    q=d^(hit(d,b)<<a)
    u,v=sorted((a,b))
    inside=(1<<v)-(2<<u)
    change=hit(d,b)*(int(a<b)^parity(H[a],d&inside)^hit(q,a)^int(reverse))
    return q,change
def perm_sign(H,d,p):
    return sum(hit(H[i],j) for i,j in combinations(p,2)if i>j and hit(d,i)and hit(d,j))%2
def setup(t):
    L,A,R,x,y=root(t,K)
    G=A[1:]+[A[0],x,y]
    # Actual final input factor and actual cap product slot.
    return G,((R.index(5)-1)%7,(R.index(6)-1)%7)
def start(t):
    G,_=setup(t)
    for a in [7]+[j-1 for j in OPEN]:G[6]=hot(G[a],G[6])
    return G
def shift(t):
    return 0 if t=='E' else 60
def work(t,i):
    return views[t]['work'][(i-shift(t))%88]
def picture(t,i):
    u=work(t,i)
    return tuple(map(abs,u['actors']+[u['x'],u['y']]))
def cycle(h):
    # path goes from left to right, through the marker in slot 6
    return {38:[7,2,6,4,5],89:[7,0,1,2,6]}[h]
def lookup(H,edge,mode):
    c,R=canonical(H)
    for p in R:
        u,v=map(p.index,edge)
        tag={'bare':(), 'source':(u,), 'target':(v,), 'pair':tuple(sorted([u,v]))}[mode]
        yield (c,tag),p
def decide(T,H,e,mode='pair'):
    result=set()
    for key,p in lookup(H,e,mode):
        a,b=T[key];result.add((p[a],p[b]))
    z,=result
    return z
def collect():
    plans={k:defaultdict(set)for k in ('bare','source','target','pair')}
    Q={};N=0;output={}
    for t,f in views.items():
        G,e=setup(t);d=127;s=1
        output[t]=[]
        for i,u in enumerate(f['open']+f['work']*2):
            H=gram(G);assert list(H)==u['gram']and null(H)==d
            assert s==scalar(G,list(bits(d)))
            a,b=u['src'],u['dst'];c,R=canonical(H)
            for m,T in plans.items():
                for k,p in lookup(H,e,m):T[k].add((p.index(a),p.index(b)))
            # Even at the nonrigid launch inputs, minimize signed ties as in 94.
            signs=[s^perm_sign(H,d,p)for p in R]
            assert min(signs)==u['scalar']
            for p,j in zip(R,signs):
                assert j==scalar(G,[z for z in p if hit(d,z)])
            n=(i-5)%88
            if i>=5 and n in twins[t]:
                w=cycle(u['h']);i0,j0=e
                assert j0>=7 and i0<6 and sum(1<<z for z in w)==d
                assert all(hit(H[v],k)==int((x-y)%5 in (1,4)) for x,v in enumerate(w)for y,k in enumerate(w))
                z=scalar(G,w)
                assert z==hit(H[6],i0)==int(u['part']in (1,5))
                # Decode the five-way product by three consecutive positive contractions.
                q=G[w[0]]
                for j in w[1:-1]:q=hot(G[j],q)
                assert q[0]==G[w[-1]][0] and (q==G[w[-1]])==bool(z)
                if i<93:
                    output[t].append(dict(step=n,twin=twins[t][n],loop=w,previous=e,actor=a,destination=b,
                        bit=z,canonical=u['scalar'],old_sign=s,dependency=d,gram=H,word=[literal(g)for g in G]))
            # Audit every possible current hot successor with both lift conventions.
            if i<93:
                for j,k in permutations(P,2):
                    if not hit(H[j],k):continue
                    for rev in [False,True]:
                        V=G[:];V[k]=mul(V[k],V[j],rev)
                        q,f0=edge(H,d,j,k,rev)
                        assert scalar(V,list(bits(q)))==s^f0
                        assert edge(gram(V),q,j,k,not rev)==(d,f0)
                        N+=1
            d,r=edge(H,d,a,b);s^=r
            G[b]=hot(G[a],G[b]);e=(a,b)
        assert G==start(t)
    for m,T in plans.items():
        print(m,'classes',len(T),'action ambiguities',sum(len(v)>1 for v in T.values()))
        assert any(len(v)>1 for v in T.values())==(m!='pair')
    print('candidate hot updates including inverses',N)
    T={k:next(iter(v))for k,v in plans['pair'].items()}
    # Execute without route or sign input. Renumber both the graph and incoming edge.
    for t in D:
        G,e=setup(t);got=[]
        for n in range(181):
            p=tuple((k*(1,2,4,5,7,8)[n%6]+n//3)%9 for k in P)
            a,b=decide(T,gram([G[i]for i in p]),tuple(p.index(i)for i in e))
            a,b=p[a],p[b]
            got.append((a,b,*map(literal,G)))
            G[b]=hot(G[a],G[b]);e=(a,b)
        assert got==[(u['src'],u['dst'],*u['actors'],u['x'],u['y'])for u in views[t]['open']+views[t]['work']*2]
        assert G==start(t)
        print(t,'incoming unordered edge only, signed replay 181, pentagons',len(output[t]))
    return output
def countermodel():
    # Quaternion triangle without a sign observer. Use an actual heated triple.
    a,b=(1,0),next((x,0)for x in range(1,256) if C[x][x]and B[1][x])
    if not C[1][1]:
        a,b=next(((x,0),(y,0))for x in range(1,256)for y in range(1,256)if C[x][x]and C[y][y]and B[x][y])
    c=hot(b,a);G=[a,b,c];H=gram(G)
    v=hot(a,c);w=hot(a,v);r=mul(v,a,True)
    assert w==inv(c)and r==c and H==gram([a,b,w])
    assert scalar(G,[0,1,2])!=scalar([a,b,w],[0,1,2])
    print('same actual slot trace, inverse vs forward',list(map(literal,[a,b,c,v,w,r])))
if __name__=='__main__':
    countermodel()
    save('pentagons.json',json.dumps(collect(),separators=(',',':'))+'\n')
