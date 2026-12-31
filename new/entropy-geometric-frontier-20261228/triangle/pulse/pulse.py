"""Exact certificates for the family of 64-pulse assignments. Python standard library."""
import os, json, sys, runpy
from pathlib import Path
from math import factorial as fac
from collections import Counter
if not __debug__: raise RuntimeError('enable assertions')
base=Path(__file__).resolve().parent
helpers=runpy.run_path(str(base/'../../prepare/install.py'))
globals().update({k:v for k,v in helpers.items() if not k.startswith('_')})
check_packet(win)
os.chdir(base)
prev=json.loads(Path('../../prepare/design.json').read_text())
bits=list(map(int,trace))
orders=[x for x in range(1,512,2) if not x&18]
def digit(x,j):return x>>j&1
def build3():
    Q=[]
    for i,b0 in enumerate(bits):
        a,t=digit(i,1),digit(i,3)
        if t:e=b0^digit(i,4);u=i>>5&7
        else:
            e=i>>8
            u=sum(bits[j]==b0 for j in range(i%16,i%256,16))
        row=[b0,a,e,(u&1)^a*e,t,(i&1)^a*t,digit(i,2),digit(u,1),digit(u,2)]
        Q.append(sum(z<<j for j,z in enumerate(row)))
    return Q
def family():
    D={}
    first=prev['phase']
    swap=first[:];swap[7],swap[263]=swap[263],swap[7]
    for label,Q in [('old',first),('near',swap),('three',build3())]:
        assert sorted(Q)==list(range(512)) and [q&1 for q in Q]==bits
        inv=[Q.index(q) for q in range(512)]
        delta=[q^Q[inv[q]^256] for q in range(512)]
        if label=='three':assert delta==[4^(digit(q,1)<<3)^digit(q,4) for q in range(512)]
        else:assert delta==[2^digit(q,4) for q in range(512)]
        assert all((inv[q]&1)==(digit(q,5)^digit(q,1)*digit(q,4)^((q&1) if label!='three' else 0)) for q in range(512))
        def compatible(P):
            if any(P[i^256]!=(P[i]^256) for i in range(256)):return False
            if any((i^P[i]^P[0])&1 for i in range(512)):return False
            return all((P[i]^P[i%8])&7==0 and (P[i]^i)&8==0 for i in range(512))
        def u(P):
            return [p for p in (1,2,4,8,16,32,64,128,256,512)
                    if all((x^P[i%p])%p==0 for i,x in enumerate(P))]
        masks=[];res=[]
        for v in range(1,512,2):
            P=[inv[q^v] for q in Q]
            if compatible(P):
                masks.append(v);res.append(u(P))
        assert masks==orders
        step=[Q[(inv[q]+1)%512] for q in range(512)]
        weights=[bits[(inv[q]+1)%512] for q in range(512)]
        spectrum=[sum((-1)**(b^bit(q&z)) for q,b in enumerate(weights)) for z in range(512)]
        matches=[(q^step[q]) if (q^step[q]) in masks else 0 for q in Q]
        assert sum(map(bool,matches))==dict(old=224,near=222,three=128)[label]
        print(label,'successors reachable by one supported pulse',sum(map(bool,matches)))
        D[label]=dict(matches=matches,phase=Q,span=rank(delta),masks=masks,residues=res,step=step,next=weights,walsh=spectrum)
        print(label,'opposite rank',rank(delta),'masks',len(masks),'moduli',dict(Counter(tuple(r) for r in res)),
              'Walsh peak',max(map(abs,spectrum)),'fourth sum',sum(x**4 for x in spectrum))
    return D
