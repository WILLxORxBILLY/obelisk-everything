"""Exact closure and causal reading on the inherited signed dispatches."""
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
from itertools import product
from functools import cache
from math import gcd
import csv,hashlib,json,sys
if not __debug__:raise RuntimeError('assertions required')
root=Path(__file__).resolve().parent
carrier=root.parent/'carrier'
def digest(file):return hashlib.sha256(file.read_bytes()).hexdigest()

def classes(sign,moves,states):
    classes=sign
    levels=[]
    while True:
        levels.append(len(set(classes.values())))
        index={}
        refined={u:index.setdefault(tuple(classes[a[u]] for a in moves),len(index)) for u in states}
        if levels[-1]==len(index):return refined,levels
        classes=refined

def bits(mask):
    while mask:
        t=mask&-mask
        yield t.bit_length()-1
        mask-=t

def span(masks,n):
    basis={}
    keep=[]
    for m in sorted(set(masks)):
        v=[(m>>j)&1 for j in range(n)]
        while any(v):
            i=next(j for j,w in enumerate(v) if w)
            if i not in basis:
                basis[i]=v
                keep.append(m)
                break
            v=[basis[i][i]*x-v[i]*y for x,y in zip(v,basis[i])]
            d=gcd(*v)
            if d>1:v=[x//d for x in v]
    return keep

def filtration(s,A,restore):
    n=len(s);allMask=(1<<n)-1
    @cache
    def children(a,m):
        plus=minus=0
        for j in bits(m):
            k=A[a][j]
            out=j if restore else k
            if s[k]:minus|=1<<out
            else:plus|=1<<out
        return plus,minus
    @cache
    def pull(a,m):
        return sum(1<<j for j,k in enumerate(A[a]) if (1<<k) & m)
    target=len(set(tuple(s[a[j]] for a in A) for j in range(n))) if restore else n
    ranks=[1];B=[allMask]
    while True:
        pool=B[:]
        for a in range(len(A)):
            for m in B:
                # A path reads the output sign after each command.
                for outcome in children(a,allMask):
                    pool.append(m&outcome if restore else pull(a,m&outcome))
        new=span(pool,n)
        if len(new)==len(B):break
        B=new;ranks.append(len(B))
    assert ranks[-1]==target
    if restore:
        seen=set()
        init=0
        for j in range(n):
            pattern=tuple(s[a[j]] for a in A)
            if pattern not in seen:
                seen.add(pattern);init+=1<<j
    else:init=allMask
    @cache
    def win(m,d):
        if m.bit_count()<=1:return True
        if m.bit_count()>2**d:return False
        for a in range(len(A)):
            u,v=children(a,m)
            if win(u,d-1) and win(v,d-1):
                return True
        return False
    def tree(m,d):
        if m.bit_count()==1:return 'done'
        if m==0:return None
        for a in range(len(A)):
            u,v=children(a,m)
            if win(u,d-1) and win(v,d-1):
                return [a,tree(u,d-1),tree(v,d-1)]
        raise AssertionError
    depth=0
    while not win(init,depth):depth+=1
    @cache
    def fixed(blocks,d):
        if not blocks:return ()
        if max(m.bit_count() for m in blocks)>2**d:return None
        for a in range(len(A)):
            nxt=tuple(sorted(z for m in blocks for z in children(a,m) if z.bit_count()>1))
            result=fixed(nxt,d-1)
            if result is not None:return (a,)+result
        return None
    static=depth
    while fixed((init,),static) is None:static+=1
    seq=fixed((init,),static)
    decision=tree(init,depth)
    def transcripts(adaptive):
        for j in bits(init):
            node=decision
            bits_read=''
            for i in range(depth if adaptive else static):
                if adaptive:
                    if node=='done':break
                    a=node[0]
                else:a=seq[i]
                k=A[a][j]
                b=s[k]
                bits_read+=str(b)
                if adaptive:node=node[1+b]
                if not restore:j=k
            assert not adaptive or node=='done'
            yield bits_read
    for flag,d in [(True,depth),(False,static)]:
        trans=list(transcripts(flag))
        assert len(set(trans))==target and max(map(len,trans))==d
    return dict(ranks=ranks,adaptive=depth,tree=decision,fixed=static,sequence=seq)

def profile(T,D,c):
    H=T[0]['H']
    n=4096*H
    states=[u for u in range(n) if (ord(T[0]['actions'][u])-65)//5==c]+[n]
    sign={u:u%2 for u in states}
    moves=[[u^(2*D["xor"][k]+(k!=0)) for u,s in enumerate(t["actions"]) for k in [(ord(s)-65)%5]]+[n] for t in T]
    m,levels=classes(sign,moves,states)
    size=levels[-1]
    reps=[min(u for u in states if m[u]==i) for i in range(size)]
    A=[[m[a[u]] for u in reps]for a in moves]
    assert all(a[a[j]]==j for a in A for j in range(size))
    s=[sign[u] for u in reps]
    assert all(tuple(m[a[u]] for a in moves)==tuple(a[m[u]] for a in A)for u in states)
    mass=[0]*size
    for u in states:
        mass[m[u]]+=1 if u<n else 512*H*(24 if H==13 else (9 if c else 16))
    assert sum(mass)==(200704 if H==13 else (6125 if c else 9826))
    result=dict(H=H,bin='AB'[c],actions=[t['mode']for t in T],levels=levels,sign=s,A=A,reps=reps,mass=mass)
    print("Copies",H,"bin","AB"[c],"point classes",levels)
    for restore in (True,False):
        f=filtration(s,A,restore)
        result['restored' if restore else 'running']=f
        print("restored" if restore else "running",f['ranks'],f['adaptive'],f['fixed'],f['sequence'],flush=True)
    return result

def fixture():
    f=carrier/'atlas'/'traces.json'
    assert digest(f)=='0866f8e1478f25acb335c908b4d582b0d554bc06c35df5928b12a5b41cd35fdc'
    D=json.loads(f.read_text())
    return D

def panels():
    D=fixture()
    for h in [1,13]:
        T=[r for r in D["traces"] if r["H"]==h and r["mode"]!='aligned']
        for c in range(1+(h==1)):
            yield profile(T,D,c)

examples=['Orbit','Cut','Gate']
def build(name):
    if name in ('Orbit','Cut'):
        orig={'Orbit':'Triple','Cut':'Threshold'}[name]
        f=carrier/(orig+'.obl')
        assert digest(f) in ('663d9c3f279b2fe53aca91deeaac10261d55f554fbd504bde17943003183db77','2d2fb298e4622e43b08cd0f5fc5788a7aa7cb7367757e108c7e89951ecaa80f8')
        return f.read_text().replace('model '+orig,'model '+name)
    assert name=='Gate'
    def read(k,v):return 'read '+k+' = ['+','.join(map(str,v))+']\n'
    return ('# First gate g, remote gate h, remote reach t, initial sign bit n.\n'
            'model Gate { case 16 }\n'+read('one',[1]*16)+''.join(read(k,v)for k,v in
            zip(('g','h','t','n'),zip(*product(range(2),repeat=4)))))+'''read zero = other(one,one)
read start = other(n,g)
read remote = change(start,t)
read remoteMove = change(remote,h)
read endBit = other(remote,remoteMove)
read reached = change(other(n,one),remote)
read both = change(other(n,one),remoteMove)
read again = other(start,g)
prove force(zero,0,other(again,n),0)
prove force(zero,0,other(reached,change(other(n,one),change(g,t))),0)
prove force(zero,0,other(both,change(reached,h)),0)
prove force(t,0,both,0)
refute covers([n,start,remote],both)
refute covers([start,remote,endBit],both)
refute covers([n,start],reached)
prove derive([n,remote,endBit],both)
prove derive([n,start],g)
prove perp([n,start,t,h])
'''
def abi(columns,keys):
    n=len(columns[keys[0]])
    result={tuple(columns[k][a] for k in keys):a for a in range(n)}
    assert len(result)==n==2**len(keys)
    return result

def turn_bank(t):
    rows=abi(t,['g0','g1','g2'])
    def bits(x,j):return [(x>>k)&1 for k in j]
    def parity(x,idx):return t['before'][rows[tuple(bits(x,idx))]]
    def turn(x,k):
        idx=[k]+[b for b in (range(9,12) if k>=9 else [2,5,8]) if b!=k]
        i=rows[tuple(bits(x,idx))]
        value=x
        for a,b in enumerate(idx):
            value^=(t['k'+str(a)][i]^t['g'+str(a)][i])<<b
        assert value==x^(1<<k)
        return value
    active,commands={},{}
    for x in range(4096):
        r=sum(parity(x,[j,j+3,j+6])<<j for j in range(3))
        neg=parity(x,[9,10,11])^(r.bit_count()%2)
        j=256*r+(x&63)+64*(x>>10)
        assert neg==x.bit_count()%2
        active[x]=(j,neg)
        commands[x]={'hold':x,'c0':turn(x,9),'c1':turn(x,10),'c2':turn(x,11),'z8':turn(x,8)}
    assert len(set(active.values()))==4096
    for x,(j,n) in active.items():
        for actor,delta in [('c0',0),('c1',64),('c2',128),('z8',1024)]:
            assert active[commands[x][actor]]==(j^delta,1-n)
    return active,commands

def compile_raw(t,b):
    active,commands=turn_bank(t)
    raw=sorted(active,key=active.get)
    def code(x):return 2*active[x][0]+active[x][1]
    cmds=[[code(commands[x][a])for a in ['hold','c0','c1','c2','z8']]for x in raw]
    steps=abi(b,['x','y','lo','register'])
    def lt(x,y):
        v=0
        for k in range(11):v=b['less'][steps[x>>k&1,y>>k&1,v,0]]
        assert v==(x<y)
        return v
    return raw,cmds,lt

def assigned(h,j,n,copy,lt):
    if h==13:return 'A' if not n or lt(copy,7) else 'hidden-'
    if not n:return 'A' if lt(j,1056) else 'B'
    return 'A' if lt(j,578) else 'B' if lt(j,1103) else 'hidden-'

def check_words(D,raw,cmds,lt):
    assert D['raw']==raw
    data=[]
    for h in (1,13):
        T=[r for r in D['traces'] if r['H']==h and r['mode']!='aligned']
        grouped=Counter()
        cells=Counter()
        pivot=Counter()
        for a in range(h):
            for i in range(286):
                C='A' if lt(i,16 if h==1 else 24) else 'B' if lt(i,25 if h==1 else 24) else 'F'+str(i)
                sign=1 if i<269 else -1
                grouped[i,0,sign,C]+=512
                cells[C,sign]+=512
            for x in range(4096):
                addr,n,j=x>>9,x%2,x>>1
                C=assigned(h,j,n,a,lt)
                grouped[286+addr,x%512,(-1)**n,C]+=1
                cells[C,(-1)**n]+=1
                assert (cmds[x][1]>>9,cmds[x][1]%2)==(addr,1-n)
                for t in T:
                    u=4096*a+x
                    r=ord(t['actions'][u])-65
                    assert D['bins'][r//5]==C
                    k=r%5
                    v=4096*a+cmds[x][k]
                    assert v==u^(2*D['xor'][k]+int(k!=0))
                    assert t['actions'][v]==t['actions'][u]
                    if t['mode']=='independent' and k:pivot[C]+=1
        path=root.parent/'signed'/'atlas'/f'partition{h}.csv'
        assert digest(path)=={1:'b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb',
                             13:'b31511e6408b1c9b9683607670367b896fbfaeae2c3dcdecb4b1965411758f74'}[h]
        expected=Counter()
        for i,k,s,w,c in list(csv.reader(path.read_text().splitlines()))[1:]:
            expected[int(i),int(k),int(s),c]+=int(w)
        assert grouped==expected and len({(i,k)for i,k,_,_ in grouped})==4382
        total=150528*h
        U=a=d=Q()
        for C in sorted(set(c for c,_ in cells)):
            w=cells[C,1]+cells[C,-1]
            m=Q(cells[C,1]-cells[C,-1],w)
            assert pivot[C]==w*(1-m*m)/2
            U+=w*(1-m*m)/total
            a+=w*(1-m*m)*m/total
            d+=w*m/total
        assert (d,U,a)==(Q(6,7),Q(4,147),Q(8,343))
        print('Copies',h,'raw atoms',4382*h,'mass',total,'matching',digest(path))
        print('Averaged lag-two disagreement versus independent draw',U/2,'given one-step independence')
        data.append(dict(H=h,atoms=4382*h,lag2=str(U/2),masses={C:[cells[C,1],cells[C,-1]]for C in pivot}))
    return data

def hidden(D,cmds,lt,gate):
    # Conditional alternatives for exactly the report 20 one-step channel.
    T={r['mode']:r['actions']for r in D['traces']if r['H']==1 and r['mode']!='aligned'}
    G=abi(gate,['g','h','t','n']) if gate else {}
    base={a:[cmds[x][(ord(v)-65)%5]for x,v in enumerate(s)]for a,s in T.items()}
    U=[x for x in range(1024,1536)if T['none'][x]=='A']
    assert len(U)==322
    assert all(a[x]in U for a in base.values()for x in U)
    assert all(base['both'][x]==base['c2'][x] and base['name'][x]==base['signed'][x]==x for x in U)
    acts=['none','c0','c1','c2','independent']
    pairs=[[512,576],[513,577]]
    types=[(0,0),(1,0),(2,0),(2,1),(3,1),(4,2)]
    alternatives=[];masks=[]
    for e,p in types:
        used=set(range(514,546-e))
        for i in range(2):
            if i<p:used.update(pairs[i])
            elif i<e-p:used.add(pairs[i][0])
        assert len(used)==32
        masks.append(sorted(used))
        F=base['independent'][:]
        for j in range(512,578):
            for x in [2*j+1,2*(j^128)]:F[x]=cmds[x][3 if j in used else 0]
        A=[base[a]for a in acts[:-1]]+[F]
        assert all(x==F[F[x]]for x in U)
        assert all(F[x]==base['independent'][x] for x in set(range(4096))-set(U))
        assert sum(F[x]!=x for x in range(4096))==2048
        if (e,p)==(2,0):assert F==base['independent']
        reached=both=0
        for j in range(512,578):
            k=j^64
            for n in range(2):
                x=2*j+1 if n else 2*(j^128)
                y=F[x];z=A[1][y];v=A[2][z];w=F[v]
                g=int(j in used);t=lt(k,578);h=int(k in used)
                if gate:
                    ix=G[g,h,t,n]
                    assert y%2==gate['start'][ix]
                    if y%2:
                        assert not z%2 and v%2==gate['remote'][ix] and w%2==gate['endBit'][ix]
                    assert gate['reached'][ix]==int(not n and y%2 and v%2)
                    assert gate['both'][ix]==int(not n and y%2 and v%2 and not w%2)
                if not n and y%2 and v%2:
                    reached+=1
                    both+=int(not w%2)
        assert (reached,both)==(e,2*p)
        alternatives.append(A)
    # sign observed at installation, then after every switch.
    def law(A,word,domain):
        R=Counter()
        for x in domain:
            y=x
            output=str(x%2)
            for a in word:
                y=A[a][y]
                output+=str(y%2)
            R[output]+=1
        return R
    probes=[]
    for d in range(1,5):
        nz=[];max_l1=0
        for word in product(range(5),repeat=d):
            L=[law(A,word,U)for A in alternatives]
            l1=0
            for key in set.union(*map(set,L)):
                cols=[R[key] for R in L];c=cols[0];b=cols[1]-c;r=cols[3]-cols[2]
                assert all(v==c+b*e+r*p for v,(e,p)in zip(cols,types))
                if d<3:assert b==0
                if d<4:assert r==0
                l1+=abs(r)
            if l1:nz.append(''.join(map(str,word)))
            max_l1=max(l1,max_l1)
        if d==4:assert nz==['4124','4214'] and max_l1==8
        print('Bridge words length',d,'checked',5**d,'P-sensitive',nz,'largest L1',max_l1)
    for w in [(4,1,2),(4,1,2,4)]:
        L=[law(A,w,range(4096))for A in alternatives]
        for R in L:R['0'*(len(w)+1)]+=269*512;R['1'*(len(w)+1)]+=17*512
        assert all(sum(R.values())==150528 for R in L)
        probes.append(dict(commands=[acts[i]for i in w],signBits=[dict(sorted(x.items()))for x in L]))
    for k,(e,p) in enumerate(types):
        assert probes[0]['signBits'][k]['0101']==527+e
        assert probes[1]['signBits'][k]['01010']==527+2*p
    # Signed difference of probability vectors with last visible moment P^2.
    W=[1,-4,4,2,-4,1]
    vectors=[[1,e,p,e*e,e*p,p*p]for e,p in types]
    assert [sum(v*z for v,z in zip(col,W))for col in zip(*vectors)]==[0,0,0,0,0,2]
    L=probes[-1]['signBits'];words=sorted(set.union(*map(set,L)))
    signed={x+':'+y:sum(w*z.get(x,0)*z.get(y,0)for w,z in zip(W,L))
            for x,y in product(words,repeat=2)}
    assert Counter(v for v in signed.values() if v)=={8:8,-8:8}
    TV=Q(sum(abs(v)for v in signed.values()),16*150528**2)
    assert TV==Q(8,150528**2)
    print('Two independent words, same gate law. Paired probe TV',TV)
    print('Two independent words, fresh gate law. Probe TV',0)
    def determinant(rows):
        if not rows:return 1
        return sum((-1)**i*x*determinant([v[:i]+v[i+1:] for v in rows[1:]]) for i,x in enumerate(rows[0]))
    assert determinant(vectors)==-4
    return dict(types=types,masks=masks,orbit=pairs,W=W,scale=8,probes=probes,TV=str(TV),
                hierarchy=[1,3,6],sign_ranks=[1,1,1,1,2,3,3,3,4,5,6],
                switch_ranks=[1,1,1,2,3,3,4,5,6],
                leaf_difference={k:v//8 for k,v in signed.items() if v})

def compose(out=None):
    for k in examples:assert (root/(k+'.obl')).read_text()==build(k)
    D=fixture()
    if out:
        raw,cmds,lt=compile_raw(out['Orbit'],out['Cut'])
    else:
        raw=D['raw']
        cmds=[[x^(2*d+int(k!=0))for k,d in enumerate(D['xor'])]for x in range(4096)]
        lt=lambda x,y:int(x<y)
    data=check_words(D,raw,cmds,lt)
    panel=list(panels())
    bridge=hidden(D,cmds,lt,out and out['Gate'])
    doc=dict(repairs=data,panel=panel,bridge=bridge)
    text=json.dumps(doc,sort_keys=True,indent=1)+'\n'
    target=root/'native.json'
    if '--write' in sys.argv[1:]:target.write_text(text)
    assert target.read_text()==text
    print('PASS')

if __name__=='__main__':
    if '--write' in sys.argv[1:]:
        for name in examples:(root/(name+'.obl')).write_text(build(name))
    compose()
