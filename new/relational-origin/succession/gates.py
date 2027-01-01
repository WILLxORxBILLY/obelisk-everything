"""Pinned requests. Each signed register stores 256 independent bit lanes for the audit.
No identity fields, event timestamps or fresh labels occur in the controller."""
import hashlib
from collections import defaultdict
from functools import cache
from switch import J,E,U,B
from cut import *
from closure import add,span
ROSTER=dict(E=list(E),U=list(U))
H=[36,96,67,99,100]
src=Path('inputs/eight.json').read_bytes()
assert hashlib.sha256(src).hexdigest()=='b52031402055ff1ed2ab7a4e5f6e12cbe8c1f791ccf9be7c188827803dacb7f5'
PIN=json.loads(src)['runs']
P=[(6,33),(9,18),(105,106),(151,255)]
C=[bytes(sum(B[x][p]*B[y][r]for p,r in P)%2 for y in range(256))for x in range(256)]
ALL=(1<<256)-1
SIG=[sum(1<<i for i in range(256) if i>>j&1)for j in range(8)]
def mul(a,b,inverse=False):
    x,s=a;y,t=b
    return (x^y,s^t^(ALL*(C[x][y]^(int(inverse)&C[y][y]))))
def inv(a):
    return mul((0,0),a,True)
def signs(w):
    return sum(i>j for i,j in combinations(w,2))%2
def gen(u=128,w=()):
    if len(w)==8:
        assert u==128
        yield w
    elif len(w)!=4 or not B[u][H[4]]:
        for i in range(4):
            if w.count(i)<2 and B[u][H[i]]:
                yield from gen(u^H[i],w+(i,))
WIDE=list(gen())
STRICT=[w for w in WIDE if len(set(w[:4]))==4]
assert len(WIDE)==44 and len(STRICT)==16
def word(s):return tuple('ABCD'.index(x)for x in s)
def letters(w):return ''.join('ABCD'[i]for i in w)
mainwords=[word(x)for x in ('ABCDDABC','ABCDDCBA')]
def pin(t):
    r=next(x for x in PIN if x['tag']==t)
    return r['final'],[(p['actor'],p['target'])for p in r['events'][2:7]]
def bits(i):return [j for j in range(i.bit_length())if i>>j&1]
def value(X,k):return add(X[j]for j in bits(k))
@cache
def validate(X,m,w):
    assert len(span(X[:8]))==256
    if m:
        assert value(X,m)==X[8] and m<256
        d=((m.bit_count()+1)+sum(B[X[i]][X[j]]for i,j in combinations(bits(256|m),2)))&1
        assert d==sum(1^C[X[i]][X[i]] for i in bits(256|m))%2
    else:d=None
    if w:assert value(X,w)==X[9] and w<256
    return d

# The authorization machine can be reused for a new *actual* demand. Re-arming is
# excluded inside an open request. No proposal can advance it on its own.
class Boundary:
    def __init__(self):
        self.pending=False
    def offer(self):
        assert not self.pending
        self.pending=True
    def transfer(self,k,available):
        spent,accepted=step(k,available,not self.pending)
        self.pending=not spent
        return accepted

class Packed:
    """Independent eight-row implementation of payloads, with two dependent masks.
    The signed linear residues are stored explicitly here, not attributed to bare words."""
    def __init__(self,S):
        self.rows=S[:]
        self.coef={}
        self.phase={}
    def mask(self,i):return (1<<i)if i<8 else self.coef[i]
    def read(self,i):
        if i<8:return self.rows[i]
        return add(self.rows[j][0]for j in bits(self.mask(i))),self.phase[i]
    def put(self,i,j,back=False):
        r=mul(self.read(j),self.read(i),back)
        a=self.mask(i)
        if j>=8:
            self.coef[j]^=a;self.phase[j]=r[1]
        else:
            assert not a>>j&1
            self.rows[j]=r
            for d in self.coef:
                if self.coef[d]>>j&1:self.coef[d]^=a
    def bind(self,i,j,k):
        assert k not in self.coef
        self.coef[k]=self.mask(i)^self.mask(j)
        self.phase[k]=mul(self.read(i),self.read(j))[1]
    def retire(self,i,j,k):
        assert self.read(k)==mul(self.read(i),self.read(j))
        del self.coef[k],self.phase[k]

