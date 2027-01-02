# items are the places of a net, each other to its next neighbours; only the register's rule: a meaning is a set of items, turn of m by a: m + a if a is other to an odd number of items of m
def nb(a): 
    x,y=a; return ((x+1,y),(x-1,y),(x,y+1),(x,y-1))
def beat(m,c):
    cand={b for a in m for b in nb(a) if (b[0]+b[1])%2==c}|{a for a in m if (a[0]+a[1])%2==c}
    return frozenset(m)^frozenset(a for a in cand if sum(b in m for b in nb(a))%2)
def show(m,r):
    return '\n'.join(''.join('#' if (x,y) in m else '.' for x in range(-r,r+1)) for y in range(r,-r-1,-1))
m=frozenset([(0,0)]); H=[m]
for t in range(1,33):
    m=beat(m,t%2); H.append(m)          # (0,0) has colour 0; the other colour goes first
print('items in it after each beat:',[len(h) for h in H])
print('after 7, 8 beats:'); print(show(H[7],9)); print(); print(show(H[8],9))
# law: value next at a = sum of neighbours now + value before
ok=all(((a in H[t+1])+(a in H[t-1])+sum(b in H[t] for b in nb(a)))%2==0 for t in range(1,30) for a in H[t+1]|H[t-1] if (a[0]+a[1])%2==(t+1)%2)
print('law holds:',ok)
for k in (1,2,3,4):
    T=2**k; far=lambda a:((a[0]+T,a[1]),(a[0]-T,a[1]),(a[0],a[1]+T),(a[0],a[1]-T)); box=[(x,y) for x in range(-34,35) for y in range(-34,35)]
    print('same law at scale',T,':',all(((a in H[t+T])+(a in H[t-T])+sum(b in H[t] for b in far(a)))%2==0 for t in (T,T+1,min(32-T,T+3)) for a in box if (a[0]+a[1])%2==t%2))