def implementation(Q,name):
    # Report 24 data, with fresh linear wiring of the advance.
    raw=[ALL]+trans(Q,9)
    C=raw[:];G=[];depth=[0]*10
    def gate(l,rhs):
        value=linear(C,l)&linear(C,rhs)
        dep=1+max(depth[i] for i in selected(l|rhs))
        G.append([hex(l),hex(rhs),dep]);depth.append(dep);C.append(value)
        return 1<<(len(C)-1)
    if name!='three':
        for left,right,_,k in prev['gates']:
            gate(int(left,16),int(right,16))
            assert depth[-1]==k
    else:
        # Eight invariant bits in four disjoint pairs. Bits named as in Pulse.md.
        b0,a,e,y,t,x,z,r1,r2=unit(10)[1:]
        h=b0^gate(e,t);k=y^gate(e,a)
        groups=[[1,h,t,gate(b0^e,t)],[1,k,a,gate(y^e,a)],
                [1,x,z,gate(x,z)],[1,r1,r2,gate(r1,r2)]]
        def join(L,R):
            return [l if j==0 else p if i==0 else gate(l,p)
                    for j,p in enumerate(R) for i,l in enumerate(L)]
        pol=join(join(*groups[:2]),join(*groups[2:]))
        pa=pol[16]^pol[2|8]
        az=pol[8|32]
        for f in [pa,z,pol[8|16]^pol[2|8],pol[16|32]^pol[2|8|32],az,
                  pol[8|16|32]^pol[2|8|32]]:
            gate(e,f)
    assert len(G)==255 and max(depth)==3 and rank(C+jets)==rank(C)==265
    g=jets[0]^jets[263]
    correction=express(basis(C),g)
    omit=next(j for j in selected(correction) if j>=10)
    rows=C[:omit]+C[omit+1:]+[g]
    assert rank(rows)==265
    V=trans(rows[10:],512)
    via_raw=[V[Q.index(q)]for q in range(512)]
    if name!='three':
        old_raw=[int(prev['private'][prev['phase'].index(q)],16)for q in range(512)]
        assert via_raw==old_raw
    # Evaluate the binary circuit independently at each input.
    for q,v in enumerate(via_raw):
        w=(q<<1)|1
        for i,(l,rhs,_) in enumerate(G):
            w|=(bit(w&int(l,16))&bit(w&int(rhs,16)))<<(i+10)
        assert ((w&((1<<omit)-1))>>10 | ((w>>(omit+1))<<(omit-10)) |
                (bit(w&correction)<<254))==v
    # Compile Report 24's 527 actors by changing from jet to display basis.
    F=basis(jets)
    names=[express(F,v)for v in rows]
    maps=trans(names,265)
    def state(l):
        return (hub|T if l&1 else 0)^public(l>>1&511,0)^lift(l>>10)
    E=list(map(state,maps));A=[]
    assert rank(E)==265
    R=basis(names)
    tests=[b]+[probe(1<<j)for j in range(9)]+[1<<(d+12+j)for j in range(254)]+[T]
    for j in range(263):
        z=linear(tests,express(R,1<<(j+1)))
        assert not bit(form(z)&E[j])
        A.extend([z,z^E[j]])
    A.append(E[263])
    if name=='old':assert list(map(hex,A))==prev['actors']
    orbit(Q,V,A)
    print(name,'products',len(G),'depth',max(depth),'control span',rank(rows))
    return dict(advance=list(map(hex,A)),gates=G,omit=omit,g=hex(correction),payload=list(map(hex,via_raw)))
# Independent implementation of the fixed-word extension in Report 25, section E.5.
def compile_pulses(payload):
    states=[pose(q,0,int(x,16)) for q,x in enumerate(payload)]
    offsets=[public(0,a) for a in range(8)]
    rad=hub^(PUBLIC<<d)
    assert form(rad)==0
    def red(v):return v^rad if v&hub else v
    def add(B0,x,y):
        while x:
            j=x.bit_length()
            if j not in B0:B0[j]=x,y;return True
            u0,v0=B0[j];x^=u0;y^=v0
        assert not y
        return False
    def solve(B0):
        y=0
        for _,(u0,v0) in sorted(B0.items()):
            if bit(u0&y)^v0:y|=1<<(u0.bit_length()-1)
        return red(y)
    def compile_one(v):
        B0={};src=states+offsets;dst=[states[i^v] for i in range(512)]+offsets
        pivots=[j for j,(x,y) in enumerate(zip(src,dst))if add(B0,red(x),red(y))]
        assert len(pivots)==268
        W={};A=[]
        for j in pivots:
            x,y=red(go(src[j],A)),red(dst[j])
            if x!=y:
                if bit(form(x)&y):actors=[x^y]
                else:
                    rows=W.copy();add(rows,form(x),1);add(rows,form(y),1)
                    z=solve(rows)
                    actors=[z,z^x^y]
                A+=ops(actors)
            assert add(W,form(y),0)
        assert all(go(x,A)==y and go(y,reversed(A))==x for x,y in zip(src,dst))
        assert go(0,A)==0
        return [hex(x)for x,y in A]
    gen=[1]+[1^j for j in unit(9) if j>2 and j!=16]
    assert rank(gen)==7
    assert {linear(gen,i)for i in range(128)if bit(i)}==set(orders)
    out={str(v):compile_one(v) for v in gen}
    print('generator lengths',list(map(len,out.values())))
    return out
