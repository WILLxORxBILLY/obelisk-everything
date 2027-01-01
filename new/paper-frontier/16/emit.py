"""Specialize live-hit products to an alternating seven-row trace panel."""
import json,sys
from functools import reduce
from operator import xor
from pathlib import Path
from frontier import run,squares,trace,rank
d=json.load(open('frontier.json'));G,r,w=d['seven'];Y=d['guards'];Z=squares(7)
def panel(P):
    if len(P)==6:
        A=P+[reduce(xor,P)]
        return A if reduce(xor,[Z[i] for i in A])==trace(G) else None
    for y in sorted(Y):
        if P and y<=P[-1] or rank(P+[y])<=len(P):continue
        z=panel(P+[y])
        if z:return z
def q(x):return (x&(x>>4)).bit_count()%2
def reps(P):
    i=len(P)
    if i==7:return P
    for x in range(1,256):
        if q(x) or rank(P+[x])<=i:continue
        if all(q(x^a)==(G[i]>>j&1) for j,a in enumerate(P)):
            z=reps(P+[x])
            if z:return z
def word(x):return ''.join("IXZJ"[(x>>i&1)+2*(x>>(4+i)&1)]for i in range(4))
def arr(L):return '['+','.join(map(str,L))+']'
def mul(a,b):return 'enact('+a+','+b+')'
def emit():
    # Original E comparison, all ten inputs and the peer's twelve-call word.
    sys.path.insert(0,str(Path.cwd().parent/'15'))
    from find import header,inst,bit,parity
    print(header)
    A,X,W,Y0=inst[0]
    Q=json.load(open('../15/find.json'))['Q']
    def path(x):
        if not x:return []
        for i in range(4):
            y=x^(1<<i)
            if y in Q and Q.index(y)<Q.index(x) and (bit(5,i)^parity(y&(15^(1<<i)))):return path(y)+[i]
        assert False
    def check(name,codes):
        bits=[]
        for k,x in enumerate(Q):
            inp=reduce(mul,[W[i] for i in path(x)],Y0)
            u=inp;z=x
            for i in codes:
                if bit(5,i)^parity(z&(15^(1<<i))):
                    z^=1<<i;u=mul(u,W[i])
            assert z==x
            a=W[next(i for i in range(4) if bit(5,i)^parity(z&(15^(1<<i))))]
            key=name+'r'+str(k)
            print(key+' = '+mul(mul(mul(mul(inp,a),'"inv"'),mul(u,a)),'"sign"'));bits.append(key)
        print('read '+name+' = '+arr(bits))
    print('read fixed = '+arr([0]*10))
    check('uniform',[ord(c)-65 for c in 'ABCABDCBDACD'])
    check('shorter',[0,1,0,2]*2)
    print('prove force(fixed,0,uniform,1)\nrefute derive([fixed],shorter)\nrefute force(fixed,0,shorter,1)')
    # A different, entirely algebraic four-slot presentation. No physical identification with E.
    P=panel([]);R=reps([])
    print('# Guards '+str(P)+'   signed masks '+str(R))
    for i,a in enumerate(R):print('word a'+str(i)+' = word("'+word(a)+'")')
    bits=[];ans=[]
    for j,h in enumerate(P):
        x,b,H=run(G,h,w);assert not x;ans.append(b)
        out=reduce(mul,['a'+str(i) for i in H],'plusI')
        bits.append('trace'+str(j));print(bits[-1]+' = '+mul(out,'"sign"'))
    assert sum(ans)%2
    print('read tracePanel = '+arr(bits))
    print('read expected = '+arr(ans))
    print('prove force('+arr([0]*7)+',0,other(tracePanel,expected),0)')
    print('refute derive(['+arr([0]*7)+'],tracePanel)')
if __name__=='__main__':emit()
