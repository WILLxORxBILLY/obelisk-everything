"""Two physical banks. Contact and both payments read from the same z2.
The contact assignment and the fact that the word was invoked are premises.
"""
from full import *
def prodB(a,z):
    return b(a&63,z&63)^b((a>>6)&63,(z>>6)&63)^D((a>>12)&255,z>>20)^D((z>>12)&255,a>>20)
def Q(x):return q(x&63)^q((x>>6)&63)^D((x>>12)&255,x>>20)
def runword(mask):
    f=bank[656][0]
    names=['a'+str(i)for i in range(6)]+['b'+str(i)for i in range(6)]+['e'+str(i) for i in range(8)]+['f'+str(i)for i in range(8)]
    boot=[1<<i for i in range(28)]
    # q(e_i)=q(f_i)=0 as a model of charge. In the literal header, use
    # paired lifts (a_i,e_i),(b_i,f_i) as positive basis instead.
    for i,a in enumerate(f):
        boot[12+i]^=a;boot[20+i]^=a<<6
    assert all(map(Q,boot))
    src=['model Payment {',' port '+csv(names),
         ' compare = '+csv([csv([prodB(a,z) for z in boot])for a in boot]),'}','nilp = other(a0,a0)']
    reg=['nilp']+names;init=[0]+boot;ops=[];checks={}
    def emit(i,j,t):ops.append((i,j,t))
    def alloc(*items):
        d=len(reg);reg.append('nilp');init.append(0)
        for a in items:emit(d,a,0)
        return d
    def data(u,base):return alloc(*(base+j for j,x in enumerate(E)if D(u,x)))
    X=data(I[63],1);Y=data(I[1],7)
    z=alloc();out=alloc()
    for i in range(8):
        k=alloc(X)
        emit(k,13+i,1)
        if not mask>>i&1:emit(k,21+i,1)
        emit(z,k,0)
        t=alloc(Y);emit(t,k,1);emit(t,Y,0);emit(out,t,0)
    # Read s via the six physical b axes. Read occurrence parity via two
    # contact probes in ker W. Their data legs cancel.
    err=alloc(z,data(63,7))
    tags=[alloc(*(13+i for i in range(8) if h>>i&1)) for h in (15,183)]
    mid=len(ops);ops+=ops[::-1]
    v=init[:];log=[];hist=[];actors=set()
    for pc,(d,a,t) in enumerate(ops,1):
        assert d>28 and a!=d
        if t:assert Q(v[a]);actors.add(v[a])
        v[d]^=v[a]*(prodB(v[a],v[d]) if t else 1)
        label='v'+str(pc)
        src.append(label+' = '+('turn' if t else 'other')+'('+reg[a]+','+reg[d]+')')
        reg[d]=label;log.append(label);hist.append(v[d])
        if pc==mid:
            probes=list(range(7,13))+tags
            paid=[prodB(v[a],v[err])for a in probes]
            actual=v[out]>>6&63
            assert actual==total(a for i,a in enumerate(f) if not mask>>i&1 and D(a,1))
            assert paid[6:]==[D(mask,t)for t in (15,183)]
            assert (not any(paid))==(mask==0)
            src+=['case readers = '+csv([reg[d]for d in probes]),'read payment = compare('+reg[err]+',readers)']
            checks['payment']=paid
    assert v==init
    src+=['case trail = '+csv(log+reg),'read nils = '+csv([0]*8)]
    for i,u in enumerate(boot):
        src.append('read col'+str(i)+' = compare('+names[i]+',trail)')
        checks['col'+str(i)]=[prodB(u,x) for x in hist+v]
    src.append(('refute' if any(paid)else 'prove')+' force(nils,0,payment,0)')
    word=('\n'.join(src)+'\n').encode()
    assert run(os.environ['B'],word,checks)==1
    return word,dict(loss=mask,delta=paid,y=actual,ops=len(ops),turns=sum(t for i,j,t in ops),
        slots=len(reg),alphabet=len(set(v+hist)),actorAlphabet=len(actors),reads=28*(len(v)+len(log)))
if __name__=='__main__':
    sys.path.insert(0,'..')
    from receive import span
    obj={}
    for p,lists in bank.items():
        obj[p]=[]
        for f in lists:
            rank=len(span(sum((D(v,a)*D(v,t))<<i for i,(a,t) in enumerate(product(E,repeat=2)))for v in f))
            obj[p].append([len(f),rank-6,len(f)-6])
    assert obj[656][0]==[8,2,2]
    f=bank[656][0]
    assert [i for i in range(256)if total(a for j,a in enumerate(f)if i>>j&1)==0]==[0,15,183,184]
    runs=[]
    for mask in (0,15,183,184,1):
        raw,r=runword(mask);runs.append(r)
        file=Path('Lift'+str(mask)+'.obl')
        if '--record' in sys.argv:file.write_bytes(raw)
        assert file.read_bytes()==raw
    Path('contacts.json').write_text(json.dumps(dict(prices=obj,runs=runs),sort_keys=True,separators=(',',':'))+'\n')
    print('Independent charge-preserving contact checks',runs)
