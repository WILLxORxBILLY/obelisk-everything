"""Generate the same-formula prefix cuts, then test native positivity and polarity mates."""
from pathlib import Path
from itertools import product
from collections import Counter
import sys,subprocess,hashlib
repo,exe=map(Path,sys.argv[1:3])
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'closure21'))
from native import run, save, array
from search import conflict,label,basis
def dump(file,src):
    p=Path(file)
    if '--write' in sys.argv:p.write_text(src)
    assert src==p.read_text()
def refs():
    pin='243185caaf5a09a96cb0eba3c5782907bdcf5c40'
    loc='20261222-repo-obelisk-research-20261220/'
    paths=['programs/F06.md','obelisk-revised-20261220/Layer.lean',
        'obelisk-revised-20261220/gates.md','obelisk-reductions-20261220/strategy.md']
    paths=[loc+x for x in paths]+['20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean']
    rv={}
    for path in paths:
        q=pin+':'+path
        b=subprocess.check_output(['git','-C',str(repo),'show',q])
        rv[q]=[len(b),hashlib.sha256(b).hexdigest()]
    save('sources.json',rv)
def cube(n):return list(product([0,1],repeat=n))
def cnf(a,b,c=0):
    n=a+b+c
    clauses=[[-i,-j] for i in range(1,a+1) for j in range(a+1,a+b+1)]
    for i in range(1,n+1):clauses.extend([[-i,i+n],[i,-i-n]])
    s=f'p cnf {2*n} {len(clauses)}\n'+''.join(' '.join(map(str,q))+' 0\n' for q in clauses)
    return s,clauses
def evaluate(clauses,t):
    return int(all(any(t[abs(i)-1]==(i>0) for i in q) for q in clauses))
def emit(a,b,c=0):
    n=a+b+c
    X=cube(n)
    S=[x for x in X if not all((any(x[:a]),any(x[a:a+b])))]
    mask=(1<<len(X))-1
    lines=['model History { case '+str(len(X))+' }']
    names={}
    gates=[]
    def vec(z):return [(z>>i)&1 for i in range(len(X))]
    def raw(k,V):
        names[k]=sum(x<<i for i,x in enumerate(V))
        lines.append(f'read {k} = '+array(V))
        return k
    def wire(x,y,paid=True):
        k='w'+str(len(names))
        if paid:gates.append(k)
        op='change' if paid else 'other'
        lines.append(f'read {k} = {op}({x},{y})')
        names[k]=(names[x]&names[y]) if paid else (names[x]^names[y])
        return k
    one=raw('unit',[1]*len(X))
    pins=[raw('z'+str(i),[x[i] for x in X]) for i in range(n)]
    zero=wire(pins[0],pins[0],False)
    def delta(P):
        a=one
        for p in P:
            t=wire(one,p,False)
            a=wire(a,t) if a!=one else t
        return a
    def split(P,A,save_last=False):
        if not P:return [A]
        if save_last and len(P)==1:
            return [orig,wire(A,orig,False)]
        right=wire(A,P[0])
        left=wire(A,right,False)
        return split(P[1:],left,save_last)+split(P[1:],right)
    l=delta(pins[a:a+b])
    r=delta(pins[:a])
    left=split(pins[:a],l)
    orig=left[0]
    right=split(pins[a:a+b],r,True)
    outs=sum((split(pins[a+b:],z) for z in left+right[1:]),[])
    assert {names[o] for o in outs}=={1<<X.index(x) for x in S}
    assert len(gates)==len(S)+a+b-4
    Mdead=mask^sum(names[o] for o in outs)
    affine=[one]+pins
    rank=lambda cols:len(basis([names[o]&Mdead for o in cols]))
    assert rank(affine)==n+1
    assert rank(affine+gates)-rank(affine)==a+b-4
    return X,S,lines,names,gates,affine,outs,raw,wire,vec
def finite(a,b,c):
    X,S,lines,names,gates,affine,outs,raw,wire,vec=emit(a,b,c)
    n=a+b+c
    s,clauses=cnf(a,b,c)
    key=f'{a}{b}{c}'
    dump('cut'+key+'.cnf',s)
    rows=[[evaluate(clauses,u+v) for v in X] for u in X]
    assert rows==[[int(u==v and u in S) for v in X] for u in X]
    cuts=[]
    # Full truth table, regrouped at every variable depth. Compare "live"
    # with congruence for all further bits. No pruning inputs are promised.
    flat=sum(rows,[])
    for j in range(2*n+1):
        step=1<<(2*n-j)
        vals=[tuple(flat[i:i+step]) for i in range(0,len(flat),step)]
        current=[int(any(y)) for y in vals]
        classes=label(vals)
        cuts.append(dict(depth=j,live=sum(current),current=len(set(current)),
                         full=len(set(classes)),collision=conflict(current,classes)))
    q=cuts[n]
    assert q['full']==len(S)+1 and q['collision']==[0,1]
    res=dict(a=a,b=b,c=c,bytes=len(s),clauses=len(clauses),cuts=cuts,
             prefixes=[''.join(map(str,u)) for u in X],bank=rows,products=len(gates))
    if key!='220':return res
    target=[raw('q'+str(j),[y[j] for y in rows]) for j in range(len(X))]
    live=raw('alive',[sum(y) for y in rows])
    packed=array(outs)
    lines.extend(['refute covers(alive,q0)','refute derive([alive],q0)',
        'prove force(alive,1,q0,"free")','prove force(alive,0,q0,0)',
        f'prove force({packed},0,q0,1)',f'prove derive({packed},alive)'])
    for j,u in enumerate(X):
        name=next((z for z in outs if names[z]==(1<<j)),'w5')
        assert names[name]==names[target[j]]
        lines.extend([f'prove force(unit,1,other({name},q{j}),0)',f'prove derive({packed},q{j})'])
    drop=array([z for z in outs if names[z]!=1])
    lines.append(f'refute covers({drop},q0)')
    src='\n'.join(lines)+'\n'
    values,rec=run(exe.resolve(),'Cut',src)
    for k,v in names.items():assert values[k]==vec(v)
    assert rec['cost']['checker']==len(gates)==7
    save('native.json',rec)
    return res
