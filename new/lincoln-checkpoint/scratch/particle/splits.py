import itertools
def B(x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(2))%2
turn=lambda a,x: x^(a if B(a,x) else 0)
pairs={frozenset((a,b,a^b)) for a in range(1,16) for b in range(1,16) if B(a,b)}
splits={frozenset((p,q)) for p in pairs for q in pairs if all(B(x,y)==0 for x in p for y in q)}
print('meanings that form one other pair:',len(pairs),'| ways to split two pairs into two that leave each other alone:',len(splits))
s0=next(iter(splits)); seen={s0}; st=[s0]
while st:
    s=st.pop()
    for a in range(1,16):
        t=frozenset(frozenset(turn(a,x) for x in p) for p in s)
        if t not in seen: seen.add(t); st.append(t)
print('splits reachable from one split by turns:',len(seen),'-> no split is preferred:',len(seen)==len(splits))
one=[(a,b) for a in range(1,4) for b in range(1,4) if a!=b and B(a,b)==0]; print('one pair: silent different meanings (a split needs some):',len(one))
