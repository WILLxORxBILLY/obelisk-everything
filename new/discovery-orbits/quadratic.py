"""All first choices, their native quotient and the anchor task."""
import sys,os,json,itertools,time,statistics,math,random,ast
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import Core,Span,native,OUT,dump,pack,bits
H='model Choices {\n port [a,b]\n compare = [2,1]\n}\n'
def dual(m,x):
    return ((x&((1<<m)-1))<<m)^(x>>m)
def dot(a,b):return (a&b).bit_count()&1
def plane(a,b):return tuple(sorted((a,b,a^b)))
def polar(m,a,b):
    return dot(dual(m,a),b)
def planes(m):
    for a in range(1,1<<(2*m)):
        for b in range(a+1,1<<(2*m)):
            if b<a^b:yield (a,b,a^b)
def residual_rank(m,a,b):
    return len(Span(dual(m,1<<i)^((a>>i&1)*b)^((b>>i&1)*a) for i in range(2*m)))
def expr(f,vals):
    def run(t):
        op=t.func.id
        if op=='read':return vals[t.args[0].value]
        if op=='bit':return t.args[0].value
        x,y=map(run,t.args)
        return x^y if op=='other' else x&y
    return run(ast.parse(f,mode='eval').body)
def algebra(m,P):
    src=[H]
    for j in range(2*m):
        for h,name in enumerate(['a','b']):
            src.append(f'read {name}{j} = ['+','.join(str(row[h]>>j&1) for row in P)+']')
    for u,name in enumerate(['l','r']):
        parts=[f'change(a{i+u*m},b{i+(1-u)*m})' for i in range(m)]
        while len(parts)>1:parts[:2]=['other('+','.join(parts[:2])+')']
        src.append(f'read {name} = {parts[0]}')
    src+=['read joint = other(l,r)','read zero = other(l,l)','outcome = force(zero,0,joint)','prove force(zero,0,joint,"free")']
    v=native('Polar'+str(m),'\n'.join(src)+'\n')['values']
    # Quotient by the two parity readings. Each decision-class label is independently priced by residual rank.
    profiles=list(dict.fromkeys(zip(v['l'],v['r'])))
    assert len(profiles)==4
    prices=[int(residual_rank(m,a,b)<2*m) for a,b,_ in P]
    by={}
    for p,y in zip(zip(v['l'],v['r']),prices):
        assert by.setdefault(p,y)==y
    x,y=zip(*profiles)
    src=H+f'read u = {list(x)}\nread v = {list(y)}\nread gain = {[by[p] for p in profiles]}\n'
    src+='''read none = other(u,u)
form = derive([u,v],gain)
refute covers(none,gain)
refute covers(u,gain)
refute covers(v,gain)
prove covers([u,v],gain)
prove derive([u,v],gain)
prove force(none,0,gain,"free")
'''
    r=native('Rule'+str(m),src)
    f=r['values']['form']['expr']
    table={p:expr(f,p) for p in profiles}
    labels=[table[p] for p in zip(v['l'],v['r'])]
    assert labels==prices==v['joint']
    return [p for p,b in zip(P,labels) if b],f
def anchor(c,m,N):
    def task(name,n):
        rows=list(range(n));k=(n-1).bit_length()
        res=c(name,records=[0]*n,targets=rows,probes=[[(i>>j)&1 for i in rows] for j in range(k)])['repair']
        assert res['sufficient'] and res['minimum']==k
        return res['minimum']
    if N<=512:return [task('labels'+str(m),N)]
    # A radix-256 code, verified on its high alphabet, full low alphabet and final partial block.
    high=task('blocks',(N+255)//256);low=task('low',256)
    tail=task('tail',N%256) if N%256 else low
    assert high+low==(N-1).bit_length()
    return [high,low,tail]
def orbit_check(m,P,good):
    W=set(good);union={x:x for x in P}
    def root(p):
        while union[p]!=p:
            union[p]=union[union[p]];p=union[p]
        return p
    n=1<<(2*m)
    def q(x):return dot(x&((1<<m)-1),x>>m)
    moved=set()
    for z in range(1,n):
        tr=[i^(z if polar(m,i,z) else 0) for i in range(n)]
        correction=pack(q(tr[1<<i])^q(1<<i) for i in range(2*m))
        assert all(q(tr[i])^q(i)==dot(i,correction) for i in range(n))
        for p in P:
            t=plane(tr[p[0]],tr[p[1]])
            assert (p in W)==(t in W)
            if t!=p:moved.add(p)
            i,j=root(p),root(t)
            if i!=j:union[i]=j
    assert len(moved)==len(P) and len({root(p) for p in P})==2
    return (n-1)*len(P)
def benchmark(m,P):
    # Same all-plane classification task. Both produce a full ordered Boolean mask.
    records=[[],[]]
    for i in range(11):
        for j in [i%2,1-i%2]:
            start=time.perf_counter_ns()
            if j: val=[polar(m,a,b) for a,b,_ in P]
            else:ref=[int(residual_rank(m,a,b)<2*m) for a,b,_ in P]
            records[j].append(time.perf_counter_ns()-start)
        assert ref==val
    return records
def main():
    c=Core();out=[];ts={}
    for m in [2,3,4]:
        t=time.perf_counter()
        P=list(planes(m));r=time.perf_counter()
        good,f=algebra(m,P);u=time.perf_counter()
        N=len(good);M=1<<(2*m)
        assert N==(M-1)*M//12 and len(P)==(M-1)*(M-2)//6
        code=anchor(c,m,N);v=time.perf_counter()
        n=orbit_check(m,P,good);w=time.perf_counter()
        samples=benchmark(m,P)
        ts[m]=dict(generate=r-t,nativeAndRank=u-r,anchors=v-u,transport=w-v,ns=samples,
            medians=list(map(statistics.median,samples)))
        out.append(dict(m=m,planes=len(P),optimal=N,isotropic=len(P)-N,examples=good[:3],bits=(N-1).bit_length(),repair=code,formula=f,transports=n))
        print(out[-1],ts[m]['medians'],flush=True)
    c.close()
    dump('quadratic.json',out);dump('timing.json',ts)
if __name__=='__main__':main()