def count(m,n):
    # m independent axis tests, n prefix variables per test
    N=m*n
    return [[d,2**d,N-d] for d in range(m,N+1)]
def bills():
    # Joint acquisition, arbitrary attained-palette bound

    X=cube(8)
    def allowed(x):return int(not any(x[:2]) or not any(x[2:]))
    def groups(z,d):
        if d==1:return (allowed(z),)
        return ((sum(z[:2])>0,sum(z[2:])>0) if d==2 else
          ((z[0],z[1],sum(z[2:])>0) if d==3 else z))
    data=[]
    for d,p,k in count(2,4):
        i=min(4,d-1)
        words=[groups(x[:4],i)+groups(x[4:],d-i) for x in X]
        actual=[(allowed(x[:4]),allowed(x[4:])) for x in X]
        assert conflict(words,actual) is None
        assert len(set(words))==p==sum(c%2 for c in Counter(words).values())
        data.append(dict(bits=d,palette=p,paid=k,groups=[i,d-i],odd=p))
    # Even fibres counterexample to extending the charge without the odd hypothesis.
    assert set(Counter(x[0] for x in X).values())=={128}
    return data
refs()
out=[finite(*z) for z in [(2,2,0),(3,2,0),(2,2,1),(3,3,0)]]
summary=[]
for a in range(2,7):
    for b in range(2,a+1):
        for c in [0,1]:
            X,S,_,_,gates,*rest=emit(a,b,c)
            summary.append([a,b,c,len(X),len(S),a+b-4,len(gates)])
save('data.json',dict(cases=out,portfolio=bills(),headers=['a','b','c','rows','live','hidden','cost'],costs=summary))
print('PASS',len(summary),'bank constructions, four literal CNF tables, seven joint palette points')

def bump(a,b,native=False):
    assert a>b>=5
    X=[u+(0,)*b for u in cube(a)]+[(0,)*a+v for v in cube(b)[1:]]
    outs=[]
    before=[]
    cols=dict(g=[],h=[],left=[],right=[],wide=[],short=[])
    for row in X:
        u,v=row[:a],row[a:]
        x,y,z,w=u[:4]
        t=int(any(u[4:b]))
        r=u[b]
        g=(y^v[2])&(1^x^v[3])
        h=(g^x^w)&(1^t^v[2])
        G,H=g^x,h^t
        wide=G^r
        short=H^(r&(1^H))
        for k,val in zip(cols,(g,h,G,H,wide,short)):cols[k].append(val)
        head=tuple(i^j for i,j in zip(u,v))+u[b+1:]
        outs.append(head+(wide,short))
        before.append(head+(wide,H))
    assert all(len(x)==a+1 for x in outs) and len(set(outs))==len(X)
    collision=conflict(before,X)
    assert collision
    if native:
        lines=['model Private { case '+str(len(X))+' }']
        names=['u'+str(i) for i in range(a)]+['v'+str(i) for i in range(b)]
        def raw(k,z):
            lines.append('read '+k+' = '+(z if type(z)==str else array(z)))
            return k
        for i,name in enumerate(names):raw(name,[x[i] for x in X])
        raw('unit',[1]*len(X))
        pairs=[raw('p'+str(i),f'other(u{i},v{i})') for i in range(5)]
        raw('g','change(other(u1,v2),other(unit,other(u0,v3)))')
        raw('h','change(other(g,other(u0,u3)),other(unit,other(u4,v2)))')
        raw('left','other(g,u0)')
        raw('right','other(h,u4)')
        raw('wide','other(left,u5)')
        raw('short','other(right,change(u5,other(unit,right)))')
        packed=array(pairs+['wide','short'])
        lost=array(pairs+['wide','right'])
        lines.extend([f'refute covers({lost},u5)',f'prove force({packed},0,u5,0)'])
        for z in names:lines.append(f'prove derive({packed},{z})')
        V,rec=run(exe.resolve(),'Private','\n'.join(lines)+'\n')
        for k,vv in cols.items():assert V[k]==vv
        assert list(zip(*(V[k] for k in pairs+['wide','short'])))==outs
        assert rec['cost']['checker']==3
        save('private.json',dict(rows=X,code=outs,deleted=before,collision=collision,receipt=rec))
for a,b in [(6,5),(7,5),(7,6),(8,7),(9,8)]:bump(a,b,(a,b)==(6,5))
print('PASS unequal F08 lift 6/5 through 9/8, third-gate omission controls')
