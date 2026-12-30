"""Exact circuit encodings and symbolic bounds for the affine syntax theorem."""
from itertools import combinations
from math import log2


def bits(n, width):
    assert 0 <= n < 1 << width
    return format(n, '0%db' % width)


def gamma(n):
    assert n > 0
    return '0' * (n.bit_length()-1) + bin(n)[2:]


def g(n):
    return 2*n.bit_length()-1


def costs(u, R, G, d):
    B = 1 << u
    a = (R+2)*B + G - 1
    b = 4
    V = a+b+4
    w = (V-2).bit_length()
    H = g(2)*2 + g(a+1) + g(b+1) + a+b + (2*a+b+2)*w
    q = (V-1).bit_length()+1
    mult = [3,2*a+2*b+2,a]
    c = sum(mult)
    L = g(V)+g(1)+g(c+1)+sum(m*(g(i+1)+i*q) for i,m in enumerate(mult,1))
    return dict(u=u,B=B,R=R,G=G,d=d,a=a,b=b,V=V,w=w,H=H,
                face=2*R*G*u,bound=2*R*G*(u-d),cnfBits=L,clauses=c)


def scales():
    for u in [512,768,1024,1536,2048,3072,4096,6144,8192]:
        k = 2*(u-1).bit_length()
        q = k+1
        short, more = divmod(u,q)
        assert short >= k
        # Pad the size of the union of holes up to the indicated bound.
        B = 1 << u
        holes = (B >> k)*q*(1+q*short+more)
        d = q*(k-1)
        assert d < u and holes < B
        c = costs(u,u,B-holes,d)
        yield dict(u=u,R=u,k=k,q=q,d=d,H=str(c['H']),face=str(c['face']),
                   bound=str(c['bound']),ratio=c['bound']/c['H'],
                   holesPPM=holes*10**6/B,logH=log2(c['H']))


def parse(s,cnf):
    i = 0
    def get(k):
        nonlocal i
        i += k
        return int(s[i-k:i],2)
    def pos():
        k = 0
        while not get(1):
            k += 1
        return 1 if not k else (1<<k)+get(k)
    if cnf:
        V = pos()
        assert pos()==1
        q = (V-1).bit_length()
        result = (V, [[(get(q),get(1)) for _ in range(pos()-1)] for _ in range(pos()-1)])
    else:
        n,a,b,k = (pos()-1 for _ in range(4))
        w = (n+1+a+b).bit_length()
        result = (n,[[get(w) for _ in range(get(1)+1)] for _ in range(a+b)],
                  [get(w) for _ in range(k+1)])
    assert i==len(s)
    return result


def data():
    u,R,B = 3,3,8
    good = [0,1,2,4]
    holes = [x for x in range(B) if x not in good]
    # An affine plane has four distinct entries with zero XOR.
    assert len(good)>=2 and all(a^b^c^d for a,b,c,d in combinations(good,4))
    cfg = costs(u,R,len(good),1)
    gates = []
    def gate(*args):
        dest = len(gates)+3
        assert all(0<=i<dest for i in args)
        gates.append(list(args))
        return dest
    for _ in range(B-3):
        gate(1,1)
    for j in range(B):
        x = 2 if j in good else 1
        dest = gate(x,x)
        assert dest==B+j
    editable = []
    for r in range(1,R+1):
        for j in range(B):
            if j in good:
                editable.extend([(len(gates),0),(len(gates),1)])
                x = r*B+j
            else:
                x = 1
            dest = gate(x,x)
            assert dest==(r+1)*B+j
    F = (R+1)*B+good[0]
    for j in good[1:]:
        F = gate(F,(R+1)*B+j)
    en = gate(gate(gate(0,gate(F))),gate(gate(F,gate(0))))
    a,b,V,w = [cfg[i] for i in ['a','b','V','w']]
    assert sum(len(g)==2 for g in gates)==a and len(gates)==a+b
    raw = ''.join(gamma(i) for i in (2,a+1,b+1,2))
    fields = []
    for i,g in enumerate(gates):
        raw += str(len(g)-1)
        for t,x in enumerate(g):
            if (i,t) in editable:
                fields.append(len(raw)+w-u)
            raw += bits(x,w)
    raw += bits(en,w)+bits(F,w)
    assert parse(raw,False)==(1,gates,[en,F])
    assert len(raw)==cfg['H'] and len(fields)*u==cfg['face']

    def variant(name,changes,expected):
        s = raw
        for idx,v in changes:
            j = fields[idx]
            s = s[:j]+bits(v,u)+s[j+u:]
        n,ops,out = parse(s,False)
        assert (n,out)==(1,[en,F])
        cs = [[(2,0)],[(3,1)],[(en+1,1)]]
        for i,op in enumerate(ops):
            x,t = op[0]+1,i+4
            assert max(op)+1<t
            if len(op)==1:
                cs.extend([[(x,0),(t,0)],[(x,1),(t,1)]])
            else:
                y = op[1]+1
                cs.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
        cs.extend([[(0,0),(F+1,1)],[(0,1),(F+1,0)]])
        q = (V-1).bit_length()
        cnf = gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(
            gamma(len(c)+1)+''.join(bits(i,q)+str(sign) for i,sign in c) for c in cs)
        assert parse(cnf,True)==(V,cs)
        assert len(cnf)==cfg['cnfBits'] and len(cs)==cfg['clauses']
        answers,models = [],[]
        for y in (0,1):
            vals = [y,0,1]
            for op in ops:
                vals.append(1-vals[op[0]] if len(op)==1 else vals[op[0]]&vals[op[1]])
            assert vals[F]==expected and vals[en]==int(y==expected)
            answers.append(vals[F] if vals[en] else None)
            for prefix in (0,1):
                z = [prefix]+vals
                ok = all(any(z[i]==sign for i,sign in c) for c in cs)
                assert ok==(prefix==expected==y)
                if ok:
                    models.append(''.join(map(str,z)))
        assert len(models)==1
        layers = [''.join(map(str,vals[r*B:(r+1)*B])) for r in range(1,R+2)]
        return dict(name=name,raw=s,cnf=cnf,F=expected,model=models[0],
                    answers=answers,layers=layers,changes=changes)

    variants = [variant('Origin',[],1),variant('First hole',[(0,3)],0),
                variant('Live redirect',[(0,1)],1),variant('Last hole',[(23,7)],0),
                variant('Bypass',[(0,3),(8,1),(9,1)],1)]
    return dict(**cfg,holes=holes,good=good,fields=fields,variants=variants,
                scales=list(scales()))


if __name__ == '__main__':
    ex = data()
    print('PASS',len(ex['variants']),'variants,',ex['H'],'raw bits,',ex['cnfBits'],'CNF bits')
    print(ex['face'],'variable bits,',ex['bound'],'required products plus width')
    print('Symbolic ratios',[(z['u'],round(z['ratio'],5)) for z in ex['scales']])
