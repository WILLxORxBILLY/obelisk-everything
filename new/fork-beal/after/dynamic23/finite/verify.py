"""Live signed quotient and newly independent receipts, with endogenous A-production."""
import sys,pathlib,tempfile,subprocess,hashlib,os
from collections import Counter
base=pathlib.Path(__file__).resolve().parent
assert pathlib.Path.cwd()==base
sys.path.insert(0,str(base.parent.parent/'controller22'))
from model import *
from proof import Span,col,bits,rank,product
from native import array,plus,run
P=data['words'];F=data['signed'][-1];G=[states[f]['grade']for f in F]
N=[[P.index(w+a)if w+a in P else i for a in abc]for i,w in enumerate(P)]
ids=range(len(P))
def add(S,x):return S|{s^x for s in S}
def basis(c):
    S=frozenset([0])
    for x in c:S=add(S,x)
    return S
def contacts(a):
    R=[(a^g)*pair(a,g)for g in G]
    H=[r if w and w[-1]!='E' else 0 for w,r in zip(P,R)]
    W=[basis(H[P.index(w[:k+1])]for k in range(len(w)))for w in P]
    T=[basis(H[j]for j,v in enumerate(P)if len(v)>len(w) and v.startswith(w))for w in P]
    L=[u&v for u,v in zip(W,T)]
    inc=[tuple(int(i!=j and H[j]not in W[i])for j in n)for i,n in enumerate(N)]
    q=labels(zip(F,inc));Q=[q]
    while True:
        nxt=labels((c,tuple(q[j]for j in n))for c,n in zip(q,N))
        if nxt==q:break
        q=nxt;Q.append(nxt)
    return H,W,T,L,inc,Q
H,W,T,L,inc,Q=contacts(36);q=Q[-1]
I=[q.index(c)for c in sorted(set(q))]
V=sorted(set(H)-{0})
M=[sum((a in t)<<j for j,a in enumerate([128,164]))for t in L]
Z=[sum(G[j]==G[i] for j in I[:c]) for i,c in zip(ids,q)]
def mismatch(u,v):return next(([i,j] for j in ids for i in range(j) if u[i]==u[j] and v[i]!=v[j]),None)
def survey():
    assert labels(zip(F,L))==labels(zip(F,M))==labels(zip(G,Z))==q
    assert labels(zip(F,T))==F
    assert len(I)==121 and max(Z)==14
    assert len(basis(form))==256
    d=[(i,j) for i,j in combinations(ids,2)if F[i]==F[j] and q[i]!=q[j]]
    assert min(d)==(4,119)and min(len(P[i])for i,j in d)==4
    print('state counts',len(set(F)),*[len(set(v))for v in Q])
    print('first collision',d[0],P[4],P[119],'pairs',len(d),'old plus W',len(set(zip(F,W))),'old plus L',len(set(zip(F,L))))
    print('old fibre multiplicities',sorted(Counter(Counter(F[i]for i in I).values()).items()))
    print('new per grade',sorted(Counter(G[i]for i in I).items()))
    print('M at old 24',[(P[i],M[i])for i in I if F[i]==24])
    print('last splits',[(P[i],P[j])for i,j in d if Q[-2][i]==Q[-2][j]])
    s=[]
    for k in range(7):
        s.append([r for r in combinations(V,k) if all(any((x in L[i])!=(x in L[j]) for x in r)for i,j in d)])
    assert s[0]==s[1]==[] and s[2]==[(128,164)]
    print('probe menu',V,'working by size',list(map(len,s)))
    for i in ids:
        for a,j in enumerate(N[i]):
            y=0 if j==i else H[j]
            assert add(W[i],y)==W[j]
            assert T[j]<=T[i] and y in T[i] and inc[i][a]==(y not in L[i])
            assert add(L[i],y)&T[j]==L[j]
    assert all(q[N[i][a]]==q[N[I[q[i]]][a]]for i in ids for a in range(5))
    save('data.json',dict(H=H,W=list(map(sorted,W)),T=list(map(sorted,T)),L=list(map(sorted,L)),inc=inc,q=q,rounds=Q,M=M,Z=Z,F=F,P=P,N=N,menus=s))
