"""Discover a rank-nine access plane, then emit the protected .obl decoders."""
from pathlib import Path
from functools import reduce
from itertools import combinations
from operator import xor
from math import isqrt,prod
import json,sys,subprocess
here=Path(__file__).resolve().parent
exe=Path(sys.argv[1]).resolve()
repo=Path(sys.argv[2]).resolve()
sys.path[:0]=[str(here.parent/'dual27'/'peer'),str(here.parent/'closure21')]
from cut import I,rank,D,pack,Span,vv
from native import array,run,save,plus
def peer(f):
    return json.loads(subprocess.check_output(['git','-C',repo,'show',
    'd3b774febf4907adc2361aaa034fd0e321f1c7b1:new/discovery-uniform/'+f]))
def dot(x,v):return (x&v).bit_count()%2
def vector(x,M):return pack(dot(x,j)for j in M)
def bit(x,j):return x>>j&1
def ids(k):return [i for i in range(k.bit_length()) if bit(k,i)]
def keys():
    assert json.loads(Path('core.json').read_text())['keys']==I
    E=[tuple(r[x]for r in D)for x in I]
    # No affine 8-bit label even for all present answers alone.
    S=set(range(1,1024))-{x^y for i,x in enumerate(I) for j,y in enumerate(I)if E[i]!=E[j]}
    assert len(S)==104 and S==set(range(1024))-{x^y for x in I for y in I}
    assert not any((x^y)in S for x in S for y in S)
    p=peer('encoder/one.json')
    L=p['plan']['rows']
    assert L==[8,16,32,68,257,516,133] and I==p['keys']
    old=p['plan']['product']
    assert old==[9,4,7] and rank(L+old)==10
    assert len(set(p['encoding']))==231 and p['encoding']==[vector(x,L)+128*(dot(x,7)^dot(x,9)*dot(x,4))for x in I]
    pairs=[(x,y)for x,y in combinations(I,2)if not vector(x^y,L)]
    assert len(pairs)==105
    K=[x for x in range(1,1024) if not vector(x,L)]
    trial=0
    for z in sorted(S.intersection(K)):
        U=[j for j in range(1024)if not dot(z,j)]
        W={pack(dot(x^y,k) for x,y in pairs):k for k in reversed(U)}
        A=[j for j in U if any(dot(j,d)for d in K)]
        T=[pack(dot(x,v)for x,y in pairs)for v in A]
        V=[pack(dot(y,v)for x,y in pairs)for v in A]
        for i,u in enumerate(A):
            for j,v in enumerate(A[:i]):
                trial+=1
                t=(T[i]&T[j])^(V[i]&V[j])^((1<<len(pairs))-1)
                if t in W:
                    w=W[t];print('discovered at trial',trial,'omitted direction',z,'u,v,w',u,v,w)
                    assert (z,u,v,w)==(839,513,5,6) and rank(L+[u,v,w])==9
                    M=L+[u,w];assert vv(M,160)==v
                    assert len({vector(x,L)+128*(dot(x,w)^dot(x,u)*dot(x,v))for x in I})==231
                    return M,dict(trials=trial,plane=K,safe=sorted(S),pairs=pairs,source=old,chosen=[u,v,w])
    raise AssertionError
def verifybank():
    p=peer('banks/live.json')
    cols=[0,(1<<len(I))-1]+[pack(bit(x,j)for x in I)for j in range(10)]
    for op,x,y in p['nodes']:
        assert op in ('other','change')
        cols.append(cols[x]^cols[y]if op=='other'else cols[x]&cols[y])
    assert [cols[i]for i in p['roots']]==[pack(bit(r[x],j)for x in I)for r in D for j in range(64)]
    assert sum(a=='change'for a,*_ in p['nodes'])==159 and len(p['nodes'])==2799
    print('PASS peer 159 products 2640 XORs on all 118272 live residual bits')
