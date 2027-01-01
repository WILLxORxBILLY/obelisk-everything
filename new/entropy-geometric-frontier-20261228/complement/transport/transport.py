"""Independent binary, signed and covariant replays on the actual masks."""
import csv,json,hashlib
from pathlib import Path
from collections import Counter
from functools import reduce
from operator import xor
assert __debug__
study=Path('../..')
used={}
def read(p):
    s=(study/p).read_bytes()
    used[p]=hashlib.sha256(s).hexdigest()
    return s.decode()
M=json.loads(read('margins/order/data.json'))['models']
L=list(csv.DictReader(read('marked/packet.csv').splitlines()))
z=read('cycle/winner.txt').strip()
A=json.loads(read('cycle/native/words.json'))['words'][0]
assert A['mode']=='alternating' and A['d']==266
assert len(L)==4382 and len({r['name']for r in L})==294
assert Counter((int(r['weight']),int(r['original']))for r in L[:286])=={(512,1):269,(512,-1):17}
assert len(z)==512
N=512;R=range(N);ALL=(1<<N)-1
def parity(x):return x.bit_count()&1
def bit(x,i):return (x>>i)&1
def basis(v):
    B={};I=[]
    for i,x in enumerate(v):
        while x:
            j=x.bit_length()
            if j not in B:B[j]=x;I.append(i);break
            x^=B[j]
    return I
def rank(v):return len(basis(v))
def bits(v):return sum(x<<i for i,x in enumerate(v))
def at(z,i,k):return bits(z[(i+j)%N] for j in range(k))
b,h,t=[1<<i for i in (532,533,534)]
P=[b]+list(map(lambda a:int(a,16),A['actors']))
assert len(P)==528 and P[19]==1<<279
def C(x):
    y=((x&((1<<266)-1))<<266)^((x>>266)&((1<<266)-1))
    return y^(4095 if x&b else 0)^(b if parity(x&4095) else 0)^(t if x&h else 0)^(h if x&t else 0)
def B(x,y):return parity(C(x)&y)
D=list(map(C,P))
def gram(A):return [bits(parity(C(x)&y)for y in A)for x in A]
def run(x,indices):
    for i in indices:
        if parity(x&D[i]):x^=P[i]
    return x
def probe(word):return run(b,reversed(word))
def script(d,k=0):
    teeth=[2*j-1 for j in range(max(1,k),d) if j&d!=j]
    return teeth+list(range(2*d,0,-2))
fixed=script(10);known=script(10,9)
assert fixed==[1,5,7,9,11,13,17,20,18,16,14,12,10,8,6,4,2]
assert known==[17,20,18,16,14,12,10,8,6,4,2]
shortcut=reduce(xor,(P[i]for i in (2,1,3,15,19)))
direct=reduce(xor,(P[i]for i in (0,3,15,19)))
assert B(shortcut,b)==1
G=gram(P);assert rank(G)==528
edges=[(i,j) for i,v in enumerate(G)for j in range(i+1,len(P))if bit(v,j)]
path=[0,*range(2,527,2),527]
assert sorted(edges)==sorted(list(zip(path,path[1:]))+[(2*i+1,path[i+2])for i in range(263)])
assert len(edges)==527
assert all(not B(P[i],P[i])for i in range(len(P)))
print('Hub and 527 masks: nonsingular comb,',len(edges),'edges. Actor 19 = 2^279.')
# The original packet names supply public grades; no fresh address table.
raw=[[None]*N for i in range(8)]
for r in L[286:]:
    a,x,q=int(r['name'])-286,int(r['leaves']),int(r['raw_rank'])
    assert raw[a][q]is None and (x^x>>3^x>>6)&7==a
    assert q==parity(x)|((x&63)<<1)|((x>>10)<<7)
    raw[a][q]=x
assert len({x for row in raw for x in row})==4096
def lift(w):
    e=int(w[::-1],2);y=[]
    while e:
        y.append(e);e^=e>>1|(e&1)<<511
    assert len(y)==265 and y[-1]==ALL
    return [bits(bit(v,j)for v in y) for j in R]
def load(x,J):return x^b^t^((J>>9&((1<<254)-1))<<12)^(h*(bit(J,263)^parity(x)))
def ranklist(w):
    a=list(map(int,w))
    return [at(a,i,9)for i in R]