if __name__=='__main__':survey()
def status(i):return int(P[i] in data['terms'])+2*data['terms'].get(P[i],0)
def out(i,a):
    j=N[i][a] if a is not None else i
    return G[j]+256*Z[j]+4096*(j!=i)+(status(i)<<13)+(status(j)<<15)+((0 if a is None else inc[i][a])<<17)
def design(m):
    unit=(1<<len(I))-1;one=31<<12
    raw=bits([G[i]+256*Z[i]for i in I],12)
    B=Span([unit]);wires=[one];gates=[];depth=[0]
    for i,c in enumerate(raw):
        if B.add(c):wires.append(1<<i);depth.append(0)
    for d in range(2):
        pairs=list(combinations(range(1,len(B)),2))
        if d:pairs.sort(key=lambda p: ((p[0]*51903+p[1]*14707)%137))
        for i,j in pairs:
            if len(B)<m and B.add(B.cols[i]&B.cols[j]):
                gates.append([wires[i],wires[j]])
                wires.append(1<<(16+len(gates)))
                depth.append(1+max(depth[i],depth[j]))
    assert len(B)==m
    raw=B.cols[:]
    T=Span(raw+[v for a in range(5)for v in bits([out(i,a)for i in I],18)])
    for k in range(1,200):
        a=(k*7117788795595071+k*k*69122113)%(1<<m)
        x=mix(raw,a)
        D={}
        for j,y in enumerate(raw):
            r=T.reduce(x&y)[0];b=1<<j
            while r and r.bit_length() in D:
                u,v=D[r.bit_length()];r^=u;b^=v
            if r:D[r.bit_length()]=(r,b)
            elif B.add(x&mix(raw,b)):
                gates.append([mix(wires,a),mix(wires,b)])
                wires.append(1<<(16+len(gates)))
                depth.append(1+max(depth[i] for i in indices(a|b)))
        if len(B)==len(T):break
    print(m,len(B),len(T),k)
    return B,wires,gates,depth
def proposed(exe):
    B,wires,gates,depth=design(45)
    assert len(B)==79 and len(gates)==70
    def matrix(i):return sum((out(i,a)^out(i,4))<<(18*a) for a in range(4))
    def simple(x,y):return sum(y<<(18*a) for a in indices(x))
    slices=[matrix(i)^matrix(I[0])for i in I]
    span=Span(slices);sub=Span();factors=[]
    for x in range(1,16):
        D={}
        for i in range(18):
            y=1<<i;p=span.reduce(simple(x,y))[0]
            while p and p.bit_length() in D:
                a,b=D[p.bit_length()];p^=a;y^=b
            if p:D[p.bit_length()]=(p,y)
            elif sub.add(simple(x,y)):factors.append((x,y))
    print('mixed rank',len(span),'simple basis',len(sub),'offer masks',sorted(Counter(x for x,y in factors).items()))
    assert len(sub)==len(span)==29
    targets=bits([out(i,4)for i in I],18)
    outs=[mix(wires,B.get(x))for x in targets]
    for a in range(4):
        for j in indices(out(I[0],a)^out(I[0],4)):outs[j]^=1<<(12+a)
    terms=bits([sub.get(x)for x in slices],len(sub))
    for t,(x,y) in zip(terms,factors):
        gates.append([x<<12,mix(wires,B.get(t))])
        for j in indices(y):outs[j]^=1<<(16+len(gates))
    outs.append(outs[12]^(31<<12))
    assert len(gates)==99
    net=dict(gates=gates,outputs=outs,factors=factors)
    save('net.json',net)
    pairs=list(product(I,range(5)))
    def source(i,a):return G[i]+256*Z[i]+(1<<(12+a))
    tests=[source(i,a)for i,a in pairs]
    wanted=[out(i,a)+(int(i==N[i][a])<<18)for i,a in pairs]
    src=['model Repair { case '+str(len(pairs))+' }']
    names=[]
    for i in range(17):
        names.append('x'+str(i))
        src.append('read x%d = '%i+array(v>>i&1 for v in tests))
    def read(mask):return plus(names[i]for i in indices(mask))if mask else 'other(x0,x0)'
    for i,(u,v)in enumerate(gates):
        src.append('read b%d = change('%i+read(u)+','+read(v)+')')
        names.append('b'+str(i))
    for i,x in enumerate(outs):src.append('read y%d = '%i+read(x))
    src.append('# Independent checks. No oracle above.')
    src.append('read unit = '+read(31<<12))
    for i in range(19):
        src+=['read spec%d = '%i+array(v>>i&1 for v in wanted),'prove force(unit,1,other(y%d,spec%d),0)'%(i,i)]
    src+=['prove force(y18,1,y17,0)','prove force(y12,1,y17,"free")','prove force(unit,0,y17,"infeasible")']
    vals,receipt=run(exe,'Repair','\n'.join(src)+'\n')
    assert receipt['cost']['checker']==len(gates)
    words=[sum(vals['y'+str(k)][i]<<k for k in range(19))for i in range(len(pairs))]
    assert words==wanted
    def wire(x,a):
        x|=1<<(12+a)
        for i,(u,v) in enumerate(gates):x|=(dot(x,u)&dot(x,v))<<(17+i)
        return sum(dot(x,m)<<i for i,m in enumerate(outs))
    current=[128]
    for i,w in enumerate(P):
        if i:current.append(wire(current[P.index(w[:-1])],abc.index(w[-1]))&4095)
        assert current[i]==source(i,0)&4095
    for i,a in product(ids,range(5)):
        y=wire(current[i],a)
        assert y==words[5*q[i]+a] and y&4095==current[N[i][a]]
    print('reachable feedback',len(pairs),'class cases',len(ids)*5,'prefix cases. State depths',sorted(Counter(depth).items()))
    return receipt
