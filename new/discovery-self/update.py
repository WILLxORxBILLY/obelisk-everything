"""Exact online price of a transported orientation bit under two explicit interfaces."""
from reuse import *
from discover import pack,column
from returns import domain,B
from transport import swap
def span(V):
    L=[0]
    for v in V:L.extend([x^v for x in L])
    return L
def setup(mark):
    D=domain(4);L=[]
    for x in D:
        p=tuple(sorted([i for i in range(4) if x>>i&1]+([-1] if x.bit_count()==1 else [])))
        for i in range(4+mark):
            if i<4 and not B(x,1<<i) or i==4 and B(x,15):continue
            u,v=swap(i,-1,p) if i<4 else p
            y=(x^1<<i) if i<4 else x
            assert y==sum(1<<j for j in [u,v] if j>=0)
            L.append([x,i,y,int(u>v)])
    V=[pack(x>>j&1 for x,i,y,f in L) for j in range(4)]+[pack(i==j for x,i,y,f in L) for j in range(4)]
    G=[pack((x==q)^(y==q) for x,i,y,f in L) for q in D[1:]]
    return L,V,span(G),pack(f for x,i,y,f in L)
def main(mark):
    L,V,G,t=setup(mark);unit=(1<<len(L))-1
    W=span(V);A=span(V+[unit])
    # Canonical quotient by every affine mask. No preferred linear basis.
    def reduce(z):
        for v in basis:
            z=min(z,z^v)
        return z
    basis=[]
    for v in V+[unit]:
        z=reduce(v)
        if z:basis.append(z);basis.sort(reverse=True)
    assert all(reduce(x)==0 for x in A)
    have={0:[]}
    for i in range(256):
        for j in range(i):
            have.setdefault(reduce(W[i]&W[j]),[[i,j]])
    # A second, independent test: group all desired columns by the entire
    # affine coset and stream all factor pairs, without elimination.
    ids={};targets={}
    for j,g in enumerate(G):
        if t^g not in ids:
            for v in A:ids[t^g^v]=j
        targets[j]=ids[t^g]
    found={ids[0]} if 0 in ids else set()
    for x in W:
        for y in W:
            if x&y in ids:found.add(ids[x&y])
    light=[j for j,g in enumerate(G) if reduce(t^g) in have]
    assert light==[j for j in range(len(G)) if targets[j] in found]
    assert not any(reduce(t^g)==0 for g in G)
    assert len(light)==(0 if mark else 192)
    # A term pair computing the baseline ordered flip (no local changes).
    double=next(have[z]+have[z^reduce(t)] for z in have if z^reduce(t) in have)
    assert len(double)==2
    def express(j,terms):
        z=t^G[j]
        for i,k in terms:z^=W[i]&W[k]
        return dict(gauge=j,products=terms,offset=A.index(z))
    raw=express(0,double)
    opt=raw if mark else express(light[0],have[reduce(t^G[light[0]])])
    # Apply every term to both orientation values using the native engine.
    names=list('abcdefgh')+['unit']
    def lin(m):
        s='zero'
        for i,a in enumerate(names):
            if m>>i&1:s=f'other({s},{a})'
        return s
    source=H+''.join(f'read {a} = {column(z|(z<<len(L)),2*len(L))}\n' for a,z in zip(names,V+[unit]))
    source+='read zero = other(a,a)\nread prior = '+column(unit<<len(L),2*len(L))+'\n'
    for name,program in [('plain',raw),('newstate',opt)]:
        s='other(prior,'+lin(program['offset'])+')'
        for i,j in program['products']:s=f'other({s},change({lin(i)},{lin(j)}))'
        actual=t^G[program['gauge']]
        goal=column(actual|((actual^unit)<<len(L)),2*len(L))
        source+=f'read {name} = {s}\nread {name}goal = {goal}\nprove force(zero,0,other({name},{name}goal),0)\n'
    native('Pause' if mark else 'Move',source)
    # Optional post hoc comparison against every archived prefix and terminal.
    hist=json.loads((Path(sys.argv[1])/'orientation.json').read_text())
    from discover import read
    rows=json.loads(read('evidence/atlas.json'))['rows']
    def g(x):return int(bool(opt['gauge']>>(domain(4).index(x)-1)&1)) if x!=domain(4)[0] else 0
    rec=[g(5)];grade=[5];hits=0
    for j,r in enumerate(rows):
        if j:
            p=r['parent'];a=r['last'];x=grade[p]
            if a==4 and not mark:y=x;flip=0
            else:
                h=next(i for i,z in enumerate(L) if z[:2]==[x,a])
                y=L[h][2];z=A[opt['offset']]
                for b,c in opt['products']:z^=W[b]&W[c]
                flip=z>>h&1
            rec.append(rec[p]^flip);grade.append(y)
        # Earlier audit sorts the centre last. Here the centre sorts first.
        assert rec[j]^g(grade[j])^int(grade[j].bit_count()==1)==hist['orientation'][j]
        if r['p'] is not None:
            assert grade[j]==5 and rec[j]^g(5)==r['p']
            hits+=1
    o=dict(rows=L,plain=raw,selected=opt,one=light,cosets=len(have),minimum=len(opt['products']),terminals=hits)
    print(len(L),len(have),len(light),raw,opt,hits)
    dump('pause.json' if mark else 'move.json',o)
if __name__=='__main__':
    main(False);main(True)
