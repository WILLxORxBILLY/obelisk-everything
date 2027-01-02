"""Beside the kept J, two cells.  A chain of acts, each touching the line of its moment: what does each leave sure, does one thing stay sure through all, and are J and that thing always silent to the three space words of the act?"""
import random,collections
src=open('corner.py').read(); exec(src[:src.index("fives=")]); rnd=random.Random(3); T=collections.Counter(); t=lambda a,x:x^a if w(a,x) else x
L=[frozenset((h,r,h^r)) for h in V for r in V if h!=r and not w(h,r)]
for _ in range(20000):
    l=rnd.choice(L); ws=[]
    for k in range(4):
        u=rnd.choice([u for u in V if any(w(u,x) for x in l)]); c,=[x for x in l if not w(u,x)]; x=min(l-{c}); ws.append(c); assert not any(w(c,z) for z in (x,u,x^u)); l=frozenset(t(u,z) for z in l)
    T['acts in a row with the same w: %d'%next((i for i in range(1,4) if ws[i]!=ws[0]),4)]+=1
print(dict(sorted(T.items()))); print('silent to every act beside J, other than J:',[x for x in V if all(not w(x,u) for u in V)])
