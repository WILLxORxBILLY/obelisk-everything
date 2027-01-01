"""Cut-constrained context existence and counts via an actor ordering.
The fragment is the single F token. E is a separate marker unless inside F.
Keys have no full histograms, histories or full linear-extension sets.
"""

from itertools import combinations_with_replacement,product

from twins import weak
F=-2;E=-1

def ordering(G):
    n=len(G);N=[{j for j,k in enumerate(row) if k} for row in G]
    if max(map(len,N),default=0)>2:raise ValueError('Supply a sweep order for higher degree')
    unseen=set(range(n));v=[]
    for u in sorted(unseen,key=lambda i:(len(N[i]),i)):
        while u in unseen:
            unseen.remove(u);v.append(u)
            u=min(N[u]&unseen,default=-1)
    return v

def sweep(model,word=(),counts=True,order=None):
    """Counts both terminal orientations at a distinguished placement.
    For the empty block, pin the gap at the root to count each entire word once.
    When counts=False returns two support bits, with no gap counts retained.
    """
    P,Q,G=model.P,model.Q,model.G
    cut=model.cut;mask=model.mask
    z=model.summary(word)
    stats=dict(frontier=0,peak=0,transitions=0,integerBits=0)
    if z is None:return (0,0),stats
    n=len(Q);order=ordering(G) if order is None else list(order)
    assert sorted(order)==list(range(n))
    f=z.f;K=sum(f)
    at=F if z.marks else E
    seqs=[(F,)] if at==F or cut is None else ([(F,E)] if not word else [(E,F),(F,E)])
    D={}
    for seq in seqs:
        if z.marks:
            _,clock,h=z.marks[0];guard=int(not h)
        elif cut is not None and seq[0]==F:
            clock=K;guard=int(not model.stationary(f))
        else:clock=0;guard=model.m0
        D[tuple((a,0) for a in seq),(),(0,)*(len(seq)+1),clock,guard]=(1-z.sign,z.sign)
    for k,i in enumerate(order):
        r=Q[i]-f[i]
        keep={j for j in order[:k+1] if any(G[j][x] for x in order[k+1:])}
        stats['frontier']=max(stats['frontier'],len(keep))
        lower=sum(f[j]*G[i][j] for j in range(i))&1
        upper=sum(f[j]*G[i][j] for j in range(i+1,n))&1
        nxt={}
        for (seq,v,gaps,t,g),ways in D.items():
            # Insert the ordered outside copies of i in the retained order.
            for slots in combinations_with_replacement(range(0 if word else 1,len(seq)+1),r):
                stats['transitions']+=1
                m=[0]*(len(seq)+1)
                for j in slots:m[j]+=1
                a=[]
                for j,h in enumerate(m):
                    a.extend([(i,P[i])]*h)
                    if j<len(seq):a.append(seq[j])
                b=[x for x,s in a];h=b.index(F)
                rho=t;u=g
                if cut is not None:
                    add=b[:b.index(at)].count(i)
                    rho+=add;u^=add*mask[i]&1
                    if rho>cut:continue
                entry=dict(v);entry[i]=P[i]
                for j in entry:
                    if j!=i:
                        entry[i]^=G[i][j]*b[:h].count(j)&1
                        entry[j]^=G[i][j]*b[:h].count(i)&1
                if any(not z.w[j][v] for j,v in entry.items() if j not in keep):continue
                ret=tuple(sorted((j,v) for j,v in entry.items() if j in keep))
                sign=0;survive=[];bad=False
                for j,(x,s) in enumerate(a):
                    if x==i:
                        s^=sum(G[i][y] for y in b[:j] if y>=0)&1
                        if j>h:s^=lower^upper
                        sign^=lower if j<h else upper
                        sign^=sum(G[i][y] for l,y in enumerate(b) if y>=0 and
                                  ((l<j and y>i) or (l>j and y<i)))&1
                    elif x>=0:s^=G[x][i]*b[:j].count(i)&1
                    if x<0 or x in keep:survive.append((x,s))
                    elif s!=1:bad=True;break
                if bad:continue
                out=tuple(survive)
                # Split old gaps by insertions. Every choice is one extension of
                # every hidden order counted at that key. Forget only completed actors.
                options=product(*(weak(p,q+1) for p,q in zip(gaps,m))) if counts else [()]
                for spl in options:
                    if counts:
                        tmp=[t for layer in spl for t in layer]
                        outg=[tmp[0]]
                        for j,x in enumerate(b):
                            if x<0 or x in keep:outg.append(tmp[j+1])
                            else:outg[-1]+=1+tmp[j+1]
                    else:outg=[0]*(len(out)+1)
                    key=out,ret,tuple(outg),rho,u
                    old=nxt.get(key,(0,0))
                    val=old[0]+ways[sign],old[1]+ways[sign^1]
                    if not counts:val=tuple(map(lambda v:int(bool(v)),val))
                    nxt[key]=val
                    stats['integerBits']=max(stats['integerBits'],*map(int.bit_length,val))
        D=nxt
        stats['peak']=max(stats['peak'],len(D))
    ans=[0,0]
    for (_,_,_,t,g),v in D.items():
        if cut is None or (cut==t and g==0):
            for i in (0,1):ans[i]+=v[i]
    return tuple(ans if counts else [int(bool(x)) for x in ans]),stats