def gate(t,w,ten=True,fault=False,hit=False,stress=False):
    roots=list(zip(ROSTER[t],SIG))
    V=roots[:];R=Packed(V);q=Boundary()
    F,inst=pin(t)
    O=[F.index(x)for x in H]
    steps=[];test=[];charged=0
    def event(op,I,out,paid=True):
        nonlocal charged
        # Request, working input legs, committed egress. The guards receive only
        # physical availability. Independent values below are the validation oracle.
        k=2+len(I);full=(1<<k)-1
        q.offer()
        if stress:
            # Stops and omissions, partial routes, torn outputs and equal copies.
            for m in range(full):
                assert not q.transfer(k,m) and q.pending
        assert q.transfer(k,full) and not q.pending
        if stress:assert not q.transfer(k,full) and not q.pending
        before=[v[0]for v in V]
        x=D=None
        if op.startswith('open'):
            i,j=I;assert out==len(V) and B[V[i][0]][V[j][0]]
            V.append(mul(V[i],V[j]));R.bind(i,j,out)
        elif op.startswith('close'):
            i,j,l=I;assert l==len(V)-1 and V[l]==mul(V[i],V[j])
            R.retire(i,j,l);V.pop()
        elif op=='sample':x=V[7][1]
        elif op=='relative':
            z=mul(inv(V[9]),mul(V[7],V[O[0]]))
            assert z[0]==0;x=z[1]
        elif op=='central':
            V[7]=mul(V[7],(0,ALL));R.rows[7]=mul(R.rows[7],(0,ALL))
        else:
            i,j=I
            h=B[V[i][0]][V[j][0]]
            assert h==int(op not in ('refusal','cross','uncross'))
            if op!='refusal':
                back=op in ('uncross','undo')
                V[j]=mul(V[j],V[i],back);R.put(i,j,back)
        assert V==[R.read(i)for i in range(len(V))]
        after=[v[0]for v in V]
        m,b=R.coef.get(8,0),R.coef.get(9,0)
        D=validate(tuple(after),m,b)
        charged+=int(paid)
        steps.append([op,I,out,after,m,b,D,[s&1 for g,s in V],k,charged])
        return x
    event('open M',[0,1],8)
    event('cross',[6,8],8)
    assert [u[6]for u in steps]==[0,1]
    for i,j in inst:event('install',[i,j],j)
    assert [x[0]for x in V]==F
    if ten:event('open W',[7,O[0]],9)
    else:s0=event('sample',[7],None,False)
    ready=V[:]
    test=[V[7]]
    for a in w[:4]+(4,)+w[4:]:
        event('refusal' if a==4 else 'hit',[O[a],7],7,a!=4)
        test.append(V[7])
    assert V[7][0]==128 and V[7][1]^test[0][1]==signs(w)*ALL
    if fault:
        # Exogenous central perturbation immediately before measurement. Not a paid request.
        V[7]=mul(V[7],(0,ALL));R.rows[7]=mul(R.rows[7],(0,ALL))
    theta=event('relative',[9,7,O[0]],None,False) if ten else s0^event('sample',[7],None,False)
    assert theta==(signs(w)^fault)*ALL
    if theta:
        if hit:
            for a in [0,1,2]*2:event('repair',[O[a],7],7)
        else:event('central',[7],7)
    assert V==ready
    if ten:event('close W',[7,O[0],9],9)
    for i,j in reversed(inst):event('undo',[i,j],j)
    event('uncross',[6,8],8)
    event('close M',[0,1,8],8)
    assert V==roots and R.rows==roots and not R.coef and not R.phase
    assert charged==22+2*ten+(6 if hit else 1)*int(bool(theta))
    assert sum(map(lambda s:s[8],steps))==99+8*ten+(24 if hit else 3)*int(bool(theta))
    assert sum(len(s[1])for s in steps)==49+6*ten+(12 if hit else 1)*int(bool(theta))
    return steps,test,theta
def check_pins():
    for r in PIN:
        w=mainwords[r['mode']]
        L=gate(r['tag'],w,False)[0]
        L=[s for s in L if s[0] not in ('sample','central')]
        assert len(L)==len(r['events'])==23
        for a,b in zip(L,r['events']):
            assert a[3]==b['v']
            if 'D' in b:assert a[4]+256==b['D']['k'] and a[6]==b['D']['d']
            if 'actor'in b:assert a[1]==[b['actor'],b['target']]
        assert r['sign']==signs(w)
def price():
    # Charges are for equal-grade and equal-signed replays. Signed differences may
    # remove individual pairs. Compute the union for each symmetry shape.
    G=defaultdict(set);S=defaultdict(set);drops=Counter();strict=0;mult=Counter()
    def shape(w):
        m=0;l=[0]
        for i in w[:4]+(4,)+w[4:]:
            if i!=4:m^=1<<i
            l.append(m.bit_count())
        return tuple(l)
    data=[]
    for w in WIDE:
        X=gate('E',w)[1];V=gate('U',w)[1]
        l=shape(w)
        for i,j in combinations(range(10),2):
            assert (X[i]==X[j])==(V[i]==V[j])
            if X[i][0]==X[j][0]:
                G[l].add((i,j))
                if X[i]==X[j]:S[l].add((i,j))
                else:
                    assert X[i][1]^X[j][1]==ALL
                    drops[i,j]+=1
        data.append([letters(w),list(l),[v[0]for v in X],[v[1]&1 for v in X]])
        mult[max(Counter(X).values())]+=1
        if w in STRICT:
            assert len(set(X[:5]))==len(set(X[5:]))==5 and X[4]==X[5]
            strict+=1
    assert G==S and len(S)==6 and strict==16
    print('Signed collisions by level equal grade constraints for all six shapes. Pairs removed individually',sorted(drops.items()),'multiplicity',sorted(mult.items()))
    return data
def main():
    check_pins()
    counts=Counter();access=Counter();partial=0
    for t,w,ten,fault,hit in product(ROSTER,WIDE,range(2),range(2),range(2)):
        L,T,Q=gate(t,w,ten,fault,hit,True)
        counts[ten,L[-1][-1]]+=256
        access[ten,len(L),sum(s[8]for s in L),sum(len(s[1])for s in L)]+=1
        partial+=sum((1<<s[8])-1 for s in L)
    assert sum(counts.values())==180224
    print('Pinned four traces exact. Complete signed trajectories (witness flag, structural cost)',sorted(counts.items()))
    print('Requests, directed links, payload inputs per program',sorted(access.items()))
    print('Rejected pending partial masks, including omissions',partial,'also rejected every duplicate after consumption')
    data=price()
    save('words.json',json.dumps(data,separators=(',',':'))+'\n')
if __name__=='__main__':main()
