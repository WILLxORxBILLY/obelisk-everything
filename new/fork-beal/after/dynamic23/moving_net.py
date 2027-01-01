"""Five-bit version of the 23.1 finite compiler, applied to moving.py."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from moving import *
x=trial(128)
I,q,Z,inc=[x[k] for k in ['I','q','z','inc']]
def status(i):return int(P[i] in data['terms'])+2*data['terms'].get(P[i],0)
def out(i,a):
    j=N[i][a] if a is not None else i
    return G[j]+256*Z[j]+8192*(j!=i)+(status(i)<<14)+(status(j)<<16)+((0 if a is None else inc[i][a])<<18)
def design(m):
    unit=(1<<len(I))-1;one=31<<13
    raw=bits([G[i]+256*Z[i]for i in I],13)
    B=Span([unit]);wires=[one];gates=[];depth=[0]
    for i,c in enumerate(raw):
        if B.add(c):wires.append(1<<i);depth.append(0)
    for d in range(2):
        pairs=list(combinations(range(1,len(B)),2))
        if d:pairs.sort(key=lambda p: ((p[0]*51903+p[1]*14707)%137))
        for i,j in pairs:
            if len(B)<m and B.add(B.cols[i]&B.cols[j]):
                gates.append([wires[i],wires[j]])
                wires.append(1<<(17+len(gates)))
                depth.append(1+max(depth[i],depth[j]))
    assert len(B)==m
    raw=B.cols[:]
    T=Span(raw+[v for a in range(5)for v in bits([out(i,a)for i in I],19)])
    for k in range(1,200):
        a=(k*7117788795595071+k*k*69122113)%(1<<m)
        x=mix(raw,a)
        D={}
        for j,y in enumerate(raw):
            r=T.reduce(x&y)[0];b=1<<j
            while r and r.bit_length() in D:
                u,v=D[r.bit_length()];r^=u;b^=v
            if r:D[r.bit_length()]=(r,b)
            elif B.add(x&mix(raw,b)):
                gates.append([mix(wires,a),mix(wires,b)])
                wires.append(1<<(17+len(gates)))
                depth.append(1+max(depth[i] for i in indices(a|b)))
        if len(B)==len(T):break
    print(m,len(B),len(T),k)
    assert len(B)==len(T)
    return B,wires,gates,depth
def proposed(exe):
    B,wires,gates,depth=design(46)
    assert len(B)==len(gates)+10
    def matrix(i):return sum((out(i,a)^out(i,4))<<(19*a) for a in range(4))
    def simple(x,y):return sum(y<<(19*a) for a in indices(x))
    slices=[matrix(i)^matrix(I[0])for i in I]
    span=Span(slices);sub=Span();factors=[]
    for x in range(1,17):
        D={}
        for i in range(19):
            y=1<<i;p=span.reduce(simple(x,y))[0]
            while p and p.bit_length() in D:
                a,b=D[p.bit_length()];p^=a;y^=b
            if p:D[p.bit_length()]=(p,y)
            elif sub.add(simple(x,y)):factors.append((x,y))
    print('mixed rank',len(span),'simple basis',len(sub),'offer masks',sorted(Counter(x for x,y in factors).items()))
    assert len(sub)==len(span)
    targets=bits([out(i,4)for i in I],19)
    outs=[mix(wires,B.get(x))for x in targets]
    for a in range(4):
        for j in indices(out(I[0],a)^out(I[0],4)):outs[j]^=1<<(13+a)
    terms=bits([sub.get(x)for x in slices],len(sub))
    for t,(x,y) in zip(terms,factors):
        gates.append([x<<13,mix(wires,B.get(t))])
        for j in indices(y):outs[j]^=1<<(17+len(gates))
    outs.append(outs[13]^(31<<13))
    assert len(gates)==len(B)-10+len(span)
    net=dict(gates=gates,outputs=outs,factors=factors)
    save('moving-net.json',net)
    pairs=list(product(I,range(5)))
    def source(i,a):return G[i]+256*Z[i]+(1<<(13+a))
    tests=[source(i,a)for i,a in pairs]
    wanted=[out(i,a)+(int(i==N[i][a])<<19)for i,a in pairs]
    src=['model Update { case '+str(len(pairs))+' }']
    names=[]
    for i in range(18):
        names.append('x'+str(i))
        src.append('read x%d = '%i+array(v>>i&1 for v in tests))
    def read(mask):return plus(names[i]for i in indices(mask))if mask else 'other(x0,x0)'
    for i,(u,v)in enumerate(gates):
        src.append('read b%d = change('%i+read(u)+','+read(v)+')')
        names.append('b'+str(i))
    for i,x in enumerate(outs):src.append('read y%d = '%i+read(x))
    src.append('# Independent checks. No oracle above.')
    src.append('read unit = '+read(31<<13))
    for i in range(20):
        src+=['read spec%d = '%i+array(v>>i&1 for v in wanted),'prove force(unit,1,other(y%d,spec%d),0)'%(i,i)]
    src+=['prove force(y19,1,y18,0)','prove force(y13,1,y18,"free")','prove force(unit,0,y18,"infeasible")']
    vals,receipt=run(exe,'Update','\n'.join(src)+'\n')
    assert receipt['cost']['checker']==len(gates)
    words=[sum(vals['y'+str(k)][i]<<k for k in range(20))for i in range(len(pairs))]
    assert words==wanted
    def wire(x,a):
        x|=1<<(13+a)
        for i,(u,v) in enumerate(gates):x|=(dot(x,u)&dot(x,v))<<(18+i)
        return sum(dot(x,m)<<i for i,m in enumerate(outs))
    current=[128]
    for i,w in enumerate(P):
        if i:current.append(wire(current[P.index(w[:-1])],abc.index(w[-1]))&8191)
        assert current[i]==source(i,0)&8191
    for i,a in product(ids,range(5)):
        y=wire(current[i],a)
        assert y==words[5*q[i]+a] and y&8191==current[N[i][a]]
    print('reachable feedback',len(pairs),'class cases',len(ids)*5,'prefix cases. State depths',sorted(Counter(depth).items()))
    return receipt
if __name__=='__main__':
    save('update-native.json',proposed(pathlib.Path(sys.argv[1]).resolve()))
