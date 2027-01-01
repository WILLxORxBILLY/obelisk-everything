"""Matched k-color bound. Work directly with columns in a basis of the output."""
def coloring(C,R,Span,pack):
    groups=sorted(([i for i,u in enumerate(C) if u==v]for v in dict.fromkeys(C)),
                  key=len,reverse=True)
    r=len(R);k=len(groups[0])
    heavy=[g for g in groups if len(g)>=3];g=len(heavy)-1
    if r<3 or g<1 or len(heavy[1])!=3:return
    def image(i):return pack(row>>i&1 for row in R)
    T=Span(image(a[0])for a in heavy)
    special=len(T)==3 and len(T)<len(heavy)
    if not special and (len(T)!=len(heavy) or g>=k):return
    for a in groups:T.add(image(a[0]))
    assert len(T)==r
    if special:return six(groups,T,image,k)
    # Rows of P. The last color is the center of the small classes' star.
    rows=[(1<<(k-1))-1]+[(1<<i)|(1<<(k-1))for i in range(g)]
    if g<k-1:x=(1<<g)|(1<<(k-1))
    elif k%2==0:x=(1<<(k-1))-1
    else:x=1<<(k-1)
    rows+=[x&-x]*(r-len(heavy))
    def odd(u):return u.bit_count()&1
    def positions(u):return [i for i in range(u.bit_length())if u>>i&1]
    def P(a):return pack(odd(row&a)for row in rows)
    slots=[[] for _ in range(r+k)]
    for j,a in enumerate(groups):
        h=T.get(image(a[0]))
        if j<len(heavy):
            assert h==1<<j
            parts=[h]+[h^P(1<<t)^(1<<(r+t))for t in positions(rows[j])]
        else:
            parts=[h]
            if len(a)==2:
                # First attempt a direct and a shifted recovery.
                # In the odd saturated case use center and one leaf.
                u=x
                if h&~P(u):
                    skip=next((i for i in range(g)if not h>>(i+1)&1),None)
                    if skip is None:
                        assert k%2 and g==k-1 and (h&((1<<k)-1))==(1<<k)-1
                        # All heavy rows are requested. One center and
                        # one leaf cover them. Unused rows see only the center.
                        parts=[h^P(w)^(w<<r)for w in (1,1<<(k-1))]
                    else:u^=1<<skip
                if len(parts)==1:
                    assert not h&~P(u)
                    parts.append(h^P(u)^(u<<r))
        used=0
        for i,t in zip(a,parts,strict=True):
            assert t and not used&t
            used|=t
            for p in positions(t):slots[p].append(i)
    labels=T.cols[:]
    for j in range(k):
        u=0
        for i in positions(P(1<<j)):u^=T.cols[i]
        labels.append(u)
    assert all(slots) and all(labels)
    return list(zip(slots,labels))

def six(groups,T,image,k):
    """The heavy span has dimension three. Six of the seven nonzero vectors."""
    from functools import reduce
    from operator import xor
    small=[1,2,4,3,5,6]
    triple=[None,(1,10,20),(2,9,36),(3,8,48),(4,17,34),(5,16,40),(6,24,32),(12,18,33)]
    pair=[(11,0),(10,1),(9,2),(8,3),(26,4),(14,16),(13,32),(12,18)]
    def add(a,w):return reduce(xor,(v for j,v in enumerate(a)if w>>j&1),0)
    for h in range(8):
        for masks in [pair[h]]+([triple[h]] if h else []):
            used=0
            for z in masks:
                assert not z&used and add(small,z)==h
                used|=z
        assert (pair[h][0]|pair[h][1])&8
    extra=((1<<len(T))-1)^7
    labels=small.copy();labels[3]^=extra
    labels+=[1<<i for i in range(3,len(T))]
    labels+=[1]*(k-3)
    slots=[[]for _ in labels]
    for a in groups:
        h=T.get(image(a[0]))
        parts=triple[h&7] if len(a)>=3 else pair[h&7][:len(a)]
        for i,z in zip(a[:3],parts,strict=True):
            tail=(h&~7)^(extra if z&8 else 0)
            mask=z^(tail<<3)
            assert add(labels,mask)==h
            for j in range(len(labels)):
                if mask>>j&1:slots[j].append(i)
        for j,i in enumerate(a[3:]):slots[len(T)+3+j].append(i)
    assert all(slots)
    return [(s,add(T.cols,v))for s,v in zip(slots,labels)]
