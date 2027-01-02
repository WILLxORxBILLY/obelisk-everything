"""Generate branch-free native autonomous steps and verify all grades outside the circuits."""
from dynamics import *
import os,hashlib,tempfile,subprocess
sha=lambda a:hashlib.sha256(a).hexdigest()
def fixture(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v
def array(t):return '['+','.join(map(str,t))+']'
def vals(v,k):
    t=v[k]
    return t if isinstance(t,list)else t["values"]
def fold(mask,n):
    axes=['p'+str(i)for i in range(n) if (mask>>i)&1]
    x=axes[0]
    for a in axes[1:]:x=f'other({x},{a})'
    return x
def schedule(X,sign,names,groups=None):
    # X may hold eight-bit grades OR native wire names. No test of their values selects a step.
    def wire(op,a,b):
        if names is None:return a^b if op=='other' else b^(B(a,b)*a)
        key='w'+str(len(names))
        names.append(f'{key} = {op}({a},{b})')
        return key
    def add(a,b):return wire('other',a,b)
    def total(xs):
        it=iter(xs);z=next(it)
        for x in it:z=add(z,x)
        return z
    def P(a,b):return add(wire('turn',a,b),b)
    def mask(a,b,z):
        u=P(a,b);v=P(add(b,z),u)
        return add(P(add(z,v),u),v)
    n=range(len(X))
    W={k:[] for k in [2,3,4]}
    S=total(X)
    for i,a in enumerate(X):
        V={j:P(a,X[j])for j in n if j!=i}
        p=total(V.values())
        q=total(P(V[j],X[k])for j,k in combinations(V,2))
        pq=P(q,S)
        W[2].append(add(q,pq))
        W[3].append(pq)
        W[4].append(total([a,p,q,pq]))
    p,q,r=[total(W[d])for d in (2,3,4)]
    if groups is not None:groups.extend([p,q,r])
    Y=[]
    for j in n:
        def inc(u,v):
            if sign<0:u,v=v,u
            return total(P(W[u][i],W[v][j])for i in n if i!=j)
        a=inc(2,3);b=inc(4,2);c=inc(3,4)
        Y.append(total([X[j],a,b,c,mask(q,r,add(a,b)),mask(q,p,add(b,c))]))
    return tuple(Y)
def check(chart):
    base,prep,part=PREP[chart]
    L=['model State'+chart+' { port '+array('p'+str(i)for i in range(8))+' compare = '+str([[v>>i&1 for i in range(8)]for v in BANK])+' }']
    grades=[fold(m,8)for m in base]
    for t,(i,j)in enumerate(prep):
        key='h'+str(t)
        L.append(f'{key} = turn({grades[i]},{grades[j]})');grades[j]=key
    X=prepare(chart)
    Y=[grades[i]for i in part]
    for i,v in enumerate(Y):L.append(f'g{i} = {v}')
    raw=tuple('g'+str(i)for i in range(6))
    data={};prices=[];words={};groups=[]
    def read(key,values,bits):
        L.append('read '+key+' = '+array(values));data[key]=bits
    for label,sign in [('up',1),('down',-1)]:
        wires=raw;real=X;answers=[];checks=[];phases=[]
        for stepNo in range(6):
            old=len(L)
            wires=schedule(wires,sign,L,groups if stepNo==0 and sign==1 else None)
            costs=Counter(s.split(' = ')[1].split('(')[0]for s in L[old:])
            prices.append(tuple(sorted(costs.items())))
            nxt=turn(real,*step(gram(real),sign))
            assert schedule(real,sign,None)==nxt
            real=nxt
            phases.append(wires)
            answers.extend(f'compare(p{i},{w})'for w in wires for i in range(8))
            checks.extend(B(p,w)for w in real for p in E)
        assert real==X
        read(label+'Cases',answers,checks)
        L.append('prove force('+array([0]*len(answers))+',0,other('+label+'Cases,'+array(checks)+'),0)')
        words[label]=phases
    # Build independent self-updating descriptions from current inputs only.
    probe=[];expected=[]
    def op(k,a,b):
        w='u'+str(len(L))
        L.append(f'{w} = {k}({a},{b})')
        return w
    def add(a,b):return op('other',a,b)
    for label,rev,d in [('up','down',1),('down','up',-1)]:
        state=[(a,add(a,b),add(a,c)) for a,b,c in zip(raw,words[label][0],words[rev][0])]
        Y=X
        for t in range(6):
            after=[]
            for x,u,v in state:after.append((add(x,u),add(op('turn',add(x,v),x),x),u))
            state=after
            Y=turn(Y,*step(gram(Y),d))
            a,b=step(gram(Y),d)
            for j,triple in enumerate(state):
                actual=(Y[j],Y[a]if j==b else 0,Y[b]if j==a else 0)
                for w,val in zip(triple,actual):
                    probe.extend(f'compare(p{i},{w})'for i in range(8))
                    expected.extend(B(p,val)for p in E)
    read('selfUpdate',probe,expected)
    L.append('prove force('+array([0]*len(probe))+',0,other(selfUpdate,'+array(expected)+'),0)')
    # Five predictive grades per role. The extra three are computed from the triple.
    V=[];bits=[]
    for label,rev,d in [('up','down',1),('down','up',-1)]:
        registers=[]
        for a,b,c in zip(raw,words[label][0],words[rev][0]):
            x,u,v=a,add(a,b),add(a,c)
            win=[x,b]
            for _ in range(3):
                x,u,v=add(x,u),add(op('turn',add(x,v),x),x),u
                win.append(add(x,u))
            registers.append(win)
        Y=X
        for t in range(6):
            Y=turn(Y,*step(gram(Y),d))
            for j,win in enumerate(registers):
                w=win[0]
                for z in win[1:]:w=add(w,z)
                registers[j]=win[1:]+[w]
                V.extend(f'compare(p{i},{win[1]})'for i in range(8))
                bits.extend(B(p,Y[j])for p in E)
    read('linearUpdate',V,bits)
    L.append('prove force('+array([0]*len(V))+',0,other(linearUpdate,'+array(bits)+'),0)')
    # Add global shape to a passive local part by two masked grades.
    def P(a,b):return add(op('turn',a,b),b)
    def G(a,b,z):
        u=P(a,b);v=P(add(b,z),u)
        return add(P(add(z,v),u),v)
    p,q,r=groups;la=G(q,p,raw[1]);ra=G(q,r,raw[1])
    # Gate the already computed degree sums onto the chosen passive grade.
    # From this point the update touches only the two marks. Both laws start at A.
    bits=[];V=[]
    for d in (1,-1):
        Y=X;l,r=la,ra
        for t in range(6):
            l,r=(add(l,r),l)if d==1 else (r,add(l,r))
            Y=turn(Y,*step(gram(Y),d))
            assert Y[1]==X[1]
            V.extend([f'compare(g2,{l})',f'compare(g2,{r})'])
            bits.extend(policy(gram(Y),d)[1])
    read('mark',V,bits)
    L.append('prove force('+array([0]*len(V))+',0,other(mark,'+array(bits)+'),0)')
    # Given both continuations the initial full grade list is literally identical. An edge bit splits them.
    i,j=next((i,j)for i,j in combinations(range(6),2) if B(*(schedule(X,1,None)[k]for k in (i,j)))!=B(*(schedule(X,-1,None)[k]for k in (i,j))))
    read('prior',['compare(g0,g2)']*2,[1,1])
    read('answer',[f'compare({a[0][i]},{a[0][j]})'for a in words.values()],
         [B(*(schedule(X,d,None)[k]for k in (i,j)))for d in (1,-1)])
    L+=['refute covers([prior],answer)','prove covers([prior,answer],answer)']
    assert len(set(prices))==1
    print(chart,'cost per compiled law',prices[0],flush=True)
    v=verify(fixture('State'+chart,L))['values']
    assert all(vals(v,k)==t for k,t in data.items())
    print('Native',chart,'all 12 computed steps returned the expected grades',flush=True)
def all_perms():
    count=0;X=prepare('E')
    for _ in range(3):
        for p in permutations(range(6)):
            Z=tuple(X[i]for i in p)
            M=perm(gram(X),p)
            for s in [1,-1]:
                assert schedule(Z,s,None)==turn(Z,*step(M,s));count+=1
        X=turn(X,*step(gram(X),1))
    print('Extra full circuit checks',count)
if __name__=='__main__':
    cert={}
    with tempfile.TemporaryDirectory()as d:
        tmp=Path(d)/'run.obl'
        verify(Path('native/Two.obl'))
        v=verify(Path('native/Pair.obl'))['values']
        assert v['internal']['port_ids']==[0,1]
        assert [[x['coord'] for x in v[k]]for k in ('pos','neg','back')]==[[3,1],[2,3],[1,2]]
        assert v['left']==v['right']==v['reversed'] and v['plus']==[1,0]
        assert rank(BANK)==8
        for chart in 'EU':check(chart)
        save('native',cert)
        print('Single reversed verdicts',sum(c['reversed']for c in cert.values()))
    all_perms()