old=ranklist(z)
F=dict(zip(old,old[1:]+old[:1]))
for j in [70,328]:F[j],F[j+1]=F[j+1],F[j]
new=[164]
for i in range(511):new.append(F[new[-1]])
assert F[new[-1]]==164 and len(set(new))==512
alt=''.join(str(x&1)for x in new)
assert ranklist(alt)==new
def checkpanel(W,order,J,g):
    S=[];out={}
    for m in (45,5,13,1,15,17):
        S.append(sum((-1)**parity(m&bits(int(W[(i+2*j)%N]) for j in range(6)))for i in R))
    out['moments']=S
    for name in ('Q','R'):
        stock=[0]*4;net=[0]*4
        for q in R:
            a=parity(q&17)+2*g[q] if name=='Q' else parity(q&257)+2*(g[q]^bit(q,2))
            sig=(-1)**(parity(q&81)^g[q])
            stock[a]+=1;net[a]+=sig
        out[name]=[stock,net]
    return out
data=dict(hashes=used,spine=path,edges=edges,known=known,fixed=fixed,models={})
for name,w in [('archive',z),('fourSteps',alt)]:
    order=ranklist(w)
    assert order==M[name]['rank']and w==M[name]['bits']
    phase=list(map(order.index,R))
    J0=lift(w);J=[J0[phase[q]] for q in R]
    assert rank(J)==265
    g=[int(w[(i+10)%512])for i in phase]
    assert all(g[q]==parity(q&261)^bit(J[q],10)for q in R)
    if name=='archive':
        for r in L[286:]:
            q=int(r['raw_rank'])
            assert g[q]==int(r['X6'])>>5 and (-1)**(parity(q&81)^g[q])==int(r['four_slide'])
    U=[[load(x,j) for x,j in zip(row,J)]for row in raw]
    X=U[0]
    S=gram(X)
    assert rank(X)==265 and rank(S)==2
    assert all(S[q]==bits((i^phase[q])&1 for i in phase) for q in R)
    assert rank(gram(X+[P[19]]))==4
    # Actual comparisons at the start and in chronological use of the fixed list.
    for q,x in enumerate(X):
        profile=bits([bit(J[q],0)]+[bit(J[q],i) for i in range(1,264)for _ in range(2)]+[1])
        assert bits(parity(x&r)for r in D)==profile
        y=x
        for i in range(1,528):
            k=parity(y&D[i])
            assert k==bit(profile,i)
            if k:y^=P[i]
        assert y==X[order[(phase[q]+1)%512]]
    assert len({tuple([bit(J[q],263),bit(J[q],10)]) for q in R})==4
    # Verify the entire family of minimum words on the actual target support.
    for d in range(1,264):
        a=script(d);assert len(a)==2*d+1-2**d.bit_count()
        u=probe(a)
        assert all(B(u,x)==int(w[(i+d)%512]) for i,x in zip(phase,X))
    for a,row in enumerate(U):
        assert rank(row)==265
        for i,q in enumerate(order):
            x=row[q]
            # address translations are stationary and silent to probes
            off=x^X[q]
            assert not B(off,b) and not B(off,P[19]) and not B(off,P[20])
            assert B(P[19],x)==bit(J[q],10)
            assert B(direct,x)==g[q]
            assert B(b,x^(shortcut*B(shortcut,x)))==g[q]
            for indices,c in ((fixed,0),(known,parity(q&132))):
                y=run(x,indices)
                assert B(b,y)==g[q]^c and run(y,reversed(indices))==x
    for a,row in enumerate(U):
        d=row[0]^X[0]
        assert all(u^v==d for u,v in zip(row,X))
        assert all(not B(d,u)for u in P+X)
    panel=checkpanel(w,order,J,g)
    for k in 'QR':assert panel[k]==M[name][k]
    panel.update(phase=phase,g=g,J9=[bit(x,9) for x in J],J10=[bit(x,10)for x in J],
                 gramSHA=hashlib.sha256(b''.join(x.to_bytes(64,'little')for x in S)).hexdigest())
    data['models'][name]=panel
    print(name,'J ranks',rank(J),'Gram ranks',rank(S),4,'moments',panel['moments'],'cut',panel['Q'],'rim',panel['R'])
    if name=='archive':
        oldX=X;oldJ=J;oldS=S;oldphase=phase;oldg=g
    else:
        assert oldS==S and all((i-j)%16==0 for i,j in zip(oldphase,phase))
        assert all(order[(i+256)%512]==old[(j+256)%512]for i,j in zip(phase,oldphase))
        bad=[q for q in R if oldg[q]!=g[q]]
        short=[q for q in R if bit(J[q]^oldJ[q],9)]
        assert bad==[70,71,140,143,144,147,328,329]and short==[70,71,328,329]
        assert all(B(probe(list(range(20,0,-2))),X[q]^oldX[q])==0 for q in short)
        assert all(B(P[i],oldX[140]^X[140])==0 for i in range(19))
        data.update(changes=bad,successors=short)
        print('Rank changes J9',short,'and sixth actor',bad,'Gram unchanged',panel['gramSHA'])
        # Ordered public hub deadline, checked directly on a delaying pair.
        x=oldX[140];y=X[140]
        for j in range(4745):
            assert B(b,x)==B(b,y)
            i=1+j%527;x=run(x,[i]);y=run(y,[i])
        assert B(b,x)!=B(b,y)
        print('Ordered first hub distinction at 140 after 4745 turns. Scripts 11 and 17, inverses and F4 shortcuts pass on 8192 inputs.')
