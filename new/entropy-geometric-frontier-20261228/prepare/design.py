"""Attain the product lower bound when phase assignment is part of the design."""
from pathlib import Path
import runpy,os,json
os.chdir(Path(__file__).resolve().parent)
globals().update({k:v for k,v in runpy.run_path("install.py").items() if not k.startswith('_')})

def design(k,text):
    m=1<<(k-1);n=2*m
    s=int(text[::-1],2)
    delta=[int(text[i])^int(text[i+m]) for i in range(m)]
    zeros=[i for i in range(m) if not delta[i] and text[i]=='0']
    ones=[i for i in range(m) if not delta[i] and text[i]=='1']
    split=[i for i in range(m) if delta[i]]
    assert zeros and len(zeros)==len(ones) and split and not len(split)%2
    groups=list(zip(zeros,ones))+list(zip(split[::2],split[1::2]))
    if not any((u^v)&1 for u,v in groups):
        e=next((i for i,x in enumerate(zeros) if x%2==0),None)
        o=next((i for i,x in enumerate(zeros) if x%2==1),None)
        if None not in (e,o):
            a,b=groups[e];c,l=groups[o];groups[e],groups[o]=(a,l),(c,b)
        else:
            h=len(zeros)
            e=next(i+h for i,(u,v) in enumerate(groups[h:]) if u%2==0)
            o=next(i+h for i,(u,v) in enumerate(groups[h:]) if u%2==1)
            a,b=groups[e];c,l=groups[o];groups[e],groups[o]=(a,l),(c,b)
    assert any((u^v)&1 for u,v in groups)
    if k==9:
        # z0,z1,z2 encode u1,u2,u3. u0 is label XOR z3.
        groups=[]
        for z in range(128):
            u=2*(z&7)
            cell=[]
            for label in range(2):
                j=u+(label^(z>>3&1))
                choices=[i for i in range(j,m,16) if delta[i] or int(text[i])==label]
                cell.append(choices[z>>(3 if delta[j] else 4)])
            groups.append(tuple(cell))
        assert sorted(x for pair in groups for x in pair)==list(range(m))
    Q=[0]*n
    for z,(u,v) in enumerate(groups):
        for label,r0 in enumerate((u,v)):
            for i in (r0,r0+m):
                b=int(text[i])
                a=(label^b) if delta[r0] else int(i>=m)
                Q[i]=b+2*a+4*z
    assert sorted(Q)==list(range(n))
    C=[(1<<n)-1]+trans(Q,k)
    gates=[];depth=[0]*len(C)
    def gate(left,right,kind):
        value=linear(C,left)&linear(C,right)
        gate_depth=1+max(depth[i] for i in selected(left|right))
        gates.append([hex(left),hex(right),kind,gate_depth])
        depth.append(gate_depth);C.append(value)
        return 1<<(len(C)-1)
    def monomials(v):
        a=[1]
        for mask in range(1,1<<len(v)):
            if mask.bit_count()==1:
                a.append(v[mask.bit_length()-1])
            else:
                b=sum(1<<j for j in list(selected(mask))[:mask.bit_count()//2])
                a.append(gate(a[b],a[b^mask],'z'))
        return a
    zpolys=monomials([1<<(3+i) for i in range(k-2)])
    def interp(rows,truth):return linear(rows,sum(v<<j for j,v in enumerate(mobius(truth))))
    dZ=interp(zpolys,[delta[u] for u,v in groups])
    head=2^gate(4,dZ,'split')
    table=[1,head]
    for j,v in enumerate(zpolys[1:],1):
        if k!=9:
            value=gate(head,v,'invariant')
        else:
            # If the split variable is a factor, substitute b+a for head.
            # Otherwise head itself costs a product. Keep each side at depth <=2.
            left=j
            if j.bit_count()>4:
                indices=list(selected(j))
                if j&4:indices.remove(2);indices.insert(0,2)
                left=sum(1<<i for i in indices[:j.bit_count()-4])
            if j.bit_count()==3 and j&4:left=4
            if left==j:
                value=gate(2^4 if j&4 else head,v,'invariant')
            else:
                value=gate(table[2*left+1],zpolys[j^left],'invariant')
        table.extend([v,value])
    perm=[x for g in groups for x in g]
    assert all(linear(C,f)==sum(((j&i)==i)*((1<<u)|(1<<(m+u))) for j,u in enumerate(perm)) for i,f in enumerate(table))
    dirs=[(1<<m)-1,sum(x<<i for i,x in enumerate(delta))]
    for j in range(k):
        y=[int((i&j)==j) for i in range(m)]
        row=sum(b<<i for i,b in enumerate(y))
        if rank(dirs+[row])>len(dirs):
            dirs.append(row)
            gate(4,interp(table,[y[i] for i in perm]),'orientation')
    assert len(dirs)==k and len(gates)==m-1
    assert rank(C)==m+k
    if k==9:assert max(depth)==3
    g=s^sum((i%2)<<i for i in range(n))
    assert rank(C[:k+1]+[g])==k+2
    shiftrows=[];x=s
    while x:
        shiftrows.append(x);x^=(x>>1)|((x&1)<<(n-1))
    assert len(shiftrows)==m+k and rank(C+shiftrows)==len(C)
    print('Order',k,'shared products',len(gates),'rank',len(C),'network depth',max(depth))
    return Q,C,gates,groups

def compile_word(Q,C,gates,groups):
    g=jets[0]^jets[263]
    coeff=express(basis(C),g)
    omit=next(i for i in selected(coeff) if i>=10)
    rows=C[:omit]+C[omit+1:]+[g]
    assert rank(rows)==265
    V=trans(rows[10:],512)
    jetbasis=basis(jets)
    images=trans([express(jetbasis,row) for row in rows],265)
    # Convert canonical differences to public chart, stored rows and the pair.
    def encode(x):
        return (hub|T if x&1 else 0) ^ public((x>>1)&511,0) ^ lift(x>>10)
    # The c row is constant, so only the final vector has a hub or private t.
    E=list(map(encode,images))
    assert rank(E)==265 and all(encode(linear(images,v))==pose(Q[i],0,V[i]) for i,v in enumerate(jetsT))
    probes=[b]+[probe(1<<j) for j in range(9)]+[1<<(d+12+j) for j in range(254)]+[T]
    rowbasis=basis([express(jetbasis,row) for row in rows])
    actors=[]
    for j in range(263):
        target=E[j]
        src=linear(probes,express(rowbasis,1<<(j+1)))
        assert not bit(form(src)&target)
        actors.extend([src,src^target])
    actors.append(E[263])
    W=ops(actors)
    for j,x in enumerate(E):
        assert go(x,W)==(x^(E[j-1] if j else 0))
    data=orbit(Q,V,actors)
    assert len(gates)==255
    # Verify the packed AND network and its use as exact slot enables.
    for i,q in enumerate(Q):
        regs=(q<<1)|1
        for j,(a0,b0,_,_) in enumerate(gates):
            regs|=(bit(regs&int(a0,16))&bit(regs&int(b0,16)))<<(10+j)
        private=((regs&((1<<omit)-1))>>10)|((regs>>(omit+1))<<(omit-10))|(bit(regs&coeff)<<254)
        assert private==V[i]
    print('Different raw assignments',sum(x!=y for x,y in zip(win,Q)),'of 512 per address')
    data.update(actors=list(map(hex,actors)),groups=groups,gates=gates,omit=omit,g=hex(coeff))
    package('design',data)

if __name__=='__main__':
    for item in json.load(open('../cycle/cycles.json'))[2:11]:
        answer=design(item['k'],item['bits'])
        if item['k']==9:compile_word(*answer)
    print('PASS')
