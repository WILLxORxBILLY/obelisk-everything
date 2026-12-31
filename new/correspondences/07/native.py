"""Emit declared contact histories. All tests and products operate on measured versions."""
import sys,subprocess,json,tempfile,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from census import *
class Program:
    def __init__(self,names,table):
        assert len(names)<=64
        self.lines=['model Boundary { port ['+','.join(names)+'] compare = '+str(table)+' }']
        self.n=Counter()
    def op(self,f,a,b):
        self.n[f]+=1
        key='s'+str(len(self.lines))
        if f=='compare':a,b='['+a+']','['+b+']'
        self.lines.append(f'{key} = {f}({a},{b})')
        return key
    def X(self,a,b):return self.op('other',a,b)
    def A(self,a,b):return self.op('change',a,b)
    def T(self,a,b):return self.op('turn',a,b)
    def C(self,a,b):return self.op('compare',a,b)
    def fold(self,fn,row):
        a,*rest=row
        for b in rest:a=fn(a,b)
        return a
    def done(self,out):
        return '\n'.join(self.lines+['read observed = ['+','.join(out)+']'])+'\n'

def aliases(add):
    a,b=families(3,add);r=len(a);n=r//2
    def half(x,y):return (((x>>n)&1)*parity(y%(1<<n)))^parity(((x>>n)&~1)&y)
    def B(x,y):return half(x,y)^half(y,x)
    dual=[next(x for x in range(1<<r) if sum(B(x,z)<<i for i,z in enumerate(a))==e) for e in a]
    names=['v'+str(i) for i in range(r)]+['d'+str(i) for i in range(r)]
    p=Program(names,[[B(x,y) for y in a+dual] for x in a+dual])
    src={v:names[i] for i,v in enumerate(a)}
    # Positive generation of the odd words via the common hub.
    witness=[]
    for v in sorted(set(b)-set(a)):
        u=src[1<<n]
        for t in [src[e] for e in a if e&v]+[src[1<<n]]:
            witness.append(p.C(u,t))
            u=p.T(t,u)
        src[v]=u
    def measures(w):
        cols=[[p.C(src[v],names[i+r]) for i in range(n)] for v in w if v<1<<n]
        # Compare all moment coefficients on the only varying block.
        out=[]
        for d in range(1,5):
            for t in combinations(range(n),d):
                out.append(p.fold(p.X,[p.fold(p.A,[row[i] for i in t]) for row in cols]))
        return out
    m1,m2=measures(a),measures(b)
    return p.done(witness+[p.X(x,y) for x,y in zip(m1,m2)]),len(witness),n