def acquisition(exe):
    src=['model Acquisition {',' port '+array('p'+str(i)for i in range(8)),' compare = '+array(form),'}']
    for i,a in enumerate(axes):src.append('a'+abc[i]+' = '+plus('p'+str(k)for k in indices(a)))
    src+=['zeroProfile = other(p7,p7)','g0 = other(zeroProfile,p7)','r0 = other(zeroProfile,zeroProfile)']
    for i,w in enumerate(P):
        if i==0:continue
        parent='g'+str(P.index(w[:-1]))
        paid=w[-1]!='E'
        now='turn(a'+w[-1]+','+parent+')'if paid else 'other('+parent+',zeroProfile)'
        src.append('g%d = '%i+now)
        src.append('r%d = '%i+('produce(aA,g%d)'%i if paid else 'other(zeroProfile,zeroProfile)'))
    src.append('case receipts = '+array('r'+str(i)for i in ids))
    src.append('read ones = '+array([1]*len(P)))
    for j in range(8):
        src+=['read h%d = compare(p%d,receipts)'%(j,j),
              'read check%d = '%j+array(pair(1<<j,v)for v in H),
              'prove force(ones,1,other(h%d,check%d),0)'%(j,j)]
    src+=['read oldState = '+array(F),'read newState = '+array(q),'read grade = '+array(G),'read packet = '+array(Z)]
    for j in range(2):src.append('read m%d = '%j+array(v>>j&1 for v in M))
    for j in range(7):src.append('read bit%d = '%j+array(v>>j&1 for v in F))
    bs=','.join('bit%d'%j for j in range(7))
    def gain(path,i):
        answer=0
        for a in path:
            j=abc.index(a);answer=inc[i][j];i=N[i][j]
        return answer
    src+=['read tailBit = '+array(gain('EBDDC',i)for i in ids),
          'prove force(oldState,4,tailBit,"free")','prove force(newState,4,tailBit,0)',
          'prove force(newState,63,tailBit,1)','refute covers(oldState,tailBit)',
          'refute derive(['+bs+'],tailBit)','prove derive(['+bs+',m0,m1],tailBit)',
          'refute covers([oldState,m0],newState)','refute covers([oldState,m1],newState)',
          'prove covers([oldState,m0,m1],newState)','prove covers(newState,[oldState,m0,m1])',
          'prove covers([grade,packet],newState)','prove covers(newState,[grade,packet])']
    vals,receipt=run(exe,'Acquisition','\n'.join(src)+'\n')
    for i in ids:
        assert vals['r'+str(i)]['coord']==H[i]
        assert vals['g'+str(i)]['coord']==G[i]
    return receipt
if __name__=='__main__':
    exe=pathlib.Path(sys.argv[1]).resolve()
    save('native.json',dict(acquisition=acquisition(exe),repair=proposed(exe)))
