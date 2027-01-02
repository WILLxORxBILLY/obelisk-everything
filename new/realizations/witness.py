from itertools import permutations,product,combinations
from collections import Counter
from pathlib import Path
import json
assert __debug__
spec={'Path':[-1,0,1],'Triangle':[2,0,1],'Square':[3,0,1,2],'Paw':[2,0,1,2]}
G=(22,41,73,134,97,146,148,104)
E=[1<<i for i in range(8)]
def xor(g):
    z=0
    for t in g:z^=t
    return z
def bank(M):
    rows=[xor(v for i,v in enumerate(M) if a>>i&1)for a in range(1<<len(M))]
    assert len(set(rows))==len(rows)
    return [bytes((r&b).bit_count()%2 for b in range(len(rows)))for r in rows]
B=bank(G)
Q=[(a.bit_count()+sum(B[p][q]for p,q in combinations(E,2)if a&p and a&q))%2 for a in range(256)]
def coord(m):
    return bank([1<<(i^1)for i in range(2*m)])
def install(P,pred):
    return [x if i%2==0 or pred[i//2]<0 else x^P[2*pred[i//2]]for i,x in enumerate(P)]
def hyper():
    H=[]
    for _ in range(4):
        space=[a for a in range(1,256) if all(not B[a][b]for b in H)]
        H+=next((a,b)for a in space for b in space if Q[a] and not Q[b] and B[a][b])
    return H
def action(T,X,a):
    for x in X[::-1]:a^=x*T[x][a]
    return a
def order(T,X):
    V=E[:len(X)]
    W=V
    for d in range(1,2001):
        W=[action(T,X,a)for a in W]
        if W==V:return d
    raise ValueError
def orders(T,X):
    return Counter(order(T,[x for j in p for x in X[2*j:2*j+2]])for p in permutations(range(len(X)//2)))
def gram(T,X):
    return tuple(sum(T[a][b]<<j for j,b in enumerate(X))for a in X)
def edges(g):
    return sum(r.bit_count()for r in g)//2
def rank(g):
    piv={}
    for a in g:
        while a:
            i=a.bit_length()
            if i not in piv:piv[i]=a;break
            a^=piv[i]
    return len(piv)
def matrix(n,links):
    g=[0]*n
    for i,j in links:
        assert i!=j
        g[i]|=1<<j;g[j]|=1<<i
    return tuple(g)
def linked(g):
    s=1
    while True:
        old=s
        for j,r in enumerate(g):
            if s>>j&1:s|=r
        if s==old:return s==(1<<len(g))-1
def decode(M):
    # All decisions use the current, unmarked, binary table.
    leaves=[i for i,r in enumerate(M)if r.bit_count()==1]
    parents=[M[i].bit_length()-1 for i in leaves]
    assert len(set(parents))==len(parents)
    doubles={}
    for i,r in enumerate(M):
        if i not in leaves and i not in parents:
            doubles.setdefault(r|1<<i,[]).append(i)
    reps=list(parents)
    for d in doubles.values():
        assert len(d)%2==0
        reps+=d[::2]
    return tuple(sum(((M[i]>>j)&1)<<a for a,j in enumerate(reps))for i in reps)
def step(T,pair):
    a,b=pair
    assert T[a][b]
    return (a^b,a)
def change(T,X,z):
    return [w for i,t in enumerate(z)for w in [X[2*i:2*i+2],step(T,X[2*i:2*i+2]),step(T,step(T,X[2*i:2*i+2]))][t]]
def arranged(X):
    return X if len(X)==6 else X[:4]+X[6:]+X[4:6]
def record(name):
    pred=spec[name];m=len(pred)
    T=coord(m) if m==3 else B
    X=install(E[:2*m]if m==3 else hyper(),pred)
    base=matrix(m,[(i,j)for i,j in enumerate(pred)if j>=0])
    assert rank(gram(T,X))==m*2
    if m==4:assert all(Q[x]for x in X)
    W=arranged(X);d=order(T,W)
    marks=Counter()
    for p in permutations(range(m)):
        for f in product(range(2),repeat=m):
            marks[order(T,[X[2*i+(a^f[i])]for i in p for a in range(2)])]+=1
    maps=[action(T,W,y)for y in range(len(T))]
    if m==4:assert all(Q[i]==Q[x]for i,x in enumerate(maps))
    trace=[8 if m==4 else 1]
    for _ in range(15):trace.append(maps[trace[-1]])
    reader=8 if m==4 else 9
    bit=[T[reader][x]for x in trace]
    cases=[]
    for z in product(range(3),repeat=m):
        Y=change(T,X,z)
        assert all(action(T,arranged(Y),e)==maps[e]for e in E[:m*2])
        if m==4:assert all(Q[y]for y in Y)
        M=gram(T,Y)
        cases.append(dict(z=z,X=Y,M=M,edges=edges(M),degree=sorted(r.bit_count()for r in M)))
    sync=[c['edges']for c in cases if len(set(c['z']))==1]
    print(name,'grades',X,'synchronous counts',sync,'order',d,'all marked orders',dict(marks))
    return dict(graph=base,cycles=cases,marks=marks,order=d,trace=trace,bit=bit,columns=[maps[v]for v in E[:2*m]])
def graphs(n):
    pairs=list(combinations(range(n),2))
    for t in range(1<<len(pairs)):
        g=matrix(n,[e for i,e in enumerate(pairs)if (t>>i)&1])
        if linked(g):yield g
def reps(n):
    out={}
    for g in graphs(n):
        if g in out:continue
        for p in permutations(range(n)):
            h=tuple(sum((g[i]>>j&1)<<k for k,j in enumerate(p))for i in p)
            out[h]=g
    return out
def exhaustive():
    totals={}
    for m in range(2,7):
        T=coord(m)if m<=4 else None
        gmap=reps(m);tot=0
        for g in set(gmap.values()):
            for mode in product(range(2),repeat=m):
                # mode 0 keeps one active end. Swapping the two labels gives both single phases.
                H=[(2*i,2*i+1) for i in range(m)]
                for i,j in combinations(range(m),2):
                    if g[i]>>j&1:H.extend(product(range(2*i+1-mode[i],2*i+2),range(2*j+1-mode[j],2*j+2)))
                M=matrix(2*m,H)
                assert gmap[decode(M)]==g and rank(M)==2*m
                if T:
                    Y=E[:m*2]
                    for i,j in combinations(range(m),2):
                        if g[i]>>j&1:Y[j*2+1]^=Y[i*2]
                    assert gram(T,change(T,Y,[2*t for t in mode]))==M
                tot+=1
        totals[m]=[len(gmap),len(set(gmap.values())),tot]
        print('m',m,'labelled connected, shapes, decoded',[*totals[m]])
    return totals
def save(name,t):Path('evidence/'+name+'.json').write_text(json.dumps(t,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':
    assert all(Q[x^y]==(Q[x]^Q[y]^B[x][y])for x in range(256)for y in range(256))
    assert all(Q[x]==(i%2==0)for i,x in enumerate(hyper())) and gram(B,hyper())==tuple(1<<(i^1)for i in range(8))
    data={name:record(name)for name in spec}
    assert [d['order']for d in data.values()]==[12,7,6,15]
    assert [d['bit'][12 if n<2 else 6]for n,d in enumerate(data.values())]==[0,1,0,1]
    for u,v in [('Path','Triangle'),('Square','Paw')]:
        a,b=data[u],data[v]
        assert all(i['degree']!=j['degree']for i in a['cycles']for j in b['cycles']) or (u=='Path')
        for d in (a,b):
            t=reps(len(d['graph']))
            for f in d['cycles']:assert t[decode(f['M'])]==t[tuple(d['graph'])]
    save('atlas',data)
    save('counts',exhaustive())
