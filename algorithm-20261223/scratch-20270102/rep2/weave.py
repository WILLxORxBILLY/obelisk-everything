import itertools
ch=['A','B','C']; third=lambda X,Y:[c for c in ch if c not in (X,Y)][0]
els=[(s,X) for X in ch for s in (1,-1)]
pairs=[(x,y) for x in els for y in els if x[1]!=y[1]]
base=sorted({tuple(sorted([x,y])) for x,y in pairs})
assert len(pairs)==24 and len(base)==12
good=0; tables=0
for bits in itertools.product((1,-1),repeat=12):
    tab={}
    for (x,y),b in zip(base,bits):
        Z=third(x[1],y[1]); tab[(x,y)]=(b,Z); tab[(y,x)]=(-b,Z)
    tables+=1
    ok=True
    for x in els:
        for y in els:
            if x[1]==y[1]: continue
            left=tab[(tab[(x,y)],x)]; right=tab[(x,tab[(y,x)])]
            if left!=right: ok=False; break
        if not ok: break
    good+=ok
print("tables satisfying the order condition:",tables,"| satisfying every repeated-outer-letter check (xy)x = x(yx):",good,"(source: 4,096 and 8)")
