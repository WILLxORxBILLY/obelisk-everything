"""All nonempty three-color blocks through length nine, up to reordering."""
from itertools import combinations_with_replacement as picks
from Crossing import view

def population(n):
    return [w for j in range(n+1) for w in picks(range(3),j)]

def m(w,y):
    return len(w)-2*w.count(y)

def adjust(y,d):
    return ((y+1)%3 if d>0 else y,)*abs(d)

def show(u,w):
    return view((0,tuple(sorted(u+w))))

def least(u,v,w,limit):
    for k in range(limit+1):
        for z in picks(range(3),k):
            if show(u,w+z)!=show(v,w+z): return k
    raise AssertionError('no witness within predicted depth')

def check():
    ys=range(3)
    pasts=population(3)
    count=0
    for size in range(1,10):
        costs=set()
        for w in picks(ys,size):
            cost=max(abs(m(w,y)) for y in ys)
            assert cost==size-2*min(w.count(y) for y in ys)
            costs.add(cost)
            for h in pasts:
                for y in ys:
                    d=m(w,y)
                    if d==0: continue
                    u=h+adjust(y,(0 if d>0 else -1)-m(h,y))
                    v=u+tuple(x for x in ys if x!=y)
                    assert show(u,())!=show(v,())
                    assert least(u,v,w,abs(d))==abs(d)
                    count+=1
        assert min(costs)==size-2*(size//3)
        assert max(costs)==size
        print('block length',size,'attained costs',sorted(costs))
    print('exact delay witnesses',count)

if __name__=='__main__':
    check()
