import numpy as np,itertools as it
J=(22,41,73,134,97,146,148,104)
def par(x):return x.bit_count()%2
def B(x,y):return sum(par(row&y) for i,row in enumerate(J) if (x>>i)&1)%2
def q(x):return (x.bit_count()+sum(par(row&(x%(1<<i))) for i,row in enumerate(J) if (x>>i)&1))%2
M=[i for i in range(256) if q(i)]
d=next(i for i in range(1,256) if not q(i))
Z=[i for i in M if not B(i,d)];O=[i for i in M if B(i,d)]
def cl(C,k=5):
 if not k: yield ();return
 for w,i in enumerate(C):
  for t in cl([x for x in C[w+1:] if B(x,i)],k-1):yield (i,)+t
X=next(cl([x for x in Z if x< x^d]))
def mask(i):return sum(B(i,j)<<k for k,j in enumerate(X))
P=[1<<i for i in range(8)]
def fmt(o):return '['+','.join(map(str,o))+']'
def name(i):return 'p'+str(i)
def native():
    import runpy,sys,tempfile
    from pathlib import Path
    book=['model Bank {','port '+fmt(map(name,P)),'compare = '+fmt(fmt(B(i,j) for j in P) for i in P),'}']
    R=P[:]
    lengths=[8]
    while len(R)<120:
        for i,j in it.combinations(R,2):
            if B(i,j) and i^j not in R:
                R.append(i^j)
                book.append(f'p{i^j} = produce(p{i},p{j})')
        lengths.append(len(R))
    assert lengths==[8,20,68,120] and sorted(R)==M
    book+=['case grades = '+fmt(map(name,M)),'delta = other(p1,p7)','read live = compare(delta,grades)']
    for i in P:book.append(f'read r{i} = compare(p{i},grades)')
    for k,i in enumerate(X):
        book += [f'read a{k} = compare(p{i},grades)',f'read b{k} = compare(p{i^d},grades)',
                 f'read z{k} = other(a{k},b{k})',f'prove force(live,1,z{k},1)',f'prove force(live,0,z{k},0)',
                 f'read c{k} = change(live,a{k})']
    turns=fmt(f'turn(p{i})' for i in P)
    book+=['read signs = [live,c0,c1,c2,c3,c4]','read total = '+fmt(f'r{i}' for i in P),
           'prove covers(total,signs)','refute covers(signs,total)',f'refute reuse(grades,signs,{turns})',
           f'prove compile(grades,live,{turns},120)',f'prove reuse(grades,total,{turns})']
    text='\n'.join(book)+'\n';f=Path('Bank.obl')
    if 'write' in sys.argv:f.write_text(text)
    assert f.read_text()==text
    with tempfile.TemporaryDirectory() as t:v=runpy.run_path('../../frames/native.py')['check'](f,Path(t))
    assert all(v[name(i)]['coord']==i for i in set(M)-set(P))
    for i in P:assert v['r'+str(i)]==[B(j,i) for j in M]
    for k,i in enumerate(X):
        assert v[f'a{k}']==[B(i,j) for j in M] and v[f'b{k}']==[B(i^d,j) for j in M]
    print('original ports, closure layers',lengths,'production witnesses',len(M)-len(P))
def count():
    import collections,functools,operator
    V=range(256)
    assert len(M)==120 and all(q(x^y)==q(x)^q(y)^B(x,y) for x in V for y in V)
    assert len(set(tuple(B(i,p) for p in P) for i in V))==256
    assert X==(1,2,10,17,112) and d==6
    s=functools.reduce(operator.xor,X)
    W=tuple(sorted(X+tuple(x^d for x in X)))
    assert len(list(cl([x for x in Z if x<x^d])))==168
    assert len(O)==64 and collections.Counter(map(mask,O))=={m:2 for m in range(32)}
    assert all(B(x,y)==(x^y not in [0,d]) for x in W for y in W)
    turns={i:[j^(i*B(i,j)) for j in V] for i in M}
    def step(w,i):return tuple(sorted(turns[i][j] for j in w))
    roots={i^j^u for i,j in it.combinations(X,2) for u in [0,d]}
    assert len(roots)==20 and {i for i in M if step(W,i)==W}==roots|{s,s^d}
    def orbit(w,acts,step):
        seen={w};work=[w]
        for t in work:
            for i in acts:
                u=step(t,i)
                if u not in seen:seen.add(u);work.append(u)
        return seen
    banks=orbit(W,P,step)
    images=orbit(X,roots,lambda x,i:tuple(turns[i][j] for j in x))
    assert len(banks)==22680 and len(images)==1920
    assert all(sum(t not in X for t in x)%2==0 for x in images)
    print('difference',d,'representatives',X,'parity reader',s,'banks',len(banks),'root turns',len(roots),'actions',len(images))
    import csv
    data=[(i,int(i in O),mask(i),B(i,s),int(i in W),int(i in roots)) for i in M]
    with open('readers.csv','w') as f:
        writer=csv.writer(f,lineterminator='\n');writer.writerow('mask sensitive signBits parity word root'.split());writer.writerows(data)
    # Exact minimum orthogonal reader panel. Choose signs 1,a,b,c,abc.
    walsh=[(k<<1)|(par(k)<<4) for k in range(8)]
    panel=[min(i for i in O if mask(i)==m) for m in walsh]
    Y=np.array([[(-1)**B(i,j) for i in panel] for j in X])
    assert (Y@Y.T==8*np.eye(5,dtype=int)).all()
    print('Walsh panel',panel)
if __name__=='__main__':
    assert __debug__
    count();native()
