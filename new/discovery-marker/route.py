"""No branch or lookup. The net exposes the joint answer and commits a raw three-bit request."""
from tensor import *
def meta():
    a=json.loads(read('evidence/atlas.json'));rows=a['rows']
    e,R,X,sizes=select(rows);assert e==4
    def pins(g):
        return pack(sum((x&v).bit_count() for i,v in enumerate(a['form']) if g>>i&1)&1 for x in a['axes'][:4])
    delta=[pins(x) for x in a['axes'][:4]]+[0]
    keys=[pins(r['g'])+16*r['c'] for r in rows]
    assert len(set(keys))==len(rows)
    y=[mask(R)];s=[1];acc={}
    for j,r in enumerate(rows):
        if j:
            k=r['parent'];i=r['last']
            assert keys[j]&15==(keys[k]&15)^delta[i]
            y.append(y[k]^(1<<i if i!=e else 0))
            s.append(s[k]^(dot(mask(X),y[k])&int(i in R)))
        if r['p']!=None:assert s[j]==r['p']
        acc[keys[j]]=s[j]
    def linear(m):
        z,=[b for b in range(16) if all(dot(b,x)==dot(m,p) for x,p in zip(keys,y))]
        return z
    vary=[0]*6
    for z in rows:
        for a,j in enumerate(z['next']+[z['parent']]):
            if j>=0:vary[a]|=z['c']^rows[j]['c']
    return rows,keys,acc,dict(vary=vary,root=sorted(R),cut=sorted(X),pins=linear(mask(X)),delta=delta)
def step(net,m,observe=True):
    # 0,1 constants. Inputs 2..11 key, 12..14 opcode, 15 optional carry.
    n=Net(14 if observe else 13)
    def prod(a,b):return n.op('change',a,b)
    def add(a,b):return n.op('other',a,b)
    def par(it):return n.parity(list(it))
    V=list(range(12))
    for op,a,b in net['nodes']:V.append(n.op(op,V[a],V[b]))
    A=[V[i] for i in net['roots']]
    assert n.cost()==net['ands']
    marks=[n.cost()]
    # Split the 3-bit request into point indicators with 4 products.
    D=[1]
    for z in range(12,15):
        hi=[prod(t,z) for t in D[1:]]
        hi=[par([z]+hi)]+hi
        D=[add(v,w) for v,w in zip(D,hi)]+hi
    marks.append(n.cost())
    fire=[prod(D[i],A[2+7*i]) for i in range(5)]
    pop=prod(D[5],A[37]);ok=par(fire+[pop])
    marks.append(n.cost())
    # Actual three-bit last letter, gated by a successful pop.
    b,c,d=A[38:41]
    u=prod(pop,b);v=prod(pop,c);w=prod(pop,d);bc=prod(u,c)
    undo=[par([pop,u,v,w,bc]),add(u,bc),add(v,bc),bc,w]
    z=[add(a,b) for a,b in zip(fire,undo)]
    pins=[add(i+2,par(a for a,l in zip(z,m['delta']) if l>>i&1)) for i in range(4)]
    marks.append(n.cost())
    # On rejection each offered history equals the original code. Use the
    # successful pulse anyway to keep unused keys fixed too.
    code=[]
    for i in range(6):
        old=6+i
        t=[prod(hit,add(old,A[3+7*j+i])) for j,hit in enumerate(fire) if m['vary'][j]>>i&1]
        if m["vary"][5]>>i&1:t.append(prod(pop,add(old,A[41+i])))
        code.append(par([old]+t))
    marks.append(n.cost())
    n.roots=A+[ok]+pins+code+z+[pop]
    if observe:
        inter,=set(m['root'])&set(m['cut'])
        left=par(i+2 for i in range(4) if m['pins']>>i&1)
        right=par(z[i] for i in m['root'])
        n.roots.append(par([15,undo[inter],prod(left,right)]))
    marks.append(n.cost())
    return n.result(),[marks[0]]+[y-x for x,y in zip(marks,marks[1:])]
def validate(net,T,rows,K,acc):
    k=net['k'];N=1<<k
    ids={x:i for i,x in enumerate(K)}
    ref=[];hits=defaultdict(int)
    for raw in range(N):
        x=raw&1023;a=raw>>10&7;s=raw>>13
        j=ids.get(x,-1);z=r=back=0;y=x;v=s
        if j>=0:
            q=rows[j]
            i=q['next'][a] if a<5 else q['parent'] if a==5 else -1
            if i>=0:
                r=1;back=int(a==5);z=1<<(q['last'] if back else a)
                y=K[i];v^=acc[x]^acc[y]
                hits['undo' if back else 'offer']+=1
                if z==16:hits['marker']+=1
            else:hits['denied']+=1
        else:hits['unused']+=1
        ref.append(T.get(x,0)|(r<<47)|(y<<48)|(z<<58)|(back<<63)|((v if k==14 else 0)<<64))
    A=[0,(1<<N)-1]+[pack(x>>i&1 for x in range(N)) for i in range(k)]
    depths=[0]*(k+2)
    for op,a,b in net['nodes']:
        A.append(A[a]^A[b] if op=='other' else A[a]&A[b]);depths.append(max(depths[a],depths[b])+1)
    assert len(net['roots'])==50+k+1
    for j,r in enumerate(net['roots']):
        assert A[r]==pack(y>>j&1 for y in ref),j
    return dict(cases=N,events=hits,change=net['ands'],other=len(net['nodes'])-net['ands'],depth=max(depths))
def main():
    src=Path(sys.argv[1])
    c=Core();_,T,info=finite_source(c);c.close()
    rows,K,acc,m=meta()
    nets=[json.loads((src/'net.json').read_text()),json.loads((Path(__file__).resolve().parents[1]/'force-discovery/evidence/circuit.json').read_text()),json.loads(read('generated/circuit.json'))]
    stats={}
    for name,net in zip(['rank','split','original'],nets):
        assert verify(net,T)
        for obs in (False,True):
            g,counts=step(net,m,obs)
            key=name+str(int(obs))
            stats[key]=dict(parts=counts,**validate(g,T,rows,K,acc))
            if name=='rank':dump(key+'.json',g)
            print(key,stats[key])
    dump('price.json',dict(meta=m,checks=stats))
if __name__=='__main__':main()
