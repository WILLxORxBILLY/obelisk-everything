from sparse import sparse
from menu import *
from turn import decide
sparse0=json.load(open(D/'sparse.json'))
five={}
for x,ws in json.load(open(D/'single.json')).items():
    a=int(x)
    b=min(blind(w[:w.index(a)]).bit_count() for w in ws)
    costs=[]
    for w in ws:
        f=start
        for v in w:f=reached(f,v)
        if decide(blind(w[:2]),empty,f,2):
            costs.append(blind(w[:w.index(a)]).bit_count())
    c=min(costs)
    print(a,b,c,flush=True)
    five[a]=sparse0[x] if c==b else sparse(a,c,0)
    assert five[a] is not False
save('five.json',five)
