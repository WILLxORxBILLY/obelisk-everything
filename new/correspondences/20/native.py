"""Build both charts from the eight roots, and replay every transfer and its inverse."""
import sys,hashlib,tempfile,subprocess
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import *
def transport(g):
    if g==G:return list(range(256))
    basis=[]
    def visit(a,span):
        i=len(a)
        if i==8:return a
        for v in range(1,256):
            if v not in span and charge(v,g) and all(pair(t,v,g)==(G[i]>>j)&1 for j,t in enumerate(a)):
                w=visit(a+[v],span|{v^h for h in span})
                if w:return w
    basis=visit([],{0})
    phi=[functools.reduce(int.__xor__,(v for j,v in enumerate(basis)if x>>j&1),0)for x in range(256)]
    assert len(set(phi))==256 and all(charge(x)==charge(phi[x],g)and all(pair(x,y)==pair(phi[x],phi[y],g)for y in range(256))for x in range(256))
    return phi
def make(g):
    phi=transport(g)
    a=['model Transfer { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = '+str(g)+' }']
    avail={1<<i:'p'+str(i) for i in range(8)}
    counts=[]
    while len(avail)<120:
        counts.append(len(avail));old=list(avail)
        for x in old:
            for y in old:
                if x^y not in avail and pair(x,y,g):
                    k='u'+str(x^y)
                    a.append(f'{k} = turn({avail[x]},{avail[y]})');avail[x^y]=k
        assert len(avail)>len(old)
    print('basis',[phi[1<<i]for i in range(8)],'bank',counts+[len(avail)])
    term=lambda x:avail[phi[x]]
    def col(n,l):a.append('read '+n+' = '+str(l))
    col('blank',[0]*32)
    for h in range(2):col('head'+str(h),[(i//8>>h)&1 for i in range(32)])
    for j in range(3):
        col('datum'+str(j),[(i>>j)&1 for i in range(32)])
        col('shade'+str(j),[(I.index(v)>>j)&1 for v in labels])
    # The first colour pin varies on head 0. An absent class is not a refusal.
    a+=['refute covers([head0,head1],shade0)','prove force(blank,0,shade0,"free")',
        'prove force(blank,1,shade0,"infeasible")',
        'prove force(shade0,0,shade0,0)','prove force(shade0,1,shade0,1)',
        'prove derive([head0,head1,shade0,shade1,shade2],datum0)']
    def case(n,expressions):a.append('case '+n+' = ['+','.join(expressions)+']')
    # The active row selector is read from the current target and the observed counterpart.
    for rev in range(2):
        L=[row[::-1] if rev else row for row in rows]
        current=[[term(t)for t in z[0]]for z in L]
        for j in range(3):
            i=1-j%2;prefix=f'r{rev}j{j}'
            for n,z in enumerate(L):
                p=z[j];act=maps[rev][p[i],p[1-i]]
                current[n][i]=f'turn({term(act)},{current[n][i]})'
            case(prefix,[v[i]for v in current])
            for h,t in enumerate([1<<k for k in range(8)]+[71,221]):
                name=prefix+'p'+str(h)
                col(name+'w',[B(t,z[j+1][i])for z in L])
                a.append(f'read {name}e = other(compare({term(t)},{prefix}),{name}w)')
                a.append(f'prove force(blank,0,{name}e,0)')
    return ('\n'.join(a)+'\n').encode()
def replay(code,neg):
    if neg:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory()as t:
        p=Path(t)/'Transfer.obl';p.write_bytes(code)
        r=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
        assert r.stdout,r.stderr[:500]
        b=json.loads(r.stdout)['payload']
        assert b['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        x=b['result'];fail=[i for i,a in enumerate(x['judgments'])if not a['satisfied']]
        assert fail==([0]if neg else [])and r.returncode==2*neg,(fail,r.stderr[:300])
        assert all(x['values'][f'r{v}j{j}p{h}e']==[0]*32 for v,j,h in itertools.product(range(2),range(3),range(10)))
        print('Rust',r.returncode,len(x['judgments']),'judgments, failed',fail,'leaves',x['occurrences']['total_leaf_occurrences'])
if __name__=='__main__':
    for c,g in [('E',G),('U',U)]:
        s=make(g);p=Path(c+'.obl')
        if '--write'in sys.argv:p.write_bytes(s)
        assert p.read_bytes()==s
        if '--run'in sys.argv:
            for neg in (False,True):replay(s,neg)
