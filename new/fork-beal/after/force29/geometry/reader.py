"""A receiver with no state list, panel optimizer, paths or answers as inputs.
sign bits 0,+ and 1,- in the nonzero dict. Drop flagged erasures beforehand.
All signs refer to the original frame, after the declared path corrections.
"""
def read(panel, nz, errors, r, pairing, phase, trace=False):
    # Test only the actually nonzero grades for membership.
    cnt={x:sum(pairing(x,y)for y in nz) for x in nz}
    good=[x for x in sorted(nz) if cnt[x]<=errors]
    # At most r augmented row operations per grade. Save original pivots.
    rows={};basis=[]
    for x in good:
        v=x
        for k,w in rows.items():
            if v>>k&1:v^=w
        if v:
            rows[v.bit_length()-1]=v
            basis.append(x)
            if len(basis)>r:return None
    if len(basis)!=r:return None
    # Enumerate support elements in basis coordinates. Offset is the
    # accumulated sign for all generators positive under ordered multiplication.
    L=[0];offset=[0]
    for b in basis:
        if phase(b,b) or any(pairing(x,b)for x in L):return None
        offset+=[h^phase(x,b) for h,x in zip(offset,L)]
        L+=[x^b for x in L]
    occ=set(good)
    a=[(-1 if nz[x]^h else 1) if x in occ else 0 for x,h in zip(L,offset)]
    for i in range(r):
        m=1<<i
        for j in range(len(a)):
            if not j&m:a[j],a[j+m]=a[j]+a[j+m],a[j]-a[j+m]
    peak=max(a)
    if a.count(peak)!=1:return None
    winner=a.index(peak)
    out={x:h^((winner&j).bit_count()%2)for j,(x,h)in enumerate(zip(L,offset))}
    if sum(out.get(x)!=nz.get(x)for x in panel)>errors:return None
    if trace:return dict(counts=cnt,good=good,basis=basis,grades=L,offset=offset,scores=a,
                         winner=winner,out=out)
    return out