def rooted(w,route,r=6):
    # Local original f[j]. A diverted visit has a different writable register
    # even if it has the same value, comparison table, actor and terminal trace.
    n=len(w);d=r+2*n
    def pair(x,y):
        return parity((((x&0x55555555)<<1)^((x&0xaaaaaaaa)>>1))&y)
    P=axes(d);ports=['p'+str(i) for i in range(d)]
    a=['a'+str(i) for i in range(n)]
    v=P+[x^(1<<(r+2*i)) for i,x in enumerate(w)]
    p=Program(ports+a,[[pair(x,y) for y in v] for x in v])
    z=p.C('p0','p0');one=p.C('p0','p1')
    dual=[ports[i^1] for i in range(r)]
    f=[ports[r+2*i+1] for i in range(n)]
    live=f.copy();copies=f.copy()
    states=[z]*n;lo=hi=z
    valid=one
    undo=[];acts=[]
    for demand,j in route:
        before=live.copy()
        # Fixture writes one destination. Negative indices write a separate copy.
        bank=copies if j<0 else live
        k=-1-j if j<0 else j
        old=bank[k];bank[k]=p.T(a[k],old)
        delta=p.X(old,bank[k]);acts.append([p.C(u,delta) for u in dual])
        undo.append((bank,k))
        # The monitor gets the requested one-hot word and pre/during versions
        # of the original registers. It has no route label or destination input.
        ask=[one if demand==i else z for i in range(n)]
        hits=[p.C(u,p.X(x,y)) for u,x,y in zip(f,before,live)]
        matched=[p.A(q,h) for q,h in zip(ask,hits)]
        # Separate irreversible/rejecting monitor. Without an END, success is unavailable.
        fresh=p.fold(p.X,[p.A(m,p.X(one,s)) for m,s in zip(matched,states)])
        valid=p.A(valid,fresh)
        states=[p.X(s,m) for s,m in zip(states,matched)]
        hi=p.X(hi,lo);lo=p.X(lo,one)
    # Counter modulo four. All examples use n a multiple of four.
    assert n%4==0
    bound=p.fold(p.A,states+[p.X(one,lo),p.X(one,hi)])
    sticky=p.A(valid,p.fold(p.A,states))
    W=[[p.C(u,p.X(x,y)) for u in dual] for x,y in zip(f,live)]
    # Verify paired frame on the first r rows and cancellation on spare pairs.
    checks=[]
    for i in range(r):
        for j in range(r):
            t=W[i][j]
            if i//2==j//2:expected=one if i==j else z
            else:expected=W[(min(i,j)//2)*2][(max(i,j)//2)*2]
            checks.append(p.X(one,p.X(t,expected)))
    for i in range(r,n,2):
        checks.extend(p.X(one,p.X(x,y)) for x,y in zip(W[i],W[i+1]))
    chart=p.fold(p.A,checks)
    # One captured product, chart reuse on a fresh pair and an XOR target undo.
    def bits(x):return [one if x&e else z for e in axes(r)]
    def meet(table,x,y):
        def dot(q,t):return p.fold(p.X,[p.A(a,b) for a,b in zip(q,t)])
        mask=[p.A(dot(q,x),dot(q,y)) for q in table]
        return [dot(q,mask) for q in zip(*table)]
    X,Y=bits(17),bits(10)
    actual=meet(acts,X,Y)
    snap=meet(W[:r],X,Y)
    future=meet(W[:r],bits(5),bits(33))
    target=bits(43)
    changed=[p.X(x,y) for x,y in zip(target,future)]
    restored=[p.X(x,y) for x,y in zip(changed,future)]
    for bank,k in reversed(undo):bank[k]=p.T(a[k],bank[k])
    # Generator testing only. Full register restoration, including copies.
    diff=[p.C(u,p.X(x,y)) for x,y in zip(live+copies,f+f) for u in ports]
    safe=p.A(sticky,chart)
    release=[p.A(safe,k) for k in future]
    return p.done([bound,chart,p.A(bound,chart)]+actual+snap+future+changed+restored+sum(W,[])+[sticky,safe]+release+diff),dict(p.n)
def execute(src):
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Proof.obl';path.write_text(src)
        r=subprocess.run([sys.argv[1],'run',str(path)],capture_output=True,text=True)
        assert r.returncode==0,(r.stdout[:500],r.stderr[:500])
        data=json.loads(r.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(src.encode()).hexdigest()
        return data['result']['values']['observed']
def main():
    run=len(sys.argv)>1;write='--write' in sys.argv
    digest=hashlib.sha256()
    def case(src,name=None):
        if name:
            if write:Path(name).write_text(src)
            assert src==Path(name).read_text()
        digest.update(src.encode())
        if run:
            out=execute(src);digest.update(bytes(out));return out
    for add in (False,True):
        src,count,n=aliases(add)
        a=case(src,None if add else 'Exchange.obl')
        if run:
            split=sum(1 for d in range(1,4) for _ in combinations(range(n),d))
            assert all(a[:count]) and not any(a[count:count+split]) and any(a[count+split:])
            print('addition' if add else 'exchange','positive hits',count,'equal moments',split,'quartic discrepancies',sum(a[count+split:]))
    w=paired(6,5)+[16,16]
    honest=list(enumerate(range(8)))
    rows=[('honest',w,honest),('alternate',paired(6,3)+[16,16],honest[::-1]),
          ('pair-swap',w,[(0,1),(1,0)]+honest[2:]),('divert',w,[(0,-1)]+honest[1:]),
          ('skip',w,honest[:-1]),('extra-two',w,honest+honest[:1]*2),
          ('wrap-four',w,honest+honest[:1]*4),('false-chart',[w[0]^2]+w[1:],honest)]
    for name,columns,route in rows:
        src,bill=rooted(columns,route)
        a=case(src,'Root.obl' if name=='honest' else None)
        if not run:continue
        def word(i):return sum(v<<k for k,v in enumerate(a[i:i+6]))
        assert bool(a[0])==(name in ('honest','alternate','wrap-four','false-chart'))
        assert bool(a[2])==(name in ('honest','alternate','wrap-four'))
        assert bool(a[81])==(name in ('honest','alternate','false-chart'))
        assert bool(a[82])==(name in ('honest','alternate'))
        assert word(83)==(word(15) if a[82] else 0)
        assert not any(a[89:]) and word(27)==43
        raw=[columns[j if j>=0 else -1-j] for _,j in route]
        assert word(3)==mul(raw,17,10)
        if a[2]:
            assert [word(33+6*i) for i in range(8)]==columns
            assert word(9)==word(3) and word(15)==mul(columns,5,33) and word(21)==43^word(15)
        print(name,'events',len(route),'mod4 chart limited sticky safe',*a[:3],*a[81:83],'actual',word(3),'candidate',word(9),'reuse' if a[82] else 'blocked',word(15) if a[82] else '-')
        if name=='honest':print('source operators with instrumentation',bill)
    print('native' if run else 'generated',digest.hexdigest())
if __name__=='__main__':main()
