"""Generate one closed .obl expression. No release column, predicted sign or phase label is an input."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from census import G,A,D,P,V,changebit,tag,lin,dot,d,plus,save

from feedback import Q,designs
N=512
SLOTS=(0,4,2,8,6,10)
U=[14,13,11,7,16,32]
axes=[1<<i for i in range(10)]
def array(items):return '['+','.join(map(str,items))+']'
def form(op,args):
    if len(args)==1:return args[0]
    a=len(args)//2
    return op+'('+form(op,args[:a])+','+form(op,args[a:])+')'
def add(*items):return form('other',items)
def mul(*items):return form('change',items)
def t(a,b):return 'turn('+a+','+b+')'
def head(frame):
    v=axes+frame
    g=[array([dot(lin(G,x),y)for y in v])for x in v]
    return ['model Seam {',' port '+array(['p'+str(i) for i in range(10)]+['v'+str(i)for i in range(6)]),
            ' compare = '+array(g),' case 512','}']

def circuit(c,inputs,prefix,read):
    assert len(inputs)==6
    values=inputs+['one']
    def wire(mask):
        assert 0<mask<1<<len(values)
        return add(*[z for i,z in enumerate(values)if mask>>i&1])
    for i,(a,b) in enumerate(c['gates']):
        values.append(read(prefix+'g'+str(i),mul(wire(a),wire(b))))
    return [read(prefix+'b'+str(i),wire(k))for i,k in enumerate(c['out'])]

def decoder():
    # Synthesize on attained private/public words. Use the relation to eliminate
    # dependent monomials. Back-substitute only the two missing input coordinates.
    from itertools import combinations
    tags=[tag[x]|(P['records'][8]['labels'][x]<<4)|(Q[x]<<6)for x in V]
    assert len(set(tags))==64
    piv={}
    def reduce(v,u=0):
        while v and v.bit_length() in piv:
            a,b=piv[v.bit_length()];v^=a;u^=b
        return v,u
    for degree in range(8):
        for s in combinations(range(7),degree):
            m=sum(1<<i for i in s)
            v,u=reduce(sum(int(x&m==m)<<i for i,x in enumerate(tags)),1<<m)
            if v:piv[v.bit_length()]=v,u
    assert len(piv)==64
    def solve(f):
        v,u=reduce(sum(f(x)<<x for x in V))
        assert not v
        return [i for i in range(128)if u>>i&1]
    return [solve(lambda x:dot(1,x)),solve(lambda x:dot(16,x))]

def emit(frame=U,trace=P['trace']):
    programs=json.loads(Path('paid/circuits.json').read_text())
    out=head(frame);bills=[]
    def mark(name):
        out.append('# '+name)
        bills.append((name,len(out)))
    def put(name,value):
        out.append(name+' = '+value)
        return name
    def read(name,v):
        put('read '+name,v);return name
    def case(name,v):
        put('case '+name,array(v));return name
    def probe(name,z,domain):return read(name,'compare('+z+','+domain+')')
    def eq(a,b):out.append('prove force(one,1,'+add(a,b)+',0)')
    def covers(a,b,s=True):out.append(('prove' if s else 'refute')+' covers('+a+','+b+')')
    mark('Preparation')
    names={1<<i:'p'+str(i)for i in range(10)}
    names[0]=put('blank','other(p0,p0)')
    def const(m):
        if m not in names:names[m]=put('a'+str(m),add(*[names[x]for x in axes if x&m]))
        return names[m]
    pairs=[(8,512),(4,512),(128,516),(520,644),(2,520),(522,16),(1,520),
           (521,32),(64,644),(256,516),(772,64),(836,32),(868,16)]
    for a,b in pairs:names[a^b]=put('a'+str(a^b),add(names[a],names[b]))
    assert set(A)<=names.keys()
    for a in [15,51,448,704,960,*D]:const(a)
    def path(z,w):
        for a in w:z=t(const(a),z)
        return z
    probe('one','p0',case('origin',[const(4)]*N))
    read('zero',add('one','one'))
    put('seed',path('p0',A))
    mark('Capture')
    for i,h in enumerate(trace):put('s'+str(i),const(15*int(h)))
    for i in range(N):
        taps=['s'+str((j+i)%N)for j in SLOTS]
        put('x'+str(i),add(*(add(t('p'+str(j),b),b) for j,b in enumerate(taps))))
    def field(prefix):return case(prefix+'s',[prefix+str(j) for j in range(N)])
    def vector(z,dom,extra=False):
        return [probe(z+str(j),const(a),dom) for j,a in enumerate(D+([128,64,512,256]if extra else []))]
    def run(prefix,start,actors):
        for i in range(N):put(prefix+str(i),path(start+str(i),actors))
        return field(prefix)
    mark('Five')
    xdom=field('x')
    X=vector('xbit',xdom)
    stages=[xdom]
    for j,a in enumerate(A):stages.append(run('f'+str(j)+'a','x' if not j else 'f'+str(j-1)+'a',[a]))
    Y=vector('lift',stages[-1],True)
    h=probe('mask','a51',xdom)
    hy=probe('liveMask','a51',stages[-1])
    hits=[probe('hit'+str(j),const(a),stages[j])for j,a in enumerate(A)]
    eq(h,hy)
    eq(h,add(Y[6],Y[9]))
    covers(array(hits),h)
    covers(array(hits),array(X),False)

    mark('Residents')
    for i in range(N):
        z='f4a'+str(i)
        nested=[];first=[]
        for j in range(6):
            v='v'+str(j)
            suffix='n'+str(i)+'k'+str(j)
            moved=put('m'+suffix,t(v,z))
            sig=put('d'+suffix,add(moved,z))
            gate=put('g'+suffix,t(sig,'seed'))
            nested.append(add(gate,'seed'))
            first.append(sig)
            put('r'+suffix,t(sig,gate))
            put('u'+suffix,t(v,moved))
        put('pool'+str(i),add(*first))
        put('nested'+str(i),add(*nested))
    pool=vector('pooled',field('pool'))
    answer=probe('residentAnswer',const(16),field('nested'))
    for a,b in zip(pool,X):eq(a,b)
    covers(array(X),answer)
    mark('Projection')
    for i in range(N):
        z='f4a'+str(i)
        put('proj'+str(i),add(*(t(const(k),z) for k in [64,128,448,704,960])))
    proj=field('proj')
    Z=vector('projected',proj,True)
    for a,b in zip(Z,Y[:6]+['zero']*4):eq(a,b)
    mark('Second')
    lifted=run('second','proj',A)
    Y2=vector('deep',lifted,True)
    eq(h,probe('deepMask','a51',lifted))
    mark('Undo')
    restored=run('back','second',A[::-1])
    undo=run('undo','f4a',A[::-1])
    put('unseed',path('seed',A[::-1]))
    def valid(tag,dom,expected):
        vals=vector(tag+'read',dom,True)
        return read(tag,mul(*[add('one',a,b)for a,b in zip(vals,expected)]))
    ok1=valid('firstOk',undo,X+['zero']*4)
    ok2=valid('secondOk',restored,Z)
    ok=read('verified',mul(ok1,ok2))
    eq(ok,'one')
    mark('ErasureControl')
    damage=run('damage','proj',A[::-1])
    passes=valid('accepted',damage,X+['zero']*4)
    read('dark',mul(passes,'zero'))
    eq('dark','zero')
    out.extend(['prove force(accepted,1,mask,0)','prove force(accepted,0,mask,"free")'])
    covers('dark',passes,False)
    mark('MovedBill')
    # Two full adders and one half adder.
    def fa(u,v,w,k):
        carry=read('carry'+k,add(u,mul(add(u,v),add(u,w))))
        return add(u,v,w),carry
    sm,carry=fa(*hits[:3],'A')
    lo,c=fa(sm,*hits[3:],'B')
    cost=[read('low',lo),read('mid',add(c,carry)),read('high',mul(c,carry))]
    eq('low',add(*X))
    covers(array(hits),array(cost))
    covers(array(cost),array(hits),False)
    mark('ChosenRecord')
    def label(j,inputs,prefix):return circuit(programs[str(j)],inputs,prefix+str(j),read)
    L=label(9,X,'at')
    mark('Supplement')
    def keybit(name,X,prefix):
        w=X+['one']+[prefix+'9g'+str(j)for j in range(7)]
        def at(m):return add(*[v for i,v in enumerate(w)if m>>i&1])
        a,b,c,m,n=map(at,designs[1][0])
        return read(name,add(n,mul(a,add(m,mul(b,c)))))
    r=keybit('key',X,'at')
    private=Y[6:]+[r]
    covers(array(L+Y[6:]),array(X),False)
    covers(array(L+private),array(X))
    covers(array(L),h,False)
    mark('Service')
    validLabel=read('occupied',add(*L))
    read('served',mul(ok,validLabel))
    read('reply',mul('served',L[1]))
    read('refused',add('served','one'))
    read('transitionA',add('reply','zero'))
    read('transitionB',add('served','reply'))
    covers(array(['served','reply']),array(L))
    covers(array(L),'served')
    out.extend(['prove force(served,0,mask,"free")','prove force(served,1,mask,"free")',
                'prove force(served,0,reply,0)','prove force(verified,0,reply,"infeasible")'])
    mark('PrivateDecode')
    inputs=Y[6:]+[add('served','reply'),'reply',r]
    cache={0:'one',**{1<<j:z for j,z in enumerate(inputs)}}
    def mono(m):
        if m not in cache:cache[m]=read('decode'+str(m),mul(mono(m&(m-1)),mono(m&-m)))
        return cache[m]
    a,b=[read('missing'+str(j),add(*map(mono,m)))for j,m in enumerate(decoder())]
    rebuilt=[a,add(a,Y[6]),Y[7],Y[8],b,add(b,Y[9])]
    for j,v in enumerate(rebuilt):
        rebuilt[j]=read('recovered'+str(j),add(v,'zero'))
        eq(rebuilt[j],X[j])
    # Fresh private step uses the compressed state only.
    nextX=[read('nextX'+str(j),add(*[v for k,v in enumerate(rebuilt)if m>>k&1]))for j,m in enumerate(D)]
    mark('Feedback')
    u,v,w,z=Y[6:]
    nextT=[read('nextTag'+str(j),add(k,'zero'))for j,k in enumerate([z,w,add(v,z),u])]
    g=read('hintGate',mul(add(v,w,z),'reply'))
    nextR=read('nextKey',add(r,v,mul(add(z,'reply'),add(w,g))))
    covers(array(private),nextR,False)
    covers(array(private+['served']),nextR,False)
    covers(array(private+['reply']),array(nextT+[nextR]))
    covers(array(['transitionA','transitionB']+nextT+[nextR]),array(Z[:6]))

    mark('WitnessChecks')
    for j in range(4):eq(nextT[j],Y2[6+j])
    for j,v in enumerate(nextX):eq(v,Z[j])
    covers(array(hits),array(L),False)
    labels={9:L}
    for j in range(1,18):
        if j!=9:labels[j]=label(j,X,'at')
        nxt=label(j,Z[:6],'then')
        perm=P['records'][j-1]['action']
        assert perm==sorted(perm) or perm==[0,2,1]
        expected=labels[j] if perm==sorted(perm) else labels[j][::-1]
        for x,y in zip(expected,nxt):eq(x,y)
        covers(array(labels[j]),array(nxt))
        covers(array(labels[j]),h,False)
    eq(nextR,keybit('liveKey',Z[:6],'then'))
    covers(array([v for j in (1,9,13,16) for v in labels[j]]),h)
    # Shift the physical order, retaining the same ingress declarations.
    nxt=case('nextPhase',['x'+str((i+1)%N)for i in range(N)])
    lag=label(9,vector('lag',nxt),'phase')
    covers(array(L),array(lag),False)
    covers(array(L+private),array(lag),False)
    counts={}
    for (title,start),(_,end) in zip(bills,bills[1:]+[('',len(out)+1)]):
        chunk='\n'.join(out[start:end-1])
        counts[title]={op:chunk.count(op+'(')for op in ['turn','change','other','compare','force','covers']}
    return '\n'.join(out)+'\n',counts

if __name__=='__main__':
    text,counts=emit()
    save('Seam.obl',text);save('cost.json',counts)
    print('bytes',len(text),'lines',len(text.splitlines()))
    print({k:sum(t[k]for t in counts.values())for k in next(iter(counts.values()))})
    for k,t in counts.items():print(k,t['turn'],'turns',t['change'],'change nodes')
