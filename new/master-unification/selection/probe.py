"""Produce the joint directions from one installed flag coupling.
Verify signed controlled gates on all grade lines and both flags."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
sys.argv[1]=str(dst)
from pair import B,C,J,K,I,gate
eq=np.array_equal
F=np.eye(32,dtype=np.int64);Z=np.diag([1,-1])
schedules={}
for k,f,j in zip('EU',(B,C),(J,K)):
    src=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    S=json.loads((dst/('stock'+k+'.json')).read_text())['charged']
    def axis(g):return ('p' if g.bit_count()==1 else 'h')+str(g)
    roots={1:'p1'}
    depth=[]
    while True:
        depth.append(len(roots));add={}
        for g,u in sorted(roots.items()):
            for b in S:
                if f[b,g] and g^b not in roots and g^b not in add:
                    n=f'new{g^b}'
                    src+=f'{n} = turn({axis(b)},{u})\n'
                    add[g^b]=n
        if not add:break
        roots.update(add)
    assert set(roots)==set(S)
    for g in S:
        src+=f'read seen{g} = compare({roots[g]},bank)\nread want{g} = compare(p{g},bank)\nprove covers(seen{g},want{g})\n'
    ans=test('Flag'+k,src)
    assert all(ans['seen'+str(g)]==list(f[g]) for g in S)
    menu=[]
    for a in range(1,256):
        if a in S:acts=[a]
        else:
            c=next(x for x in S if not f[x,a])
            assert c^a in S
            acts=[c,c^a]
        A=F
        for x in acts:
            for U in (np.eye(2,dtype=np.int64),Z):
                A=(F+np.kron(U,j[x]))@A
        assert not np.any(A%(1<<len(acts)))
        A=A//(1<<len(acts))
        phase=1 if eq(A[:16,:16],j[a]) else -1
        assert eq(A,np.block([[phase*j[a],0*I],[0*I,I]]))
        # On every Bell address the two foreground actions multiply
        # to the checked eigenvalue, even when the single line is skew.
        assert eq((phase*j[a])@j@(phase*j[a]).T,(1-2*f[a])[:,None,None]*j)
        menu.append([acts,phase])
    print(k,'joint stock reach',depth,'pulses',dict(Counter(2*len(g) for g,_ in menu)),
          'Bell eigenvalue checks',len(menu)*256)
    schedules[k]=menu
# The optimized adaptive tree uses only the two singular panels. All
# allowed branches return the correct quadratic sign without any reference copies.
for m in [1,2,3,4,5,6,7,8]:
    d=2**m
    counts=Counter()
    for u,v in product(range(d),repeat=2):
        # Read u first. The last comparison with selected address u is needed iff u != 0.
        q=(u&v).bit_count()%2
        counts[m+int(bool(u)),q]+=1
    assert sum(w*n for (w,x),n in counts.items())==d*d*(m+1)-d
    assert sum(n for (w,x),n in counts.items() if not x)==d*(d+1)//2
print('adaptive sign tree m=1..8, mean 79/16 at four PASS')
save('flag',schedules)
save('flag-receipts',receipts)
# The weighted acquisition problem. Attempt a suffix only when forced to.
table={}
for k,f in zip('EU',(B,C)):
    S=json.loads((dst/('stock'+k+'.json')).read_text())['charged']
    roots=[1,7,8,97]
    assert all(not f[x,y] for x in roots for y in roots)
    cells=[sum(int(f[g,x])<<i for i,g in enumerate(roots)) for x in range(256)]
    assert all(cells.count(r)==16 for r in range(16))
    src=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    src+='read charge = '+line(int(x in S) for x in range(256))+'\nread cell = '+line(cells)+'\n'
    for r in range(16):src+=f'prove force(cell,{r},charge,"free")\n'
    w,t=panel('Trigger'+k,src)
    assert [r for r,x in enumerate(t) if not x['satisfied']]==[15]
    src=(dst/('Trigger'+k+'.obl')).read_text()
    rows=[]; cost=0
    for r in range(16):
        X=[x for x,c in enumerate(cells) if c==r]
        if not t[r]['satisfied']:
            rows.append([0,0]);cost+=4
            assert all(x not in S for x in X)
            continue
        z=next(z for z in sorted(range(1,256),key=lambda h:(h not in S,h))
               if len({int(x in S)^int(f[z,x]) for x in X})==1)
        bit=int(X[0] in S)^int(f[z,X[0]])
        assert (z in S)==bool(r)
        rows.append([z,bit]);cost+=5+int(r==0)
    assert cost==80
    src+='read reply = '+line(int(f[rows[r][0],x]) for x,r in enumerate(cells))+'\n'
    src+='read offset = '+line(rows[r][1] for r in cells)+'\nread prediction = other(reply,offset)\n'
    src+='prove covers([cell,reply],charge)\nprove covers(prediction,charge)\n'
    v=test('Predict'+k,src)
    assert v['prediction']==v['charge']
    print(k,'cost units 6,5,4 with frequencies 1,14,1',rows)
    table[k]=rows
save('trigger',table)
save('flag-receipts',receipts)