# Role compression for a native fixture. All representatives are actual loaded states.
samples=[oldX[q]for q in basis([j&2047 for j in oldJ])]+[v[q]for v in (oldX,X)for q in bad]
assert len(samples)==27
data['basisRanks']=basis([j&2047 for j in oldJ])
data['caseRanks']=data['basisRanks']+bad+bad
data['caseVariants']=['archive']*19+['fourSteps']*8
data['caseSubspace']=rank(gram(P[:21]+samples))
Path('transport.json').write_text(json.dumps(data,separators=(',',':'))+'\n')


# Direct compressed .obl instance. Matrix is reconstructed from these actual roles.
def vec(v):return '['+','.join(map(str,v))+']'
def ox(parts):return reduce(lambda a,b:f'other({a},{b})',parts)
def turns(w,x):return reduce(lambda a,i:f'turn(p{i},{a})',w,x)
s=[];put=s.append
n=21+len(samples)
put('# Roles 0 through 20 are the hub and actual actors 1 through 20.')
put('# Remaining roles are the eleven basis rows, then the two versions of eight discrepancies.')
put('model Comb {')
put(' port '+vec(f'p{i}' for i in range(n)))
put(' compare = '+vec(vec(bit(r,i)for i in range(n))for r in gram(P[:21]+samples)))
put('}')
def bank(name,L):put('case '+name+' = '+vec(L))
items=[f'p{i}'for i in range(21,n)]
bank('targets',items)
def probeRead(name,j):
    put(f'read {name} = compare(p{j},targets)')
for i in range(11):probeRead(f'j{i}',max(2*i-1,0))
for i in range(9):put(f'read q{i} = '+ox(f'j{j}'for j in range(i+1)if j&i==j))
put('read zero = other(q0,q0)')
put('read answer = '+ox(['q0','q2','q8','j10']))
put('finder = '+ox(['p0','p3','p15','p19']))
put('quick = '+ox(['p2','p1','p3','p15','p19']))
put('read traced = compare(finder,targets)')
put('read one = compare(turn(quick,p0),targets)')
put('read short = compare('+turns(range(2,21,2),'p0')+',targets)')
put('read aware = compare('+turns(reversed(known),'p0')+',targets)')
put('read tiny = other(aware,other(q2,q7))')
put('read blind = compare('+turns(reversed(fixed),'p0')+',targets)')
# All directly executed target words share the same eleven-pulse suffix.
bank('forward',[turns(fixed,x)for x in items])
put('read measured = compare(p0,forward)')
put('read audit = other(measured,answer)')
put('prove force(zero,0,audit,0)')
for name in ('traced','one','tiny','blind'):
    put('prove force(zero,0,other('+name+',answer),0)')
pub=[f'q{j}'for j in range(9)]
for sig in [pub,pub+['j9'],pub+['short']]:
    put('refute covers('+vec(sig)+',answer)')
    put('refute derive('+vec(sig)+',answer)')
put('prove derive([q2,q7,aware],answer)')
put('prove derive([q0,q2,q8,j10],answer)')
for q in bad:put('prove force('+vec(pub)+','+str(data["caseRanks"].index(q))+',answer,"free")')
for i,q in enumerate(data['caseRanks']):
    g=data['models'][data['caseVariants'][i]]['g'][q]
    put(f'prove force({vec(pub+["j10"])},{i},answer,{g})')
put('prove force('+vec(pub)+',19,answer,"infeasible")')
put('prove perp('+vec(pub+["j10"])+')')
Path('Comb.obl').write_text('\n'.join(s)+'\n')
print('Native basis',data['basisRanks'],'judgments',sum(x.startswith(('prove ','refute '))for x in s))
