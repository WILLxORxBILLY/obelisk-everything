from menu import *
from bank import span
for a in [71,73,77,103,146,163,167,178,203,207,211,243]:
    for w in json.load(open(D/'single.json'))[str(a)]:
        f=start
        for x in w:f=reached(f,x)
        s=blind(w[:2])
        alive=set()
        for x,y in product(E,repeat=2):
            v=reached(f,x)
            seen=set(f+v+reached(v,y))
            for i in items(s):
                if len(span(L[i]&seen))==16:alive.add(i)
        print(w,s.bit_count(),len(alive))