def extension():
    # Comparison chart with one extra silent coordinate and listener.
    Q=[]
    for i,b0 in enumerate(bits):
        t=digit(i,3)
        if t:a=b0^digit(i,4);r0=i>>5&7
        else:
            a=i>>8
            r0=sum(bits[j]==b0 for j in range(i%16,i%256,16))
        Q.append(b0|(a<<1)|((i&14)<<1)|((i&1)<<5)|(r0<<6))
    assert sorted(Q)==list(range(512))
    assert rank(jets+trans(Q,9))==265
    I=[Q.index(q)for q in range(512)]
    assert all(Q[i^256]==q^2^digit(q,4) for i,q in enumerate(Q))
    lifted=[]
    for v in range(1,512,2):
        P=[I[q^v] for q in Q]
        if all(P[j^256]==P[j]^256 and (P[j]^P[0]^j)&15==0 for j in range(512)):
            lifted.append(v)
    assert lifted==[j for j in range(1,512,2)if not j&16]
    print('extra silent row | affine parity | masks',len(lifted))
    return dict(phase=Q,masks=lifted)
def symmetries(D):
    # Exact subgroup orders. Rank test counts the 2x2 and 3x3 invertible matrices.
    from itertools import product
    def gl(n):return sum(rank(A)==n for A in product(range(1<<n),repeat=n))
    tot=fac(8)**16*fac(16)**8*2**128*2*fac(4)**2
    normal=gl(2)*gl(3)*2**(2+1+2+2+6+3+3+6)
    assert normal==1008<<25
    assert tot%normal==0
    print('exact |G| =',tot)
    print('normalizer intersection',normal,'affine part',normal//32)
    for d0 in (1,16,8,2048,normal//32,normal):
        print('divisor',d0,'ceil log2',((tot//d0)-1).bit_length())
    O=D['old'];P=D['near']
    assert [q for q in range(512)if O['next'][q]!=P['next'][q]]==[13,15]
    assert sum(x!=y for x,y in zip(O['phase'],P['phase']))==2
    # Test all 2048 named centralizer elements and stabilizer sizes on every raw code.
    def move(q,f):
        t=digit(q,4)
        return q^(digit(f,t)<<1)^((digit(f,t)*t^digit(f,2))<<5)^((f>>3&3)<<2)^((f>>(5+t*3)&7)<<6)
    Q=O['phase'];I=[Q.index(q) for q in range(512)]
    counts=Counter()
    for f in range(2048):
        perm=[move(q,f) for q in Q]
        counts.update(q for q,r0 in zip(Q,perm) if q==r0)
        assert len(set(perm))==512 and all((r0^q)&1==0 for q,r0 in zip(Q,perm))
        idx=[I[x] for x in perm]
        assert all((idx[i]^i^idx[0])&7==0 and (idx[i]^i)&8==0 and idx[i^256]==idx[i]^256
                   for i in range(512))
    assert len(counts)==512 and set(counts.values())=={16}
    print('stabilizer 16 at each of 512 codes')
if __name__=='__main__':
    charts=family()
    package('family',charts)
    symmetries(charts)
    out={k:implementation(v['phase'],k) for k,v in charts.items()}
    for k in ['old','three']:out[k]['pulses']=compile_pulses(out[k]['payload'])
    out['near']['pulses']='old'
    out['extension']=extension()
    package('wires',out)
    print('PASS')
