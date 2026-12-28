"""A full tour, its signed return and an order-sensitive force experiment."""
from Action import B, menu, follow, common
from Selection import seven

def cycle():
    unused = set(menu) - {24}
    nbr = {p:{q for q in menu if B(p,q)} for p in menu}
    a = [24]
    while unused:
        v = min(nbr[a[-1]] & unused, key=lambda c:(len(nbr[c] & unused),c))
        a.append(v)
        unused.remove(v)
    a = a[:2] + a[:1:-1]
    assert len(a)==len(set(a))==527 and set(a)==set(menu)
    assert all(B(p,q) for p,q in zip(a,a[1:]+a[:1]))
    return a

def check(a):
    initial = seven()
    first = bank = follow(initial,a[0],0)
    assert first.keys()==initial.keys()
    for i in range(1,8*len(a)+1):
        c = a[i%len(a)]
        old = a[(i-1)%len(a)]
        assert common(bank)=={0,old}
        assert all(c not in s for s in bank.values())
        for r in (0,1):
            nxt = follow(bank,c,r)
            assert nxt.keys()==initial.keys()
            assert all(s.keys()!=nxt[k].keys() for k,s in bank.items())
            assert follow(nxt,old,(i-1)%2)==bank
        bank = follow(bank,c,i%2)
        assert (bank==first)==(i==8*len(a))
    print("signed return after",i,"steps from first reply")

def components(bank):
    from Action import conflicts
    left=set(bank)
    answer=[]
    while left:
        component={min(left)}
        while True:
            more={j for j in left-component if any(not conflicts(bank[i],bank[j])
                                                     for i in component)}
            if not more:
                break
            component.update(more)
        left -= component
        answer.append(''.join(sorted(component)))
    return answer

def compare(a):
    from occurrence.loop import solvable
    from pathlib import Path
    rows=[]
    for j in [1,2,14,25]:
        b=a[:]
        b[1],b[j]=b[j],b[1]
        assert sorted(b)==sorted(a)
        s=seven()
        for c in b:
            s=follow(s,c,0)
            assert s
        parts=components(s)
        print(b[1],len(s),len(common(s)),parts)
        if j==2:
            assert parts==['ABCDEFG']
        rows.append((b[1],len(b),0,len(s),len(common(s)),int(solvable(s))))
    names='secondid lengthq positives survivors commoncount solvable'.split()
    data=['read '+name+' = ['+','.join(map(str,col))+']'
          for name,col in zip(names,zip(*rows))]
    lines=Path('Order.obl').read_text().splitlines()
    assert [l for l in lines if l.startswith('read ')]==data, data

if __name__=='__main__':
    a=cycle()
    check(a)
    compare(a)
