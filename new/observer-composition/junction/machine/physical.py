"""A compact exact actuator for histories WITH a physical target. Valid records only."""
from lower import *
from native import source
import tempfile,subprocess,os
from itertools import product
Y=list(range(6))
S=list(range(6,57))
A=list(range(57,63))
status,m,h=63,64,65
V=[i^1 for i in Y]
L=list(range(66,79))
N=L[-1]+1
def anybit(xs,out,free):
    # XOR of OR into out with clean reusable workspace
    if len(xs)==1:return [(out,xs[0])]
    if len(xs)>len(free)+2:
        groups=[xs[j:j+7] for j in range(0,len(xs),7)]
        g=len(groups)
        w=[op for i,grp in enumerate(groups) for op in anybit(grp,free[i],free[g:])]
        return w+anybit(free[:g],out,free[g:])+inv(w)
    a=xs[0];w=[]
    for x,t in zip(xs[1:-1],free):
        w.extend([(t,x),(t,a),(t,a,x)])
        a=t
    return w+[(out,a),(out,xs[-1]),(out,a,xs[-1])]+inv(w)
def flags():
    z,d=L[:2]
    hit=[(z,a,v) for a,v in zip(A,V)]
    push=hit+[(m,z),(m,z,S[50])]+inv(hit)
    # Root iff upper 46 stack bits vanish. Six zero command bits request pop.
    ok=anybit(S[5:],z,L[1:])+anybit(A,d,L[2:])
    pop=ok+[(h,z),(h,z,d)]+inv(ok)
    return push+pop+[(h,m)]
def cswap(a,b,q):
    return [(a,b),(b,a,q),(a,b)]
def body():
    w=[(y,m,a) for a,y in zip(A,Y)]
    R=[m]+L[:5]
    carry=[op for i in range(5) for op in [(R[i+1],R[i]),(R[i+1],R[i],V[i])]]
    w+=carry
    g,p=L[5:7]
    for j in range(6):
        trig=[(g,R[j],V[j])]
        hi=[(p,A[k],V[k]) for k in range(j+1,6)]
        w+=trig+hi+[(A[j],g),(A[j],g,p)]+inv(hi)
        if j<5:w+=cswap(A[j],A[5],g)
        w+=inv(trig)
    w+=inv(carry)
    # Old A[0..4] -> stack low. Old stack top -> A[0..4].
    slots=S+A[:5]
    for i in range(1,56):w+=cswap(slots[0],slots[5*i%56],m)
    return w
C=flags();U=body()
P=C+[(status,h)]+U+[(m,h)]+inv(U)+inv(C)
def hit(y,a):return (((y&21)<<1 | (y&42)>>1)&a).bit_count()%2
def digit(y,a):
    j=next(k for k in range(6) if y>>(k^1)&1)
    return (a&31) if j==5 else ((a&31&~(1<<j))|((a>>5)<<j))
def code(y,s,a=0):return y+(s<<6)+(a<<57)
def walk(y,seq):
    r=[code(y,1)]
    for a in seq:
        assert hit(y,a)
        y^=a
        r.append(code(y,((r[-1]>>6)<<5)+digit(y,a)))
    return r
def fixture():
    for y in range(1,64):
        for a in range(64):
            for s in [1,32,1023,1<<45,(1<<46)-1,1<<50,(1<<51)-1]:
                x=code(y,s,a)
                if a:
                    ok=hit(y,a) and s<1<<50
                    q=code(y^a,(s<<5)+digit(y^a,a)) if ok else x
                elif s==1:q=x;ok=False
                else:
                    b,=[v for v in range(64) if hit(y,v) and digit(y,v)==s%32]
                    q=code(y^b,s>>5,b);ok=True
                yield x,q+(int(ok)<<63)
def native(x,w,d):
    src,_,_=source(w,bytearray(1+(x>>j&1) for j in range(N)),False)
    d.write_bytes(src)
    r=json.loads(subprocess.check_output([os.environ['B'],'run',str(d)]))['payload']['result']['values']
    assert all(r['r3']) and r['r5']==r['r1'] and not any(r['r8'])
    return sum(v<<i for i,v in enumerate(r['r1']))
if __name__=='__main__':
    from parallel import validate
    cases=validate(P,fixture(),N)
    traces=[]
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Actual.obl'
        for seq in [[1,4],[4,1]]:
            a=walk(10,seq)
            traces.append(a)
            for j in range(2):
                x=a[j]+(seq[j]<<57);y=a[j+1]
                assert native(x,P,path)==y+(1<<63)
                assert native(y,P,path)==x+(1<<63)
    f=63*sum(32**k for k in range(11))
    assert 62*(f//63)==2**56-2 and f.bit_length()==57
    near,far,fold=1,0,1
    near,far=32,0
    for i in range(10):
        fold+=near+far
        near,far=16*(near+far),15*near+16*far
    data=dict(states=str(f),fold=str(63*fold),foldBits=(63*fold).bit_length(),
      slots=N,scratch=N-64,program=count(P),sha=digest(P),flags=count(C),body=count(U),
      adjacentTurns=count(P)['turns']+84*sum(map(move,P)),tests=cases,records=traces)
    print(data,flush=True)
    (HERE/'physical.json').write_text(json.dumps(data,indent=2)+'\n')
