"""Unknown acyclic graph, one incoming comparison, and the 270 outgoing challenges."""
from fractions import Fraction
from itertools import combinations
from collections import Counter
import sys
from bank import V,axes,q,B,here
from occurrence import rpc
from finite_cut import book,questions,query,bit,ask
from calibration import pairs
import packed
assert __debug__

def source():
    p=(here/'native-bank.obl').read_text().split('case bank =')[0]
    p+='case bank = ['+', '.join(f'g{x}' for x in V)+']\n'
    p+='read identity = '+str(list(V))+'\n'
    real=[x for x in V if x and not q(x)]
    for x in real:p+=f'read sign{x} = compare(g{x},bank)\n'
    def panel(L):return '['+', '.join(f'sign{x}' for x in L)+']'
    basis=sum((list(pair) for pair in pairs),[])
    turns='['+', '.join(f'turn(g{i})' for i in axes)+']'
    p+='refute covers(sign6,identity)\n'
    p+=f'future6 = compile(bank,sign6,{turns})\n'
    p+=f'prove covers(future6,identity)\nprove reversible(bank,future6,sign6,{turns})\n'
    p+=f'prove perp({panel(basis)})\n'
    for x in basis:p+=f'refute perp({panel([y for y in basis if y!=x])})\n'
    p+='read shifted = '+str([B(t^32,6) for t in V])+'\n'
    p+='read flipped = other(sign6, shifted)\nprove force(sign6,0,flipped,1)\nprove force(sign6,1,flipped,1)\nrefute force(flipped,1,sign6)\n'
    return p

def trial(ts,i):
    # Independent 16-bit local interventions. The verifier never sends
    # relay answers to later sites. Its final expected bit is raw.
    h=[bit(t,(0,6)) for t in ts]
    z=questions[i]
    return [book()[t] for t in ts],h,z,sum(bit(t,z) for t in ts)%2

def dags(n):
    # Every labeled directed graph with no loops or opposed direct edges.
    edges=list(combinations(range(n),2))
    for i in range(3**len(edges)):
        children=[0]*n
        for x,y in edges:
            j,i=i%3,i//3
            if j==1:children[x]|=1<<y
            if j==2:children[y]|=1<<x
        desc=children[:]
        for v in range(n):
            for j in range(n):
                if desc[j]>>v&1:desc[j]|=desc[v]
        if not any(x>>j&1 for j,x in enumerate(desc)):yield children,desc

def validate(exe):
    packed.native(exe)
    path=here/'causal_front.obl'
    assert path.read_text()==source()
    d=rpc(exe,path)
    assert d==rpc(exe,path)
    val=d['values']
    assert len(set(val['future6']['class_of']))==256
    assert val['flipped']==[1]*256
    col={x:val[f'sign{x}'] for x in V if x and not q(x)}
    for x,w in col.items():assert w==[B(t,x) for t in V]
    weights=[sum(w[t] for w in col.values()) for t in V]
    assert Counter(weights)=={0:1,64:135,72:120}
    assert all(val['sign6'][t^32]!=val['sign6'][t] for t in V)
    blind=Fraction(sum(max(x+y,270-x-y) for x in weights for y in weights),65536*270)
    assert blind==Fraction(2123,4096)
    # All local herald bits as actual pullbacks after the 39 letters.
    w=query((0,6))['word']
    offset=ask((0,6),book()[0]+w)[1]//256
    for t,u in enumerate(book()):
        assert ask((0,6),u+w)==(0,6+256*(offset^val['sign6'][t%256]))
    for i in range(270):
        ts=[i,65535-i,i*37%65536]
        ws,h,z,b=trial(ts,i)
        assert b==bit(ts[0]^ts[1]^ts[2],z)
        assert h==[val['sign6'][t%256] for t in ts]
    counts=[]
    for n in [3,4,5]:
        size=ok=0
        for edges,reach in dags(n):
            size+=1
            if any(not (reach[j]>>(j+1)&1) for j in range(n-1)):continue
            ok+=1
            for j in range(1,n):
                future=reach[j]|(1<<j)
                assert future==(1<<n)-(1<<j)
                assert all(not (future>>v&1) or edges[v]&~future==0 for v in range(n))
        assert ok==2**((n-1)*(n-2)//2)
        counts.append((size,ok))
    print('herald sign 6, all 65536 scripts, 32 words +',len(d['judgments']),'front judgments, blind ceiling',blind)
    print('acyclic graphs and forced order',counts)
if __name__=='__main__':validate(sys.argv[1])
