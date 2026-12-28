"""Construct signed detours and verify return on all feasible short blocks."""
from itertools import product
from Action import follow, common, B, beta
from Selection import seven
from dual import scan, sub, states
from occurrence.loop import solvable

zero=frozenset({0})

def steer(K,H,menu):
    path=[]
    assert len(K)==len(H)
    while K!=H:
        old=K&H
        v=min(H-K)
        if not any(B(k,v) for k in K):
            k=min(K-H)
            c=next(c for c in menu if B(c,v) and B(c,k) and
                   all(not B(c,u) for u in old))
            path.append(c)
            K=sub(K,c)
        path.append(v)
        assert any(B(k,v) for k in K)
        K=sub(K,v)
        assert old<K&H
    return path

def dual(K,L,menu):
    # Construct a d-space H paired onto the dual of L.
    H=zero
    while len(H)<len(L):
        v=next(v for v in sorted(L-{0}) if all(not B(v,h) for h in H))
        c=next(c for c in menu if B(c,v) and all(not B(c,h) for h in H))
        H=sub(H,c)
    assert all(any(B(v,h) for h in H) for v in L-{0})
    while len(H)<len(K):
        c=next(c for c in menu if c not in H and all(not B(c,h) for h in H))
        H=sub(H,c)
    return H

def detour(initial,w,rs,menu):
    K=common(initial)
    L=scan(zero,reversed(w))
    H=dual(K,L,menu)
    path=steer(K,H,menu)
    s=initial
    undo=[]
    for c,r in zip(path+list(w),[0]*len(path)+list(rs),strict=True):
        A=common(s)
        if c not in A:
            k=min(k for k in A if B(k,c))
            undo.append((k,next(iter(s.values()))[k]))
        s=follow(s,c,r)
        assert s.keys()==initial.keys() and len(common(s))==len(K)
    for c,r in reversed(undo):
        s=follow(s,c,r)
    assert initial==s
    return len(path),len(undo)

def small(n,h):
    menu=[x^(z<<5) for x,z in product(range(1<<n),repeat=2)
          if (x or z) and not (x&z).bit_count()%2]
    # All states with the first n-1 X charges in common with sign 0.
    s={i:t for i,t in enumerate(states(n,menu))
       if all(t.get(1<<j)==0 for j in range(n-1))}
    assert len(common(s))==2**(n-1)
    from dual import backwards
    total=0
    for k in range(1,h+1):
        for w in product(menu,repeat=k):
            if len(scan(zero,reversed(w)))>len(common(s)):
                continue
            for rs in product(range(2),repeat=k):
                if (0,1) not in backwards(w,rs):
                    detour(s,w,rs,menu)
                    total+=1
    print('wires',n,'detours through length',h,total)

def main():
    from Action import menu
    s=seven()
    for c in [24,40,4,8]:
        assert all(solvable(follow(s,c,r)) for r in range(2))
        s=follow(s,c,0)
    assert set(s)==set('ACG') and len(common(s))==16
    print("unsettled prefix",list(s),sorted(common(s)))
    for w in [[1,2,4,8],[32,64,128,256],[24,256]*15,[1,2,4,8,32]]:
        r=len(scan(zero,reversed(w))).bit_length()-1
        print("length",len(w),"rank",r,"setup and return",detour(s,w,[0]*len(w),menu))
    assert len(scan(zero,[1,2,4,8,16]))==32
    small(2,4)
    small(3,2)

if __name__=="__main__":
    main()
