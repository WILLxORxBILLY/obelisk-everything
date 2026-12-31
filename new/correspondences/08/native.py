"""Emit declared contact histories. All tests and products operate on measured versions."""
import sys,subprocess,json,tempfile,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from dense import *
from collections import Counter
import random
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
from checks import rotate,mmv

def program(r,w,route,ghost=False):
    # Even-dimensional data space with B=I+11^t, plus paired tag planes.
    # Physical event versions are arguments only to the native program.
    n=len(w);c=(1<<r)-1
    ax=['p'+str(i) for i in range(r)]
    a=['a'+str(i) for i in range(n)]
    f=['f'+str(i) for i in range(n)]
    v=axes(r)+[c]+[x|1<<(r+2*i) for i,x in enumerate(w)]+[1<<(r+2*i+1) for i in range(n)]
    def pair(x,y):
        i=x>>r;j=y>>r
        return dot(x&c,y)^dot(x,c)*dot(y,c)^dot((i&0x5555555555555555)<<1,j)^dot((j&0x5555555555555555)<<1,i)
    table=[[pair(x,y) for x in v] for y in v]
    if ghost:
        # A private alternating extension contributes the discrepancy, invisible on axes.
        for i,j in combinations(range(n),2):
            if dot(w[i],w[j]):
                table[r+1+i][r+1+j]^=1;table[r+1+j][r+1+i]^=1
    p=Program(ax+['u']+a+f,table)
    zero=p.C(ax[0],ax[0]);one=p.C(ax[0],ax[1]);alive=one
    seen=[zero]*n;live=f.copy();copies=f.copy();undo=[]
    for requested,j in route:
        before=live.copy();bank=live if j>=0 else copies;k=j if j>=0 else -1-j
        bank[k]=p.T(a[k],bank[k]);undo.append((bank,k))
        # No destination or expected chart reaches the acceptance circuit.
        hits=[p.X(p.C(u,x),p.C(u,y)) for u,x,y in zip(f,before,live)]
        match=[p.A(one if i==requested else zero,x) for i,x in enumerate(hits)]
        fresh=p.fold(p.X,[p.A(t,p.X(one,s)) for s,t in zip(seen,match)])
        alive=p.A(alive,fresh)
        seen=[p.X(t,s) for s,t in zip(seen,match)]
    receipt=p.A(alive,p.fold(p.A,seen))
    delta=[p.X(x,y) for x,y in zip(f,live)]
    par=[p.C('u',x) for x in delta]
    raw=[p.X(p.C(e,x),b) for x,b in zip(delta,par) for e in ax]
    rel=[p.X(p.C(x,y),p.A(b,d)) for x,b in zip(delta,par) for y,d in zip(delta,par)]
    # Echo inverse, retained intermediate and full diagnostic checks.
    for bank,k in reversed(undo):bank[k]=p.T(a[k],bank[k])
    restored=[p.X(x,y) for x,y in zip(f+f,live+copies)]
    diff=[p.C(u,x) for x in restored for u in ax+a+f]
    return p.done([receipt]+raw+rel+diff),dict(p.n)

def execute(src):
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Proof.obl';path.write_text(src)
        r=subprocess.run([sys.argv[1],'run',str(path)],capture_output=True,text=True)
        assert r.returncode==0,(r.stdout[:440],r.stderr[:440])
        data=json.loads(r.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(src.encode()).hexdigest()
        return data['result']['values']['observed']
def decode(r,n,z):
    need(z[0],'contact')
    def words(start,d):
        return [sum(z[start+d*i+j]<<j for j in range(d)) for i in range(n)]
    w=words(1,r);g=words(1+r*n,n)
    need(not any(z[1+n*(n+r):]),'inverse')
    return compile_table(r,w,g),w,g
def main():
    run=len(sys.argv)>1
    dig=hashlib.sha256();r=8
    f=rotate(r,random.Random(801))
    alt=f[5:]+[combine(f,x) for x in range(32) if x.bit_count() in (3,5)]
    inv=[combine(f,x) for x in [1,2,8,11,31,47,52,59]]+f[6:]
    wrong=[f[0]^f[1]^f[2]]+f[1:]
    for what,w in [('dense',f),('double',f+[13,13]),('six',alt),('nonframe',inv),
                   ('swap',f),('copy',f),('extra',f),('malformed',wrong),('ghost',wrong)]:
        route=list(enumerate(range(len(w))))
        if what=='swap':route[:2]=[(0,1),(1,0)]
        if what=='copy':route[0]=(0,-1)
        if what=='extra':route+=route[:1]*2
        src,bill=program(r,w,route,what=='ghost')
        dig.update(src.encode())
        if what in ('six','ghost'):
            p=Path(what+'.obl')
            if '--write' in sys.argv:p.write_text(src)
            assert p.read_text()==src
        if not run:continue
        z=execute(src);dig.update(bytes(z))
        assert not any(z[1+len(w)*(r+len(w)):])
        try:
            out,W,G=decode(r,len(w),z)
            assert W==w
            if what=='ghost':
                assert G!=gram(W) and G==axes(r) and gram(out)!=axes(r)
                try:compile_words(r,W,mmv=mmv)
                except Reject:pass
                else:raise AssertionError('false raw acceptance')
                print('ghost invalid contract, table fooled, raw Gram rejected')
            else:
                assert what in ('dense','double','six')
                assert G==gram(W) and sorted(out)==sorted(f)
                assert all(mul(out,x,y)==mul(w,x,y) for x,y in product(axes(r),repeat=2))
                print(what,'released',sorted(out),'terms',len(w),'bill',bill)
        except Reject as e:
            assert what in ('nonframe','swap','copy','extra','malformed')
            print(what,'rejected',e)
    print('execution' if run else 'sources',dig.hexdigest())
if __name__=='__main__':main()
