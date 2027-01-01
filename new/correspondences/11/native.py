import hashlib,subprocess,sys,tempfile,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from six import *
from fibres import forms,trace,frame,b,lin
def sha(x):return hashlib.sha256(x.encode()).hexdigest()
def run(src,reverse=False):
    if reverse:src=src.replace('prove covers','TEMP covers').replace('refute covers','prove covers').replace('TEMP covers','refute covers')
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'Probe.obl';p.write_text(src)
        r=subprocess.run([sys.argv[1],'run',str(p)],capture_output=True)
        if not r.stdout:raise ValueError(r.stderr.decode()[:450])
        val=json.loads(r.stdout)['payload']
        assert val['input']['source_sha256']==sha(src)
        R=val['result'];j=R['judgments']
        assert R['all_satisfied']!=reverse and all(x['satisfied']!=reverse for x in j)
        print('reversed' if reverse else 'actual',sha(src)[:16],len(j),R['occurrences']['total_leaf_occurrences'])
        return R['values']
def move(x,w):return f'braid({x},{w})' if w else x
def at(x,k):return move(x,[i for i in range(k-1,-1,-1) for _ in range(2)])
def cmp(x,i,j):return 'compare('+at(x,i)+','+at(x,j)+')'
def vector(x):return '['+','.join(x)+']'
def test():
    l=['model Witness { port [a,b] case [first,second] compare = [[0,1],[1,0]] }',
       'start = [a,a,b,b,b,a]','blind = [a,a,b,a,a,b]','secondstart = [a,a,b,a,a,a]',
       'ax = word("X")','bz = word("Z")','ab = enact(ax,bz)','ba = enact(bz,ax)']
    ordered=H[0]+H[1]
    vals={}
    def put(n,w,s='start',t=seed):
        l.append(n+' = '+move(s,w));vals[n]=braid(t,w)
    for i,w in enumerate([ordered,H[1]+H[0]]):
        # Erase the common quotient by inverse of the first path.
        put('r'+str(i),w+inv(ordered));put('s'+str(i),w+inv(ordered),'blind',dim)
        put('u'+str(i),w+inv(ordered)+ordered+inv(w))
    for i in W:
        put('f'+str(i),W[i]);put('g'+str(i),W[i],'secondstart',seed[:3]+(0,0,0))
    l+=['read raw = [enact(ab,"sign"),enact(ba,"sign")]',
        'read live = '+vector([cmp('r'+str(i),0,5) for i in range(2)]),
        'read lost = '+vector([cmp('s'+str(i),0,5) for i in range(2)]),
        'read grade = '+vector([cmp('r'+str(i),0,2) for i in range(2)]),
        'read substituted = '+vector([cmp('r0',0,5)]*2),
        'read targetbit = [0,1]',
        'read centres = '+vector([cmp(move('f'+str(i),[2,1]),1,5) for i in (0,16,15,31)]),
        'read decoded = '+vector([cmp('f'+str(i),*pairs[j]) for i in even for j in [3,4,7,9,10]]),
        'prove covers(raw,targetbit)','prove covers(live,targetbit)','refute covers(lost,targetbit)',
        'refute covers(grade,targetbit)','refute covers(substituted,targetbit)']
    return '\n'.join(l)+'\n',vals
def chart(n):
    l=[Path(f'Header{n}.txt').read_text().strip()]
    F=frame()
    X,h=trace(n)
    def label(x):return f'p{x}'
    l.append('p0 = other(left,left)')
    for x in range(1,1<<n):
        i=x.bit_length()-1
        l.append(f'p{x} = other(e{i},p{x^(1<<i)})')
    panel=[];out=[]
    def ask(e,k):panel.append(e);out.append(k)
    route=[7,39,103,71,7] if n==8 else [7,39]
    s='left'
    l+=['real = turn(e5,left)','alternate = turn(e5,u3)','stopped = left']
    for i in range(n):
        for a,x in [('left',7),('u3',7),('real',39),('alternate',39),('stopped',7)]:
            ask(f'compare({a},e{i})',b(n,x,1<<i))
    for a,c in [('left','real'),('u3','alternate'),('left','stopped')]:
        t=vector([a,a,c,c,c,a])
        ask(cmp(move(t,Z),0,5),int(c!='stopped'))
    def probe(a,c):
        t=vector([a,a,c,c,c,a])
        ask(cmp(move(t,Z),0,5),1)
        ask(cmp(move(t,D+[2,1]),1,5),0)
        ask(cmp(move(t,Z+inv(Z)),0,5),0)
    for i,(x,y) in enumerate(zip(route,route[1:])):
        t='step'+str(i)
        l.append(f'{t} = turn({label(x^y)},{s})')
        for j in range(n):
            ask(f'compare({t},e{j})',b(n,y,1<<j))
        ask(f'compare({s},{t})',1);probe(s,t);s=t
    for E in ([1<<j for j in range(n)],[14,13,11,7]+[1<<j for j in range(4,n)]):
        for i,p in enumerate(E):
            for j,q in enumerate(E):
                head='u' if E[0]==14 else 'e'
                ask(f'compare({head}{i},{head}{j})',b(n,p,q))
    if n==8:
        for x,y in combinations(F,2):ask(f'compare(p{x},p{y})',1)
        for x,y in zip(F[::2],F[1::2]):probe(label(x),label(y))
    # 16 independent cross matrices. No sign readout from a mixed or silent chart.
    p,q=(1,5) if n==6 else F[:2]
    found={}
    for r,s in product(range(1<<n),repeat=2):
        if not b(n,r,s):continue
        Y=(p,q,r,s)
        m=sum(b(n,x,y)<<i for i,(x,y) in enumerate(product(Y[:2],Y[2:])))
        if m in found or len({lin(Y,x) for x in range(16)})<16:continue
        found[m]=Y
        for x,y in combinations(Y,2):ask(f'compare(p{x},p{y})',b(n,x,y))
        if len(found)==16:break
    assert len(found)==16
    w=51 if n==6 else 204
    for x in sorted(set(X)):
        t=vector([label(x)]*2+[label(w)]*3+[label(x)])
        l.append(f'z{x} = '+move(t,Z))
    for x,y in zip(X,h):
        ask(f'compare(p{x},p{w})',y)
        ask(cmp('z'+str(x),0,5),y)
    l.append('read resultbits = '+vector(panel))
    print(n,'matrices',sorted(found.items()),'bits',len(out))
    return '\n'.join(l)+'\n',out
if __name__=='__main__':
    for name,(src,ans) in zip(['Witness','Route6','Route8'],[test(),chart(6),chart(8)]):
        p=Path(name+'.obl')
        if '--write' in sys.argv:p.write_text(src)
        assert p.read_text()==src
        print(name,sha(src))
        if len(sys.argv)<2:continue
        v=run(src)
        if name=='Witness':
            for key,t in ans.items():
                assert tuple(x['coord']-1 if 'coord' in x else x['id'] for x in v[key])==t,key
            assert v['live']==[0,1] and v['centres']==[1,1,0,0]
            assert list(map(int,v['decoded']))==[read(ans['f'+str(i)])[j] for i in even for j in [3,4,7,9,10]]
            run(src,True)
        else:
            y=list(map(int,v['resultbits']))
            assert y==ans,[(i,a,c) for i,(a,c) in enumerate(zip(y,ans)) if a!=c][:10]
        print('PASS',name)