def primes(P,M):
    def prime(n):return n>1 and all(n%d for d in range(2,isqrt(n)+1))
    assert all(prime(p)and p%8 in (3,5)for p in P)
    def sig(q):return pack(pow(q,(p-1)//2,p)!=1 for p in P)
    need={i:1+(i.bit_count()>1)for i in M}
    C={i:[] for i in M}
    q=1
    while need:
        q+=8
        if not prime(q):continue
        i=sig(q)
        if i in need:
            C[i].append(q)
            if len(C[i])==need[i]:del need[i]
    out=[]
    for i in M:
        fs=C[i];Q=prod(fs)
        assert sig(Q)==(i if len(fs)==1 else 0)
        for x in range(1<<len(P)):
            d=prod(P[j]for j in ids(x))
            # All potentially nontrivial odd local symbols, including the data places.
            ok=not (sig(Q)&x) and all(pow(d,(p-1)//2,p)==1 for p in fs)
            assert ok==(not dot(i,x))
        if len(fs)==2:
            j,k=ids(i)[:2]
            assert not dot(i,(1<<j)|(1<<k)) and bit(sig(fs[0]),j)
        out.append(dict(mask=i,factors=fs,depth=[2,Q+1]))
    print('partners',len(P),len(M),'last prime',q,'largest product',max(prod(c['factors'])for c in out))
    return out
def script(M,X,name,P,compact=False,native=True):
    n=len(M);r=next(i for i in range(1,n+3)if (1<<i)>=1+i+n)
    L=[i for i in range(1,1<<r)if i&(i-1)][:n];H=L+[1<<i for i in range(r)]
    B=M+[reduce(xor,(a for a,b in zip(M,L) if bit(b,i)),0)for i in range(r)]
    m=len(B)
    assert rank(M)==n and len(set(H))==m and set(H)==set(range(1,m+1))
    bits=lambda x:vector(x,M)
    def dst(x):
        v=bits(x)
        return ((v&127)+128*(bit(v,8)^bit(v,7)*dot(v,160))+(v>>9<<8))if compact else v
    # Compile each attained error atom by upper-interval cancellation on a downset.
    pairs=[];known={1<<j for j in range(r)}
    for u in L:
        a=u&-u;b=u^a
        assert a in known and b in known
        pairs.append([u,a,b]);known.add(u)
    delta=[[p for p in L if p&u==u]for u in L]
    for s in [0]+H:
        ev={1<<j:bit(s,j)for j in range(r)}
        for u,a,b in pairs:ev[u]=ev[a]&ev[b]
        assert [sum(ev[q]for q in v)%2 for v in delta]==[int(t==s)for t in L]
    raw=[vector(x,B)for x in X]
    assert all(reduce(xor,(H[j]for j in ids(v)),0)==0 for v in raw)
    tar=[dst(x)for x in X];assert len(set(tar))==len(X)
    err=[0]+[1<<i for i in range(m)]
    table={y^e:(x,j)for x,y in zip(X,raw)for j,e in enumerate(err)}
    assert len(table)==len(X)*(m+1)
    for v,(x,j) in table.items():
        s=reduce(xor,(H[i]for i in ids(v)),0)
        assert s==([0]+H)[j]
        correction=pack(sum((s&p)==p for p in q)%2 for q in delta)
        a=(v&((1<<n)-1))^correction
        assert a==bits(x)
        if compact:assert ((a&127)+128*(bit(a,8)^bit(a,7)*dot(a,160))+(a>>9<<8))==dst(x)
    bad=[]
    for j in range(m):
        w=next(([a,b,*table[a],*table[b]] for a in table if (b:=a^(1<<j))in table and table[a][0]!=table[b][0]),None)
        bad.append(w)
    print(name,'states',len(X),'received',len(table),'puncture collisions',sum(bool(v)for v in bad),'of',m,'products',n+int(compact))
    assert all(bad)
    info=dict(name=name,masks=B,columns=H,pairs=pairs,delta=delta,data=P,states=X,clean=raw,goal=tar,omit=bad)
    if P:info['certificates']=primes(P,B)
    if not native:return info
    Y=list(table);O=[dst(table[y][0]) for y in Y]
    src=['model '+name+' { case '+str(len(Y))+' }']
    def put(t,x):src.append('read '+str(t)+' = '+x)
    for j in range(m):put('y%d'%j,array(bit(y,j)for y in Y))
    for j in range(r):put('p%d'%(1<<j),plus('y%d'%i for i,h in enumerate(H)if bit(h,j)))
    for u,a,b in pairs:put('p%d'%u,'change(p%d,p%d)'%(a,b))
    for j,s in enumerate(delta):put('x%d'%j,plus(['y%d'%j]+['p%d'%u for u in s]))
    put('blank','other(y0,y0)')
    if compact:put('tag','other(x8,change(x7,other(x5,x7)))')
    w=8 if compact else n
    outs=['x%d'%j for j in range(w)]
    if compact:outs[-1]='tag'
    for j,o in enumerate(outs):
        put('target%d'%j,array(bit(v,j)for v in O))
        src.append('prove force(blank,0,other(%s,target%d),0)'%(o,j))
    src+=['prove force(blank,0,x0,"free")','prove force(blank,1,x0,"infeasible")',
          'refute covers(y0,x0)','prove derive('+array(outs)+',target0)']
    if compact:
        src+=['refute derive('+array(outs[:-1]+['x8'])+',tag)']
        for j in range(10):
            put('pin%d'%j,array(bit(table[y][0],j)for y in Y))
            src.append('prove derive('+array(outs)+',pin%d)'%j)
        src.append('refute covers('+array(['x%d'%i for i in range(7)])+',tag)')
    val,info['native']=run(exe,name,'\n'.join(src)+'\n')
    assert info['native']['cost']['checker']==n+int(compact)
    assert [pack(val[k][j] for k in outs)for j in range(len(Y))]==O
    return info
M,info=keys()
verifybank()
p=[3,5,11,13,19,29]
six=script([1<<j for j in range(6)],list(range(64)),'SixPorts',p)
assert [z['factors']for z in six['certificates']]==[[1049],[313],[3769],[6961],[4801],[5641],[977,2777],[2969,3209],[457,1657],[1609,2161]]
live=script(M,I,'Active',p+[37,43,53,59],True)
packet=script(M+[1024,2048,4096],[x+1024*i for i in range(8)for x in I],'Packet',[],True,False)
missing=set(range(8192))-{x^y for x in packet['states'] for y in packet['states']}
assert missing=={s+(t<<10)for s in info['safe'] for t in range(8)}
assert len(missing)==832 and not any(x^y in missing for x in missing for y in missing)
print('PASS 832 missing packet differences with no additive triple')
forty=script([1<<j for j in range(40)],[0]+[1<<j for j in range(40)],'Forty',[],False,False)
save('evidence.json',dict(six=six,live=live,packet=packet,forty=forty,search=info))
