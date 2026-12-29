"""Silent, reciprocal finite examples with recurrent activity at every nonzero row."""
from itertools import product
from pathlib import Path
from ast import literal_eval

def example(levels):
    # 5 rows a=0,1 and 7 rows a=0,1,2. Last level is the bottom group.
    S=list(product(range(levels),range(2)))+[None]
    n=len(S)
    def mul(x,y):
        if None in (x,y): return None
        return (min(x[0]+y[0],levels-1),x[1]^y[1])
    def bit(x):
        if x is None: return 0
        if levels==2:return x[0]&x[1]
        return x[1]^(x[0]==1)
    e,g,y,zero=S[0],S[1],S[2],None
    assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(S,repeat=3))
    assert all(not bit(mul(x,x)) for x in S)
    assert all(mul(x,y)==mul(y,x) for x,y in product(S,repeat=2))
    q={x:sum(bit(mul(x,t))<<i for i,t in enumerate(S)) for x in S}
    assert len(set(q.values()))==n
    assert all(mul(x,g)!=x and mul(mul(x,g),g)==x for x in S[:-1])
    assert all(mul(x,y)!=zero for x in S[:-1])
    I={mul(y,t) for t in S}
    U={x for x in S if any(mul(x,t)==e for t in S)}
    assert I==set(S[2:]) and U==set(S[:2])
    chi=sum(1<<i for i,x in enumerate(S) if x in U)
    assert all((mul(x,t) in U)==(x in U and t in U) for x,t in product(S,repeat=2))
    assert (q[e]^chi) not in q.values()
    assert chi==(q[S[0]]^q[S[1]]^q[S[2]]^q[S[3]] if levels==2 else q[S[2]]^q[S[4]])
    first,second=(e,zero) if levels==2 else (g,y)
    assert first in U and second in I
    assert all(bit(mul(first,t))==bit(mul(second,t)) for t in U)
    if levels==3:
        line=next(l for l in Path('Missing.obl').read_text().splitlines() if 'compare = ' in l)
        assert literal_eval(line.split(' = ')[1])==[[bit(mul(x,y)) for y in S] for x in S]
        assert all((mul(first,t)==first)==(mul(second,t)==second) for t in U)
        assert all(bit(mul(x,g))!=bit(x) for x in S[:-1])
        assert all((bit(mul(x,y))^bit(mul(mul(x,y),y)))==(x in U) for x in S)
    reachable={e}
    while True:
        more=reachable|{mul(x,t) for x in reachable for t in (g,y,zero)}
        if more==reachable:break
        reachable=more
    assert reachable==set(S)
    print(n,'rows',*[f'{q[x]:0{n}b}'[::-1] for x in S],
          'required',f'{chi:0{n}b}'[::-1],'missing',f'{q[e]^chi:0{n}b}'[::-1])

if __name__=='__main__':
    example(2)
    example(3)
