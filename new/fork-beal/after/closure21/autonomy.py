"""Reprice the autonomous bit on the exact entropy E6 partition."""
from pathlib import Path
from itertools import combinations
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from search import save,bycol,basis,span,conflict,step,codes
P=json.loads(Path('front.json').read_text())
T=P['T']
D=P['D']
L=P['best']['labels']
V=range(64)
X=bycol(V,6)
ones=(1<<64)-1
tag=bycol(T,4)
def bit(w,i):return (w>>i)&1
def parity(a,b):return (a&b).bit_count()%2
def col(f):return sum(f(i)<<i for i in V)
def mon(a):return col(lambda i:int((a&i)==a))
def equations(labels,update=True):
    rows=[]
    for i,j in combinations(V,2):
        if T[i]!=T[j]:continue
        p=(1<<i)^(1<<j)
        if labels[i]==labels[j]:rows.append((p,1))
        if update:rows.append((p^(1<<D[i])^(1<<D[j]),0))
    return rows
def solve(rows,cols):
    d={}
    for pair,val in rows:
        z=sum(parity(pair,b)<<i for i,b in enumerate(cols))+(val<<len(cols))
        while z:
            p=(z&-z).bit_length()-1
            if p==len(cols):return None
            if p not in d:
                d[p]=z
                break
            z^=d[p]
    def lift(ass):
        for p in sorted(d,reverse=True):
            if parity(ass,d[p]):ass^=1<<p
        return ass&((1<<len(cols))-1)
    return lift(1<<len(cols)),[lift(1<<i)for i in range(len(cols))if i not in d]

def premise():
    # An attained 64-case chart, with phase multiplicities checked separately.
    def colmap(cols,x):
        v=0
        for k,c in enumerate(cols):
            if bit(x,k):v^=c
        return v
    assert D==[colmap([32,16,8,52,10,9],x)for x in V]
    assert T==[colmap([1,1,2,4,8,8],x)for x in V]
    assert len(set(D))==64 and not conflict(T,step(T,D)) and not conflict(L,step(L,D))
    old=json.loads(Path('../joint/origin.json').read_text())
    assert P['history']['labels']==old['records'][8]['labels']
    assert [old['X'].count(i)for i in V]==P['W']
    assert [[sum(P['W'][i]for i in V if L[i]==j and parity(51,i)==t)for t in [0,1]]for j in range(7)]==P['best']['rows']
def reduce_rows(rows):
    return [(x>>1,x&1)for x in basis((p<<1)^a for p,a in rows)]
def combo(rows,target):
    m=[w+v*(1<<64) for w,v in rows]
    s=solve([(1<<i,bit(target,i))for i in range(65)],m)
    assert s
    ans=[i for i in range(len(rows)) if bit(s[0],i)]
    u=0
    for i in ans:u^=m[i]
    assert u==target
    return ans
def extra(basiscols,h=0):
    # annihilate all differences of z + zD + h from the proposed toggle space
    u=solve([(b,0)for b in basiscols],[1<<j for j in V])[1]
    return [(sum(1<<D[j]for j in V if bit(z,j))^z,parity(h,z)) for z in u]
def lower():
    premise()
    history=equations(P['history']['labels'])
    old=combo(history,1<<64)
    r=equations(L)
    assert len(r)==125 and len(reduce_rows(r))==42
    assert len(set(zip(L,T)))==35 and conflict(list(zip(L,T)),V)==[0,51]
    assert [t for t in range(16)if len({L[x] for x in V if T[x]==t})==4]==[6]
    odd=combo(r,(1<<65)-1)
    affine=r+extra([ones,*tag])
    no=combo(affine,1<<64)
    assert not solve(r,[mon(i)for i in V if i!=63])
    assert solve(r,[1<<i for i in V])
    print('Forced odd support from',len(odd),'source equations. Affine update contradiction from',len(no),'equations. Historical sealed contradiction',len(old))
    return dict(public=L,tag=T,step=D,old=history,oldConflict=old,system=r,odd=odd,
                affineUpdateExtra=affine[len(r):],updateConflict=no)

from native import array,plus,run
import subprocess,tempfile
def discover():
    e=reduce_rows(equations(L)+extra([ones,*tag,*(a&b for a,b in combinations(tag,2))]))
    data=str(len(e))+'\n'+''.join(f'{a} {b}\n'for a,b in e)
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'find')
        subprocess.run(['g++','-std=c++17','-O3','solve.cpp','-o',exe],check=True)
        got=subprocess.check_output([exe,'142785','511'],text=True,input=data).strip()
        assert got=='142784\n4 50\n70 71\n249 1204\n307 42\n1006 268 704'
        return [list(map(int,r.split()))for r in got.splitlines()[1:]]
def evaluate(gs):
    g=list(X)+[0]*4+[ones]
    for i,(a,b,*w) in enumerate(gs):
        f=span(g)
        g[i+6]=(f[a]&f[b])^(f[w[0]] if w else 0)
    return g[10]
def increment(z):
    return col(lambda i:bit(z,i)^bit(z,D[i]))
def find_update(z):
    h=increment(z)
    F=span([*tag,ones])
    for a,b in combinations(range(1,16),2):
        v=(F[a]&F[b])^h
        if v in F:return [[a,b]],F.index(v)^32
def check(z,gates,c):
    nxt=col(lambda i:bit(z,D[i]))
    g=[*tag,ones]
    for a,b in gates:
        f=span(g)
        g.append(f[a]&f[b])
    assert span(g)[c]==increment(z)
    Z=codes([z],64)
    assert sum(Z)%2==1 and len(set(zip(L,T,Z)))==64
    r=list(zip(T,Z))
    assert not conflict(r,step(r,D)) and len(set(r))==31
    assert all(parity(z,p)==v for p,v in equations(L))
    print('z',z,'weight',sum(Z),'private',len(set(r)),'joint',len(set(zip(L,T,Z))),'update',gates,c)
    out=dict(z=Z,next=codes([nxt],64),products=gates,correction=c,
             increment=[bit(increment(z),T.index(t))for t in range(16)])
    if len(gates)==2:
        cols=[ones,*tag,z]+[a&b for a,b in combinations([*tag,z],2)]
        cert=solve([(b,0)for b in cols]+[(nxt,1)],[1<<j for j in V])
        assert cert and all(not parity(b,cert[0])for b in cols) and parity(nxt,cert[0])
        out['oddOnNext']=[i for i in V if bit(cert[0],i)]
    return out
def source(gs,variants):
    rows=[]
    for x in V:
        y=x
        slots=[]
        for _ in range(8):
            slots.append('a' if y&1 else 'o')
            y=D[y]
        assert x==y
        rows.append(array(slots))
    assert len(set(rows))==64
    out=['# Orbit code as in Entropy 42a. Public label supplied. Tag derived from six taps.','model Orbit {',
         ' port [a,b]',' compare = [[0,1],[1,0]]','}','o = other(a,a)','case ds = '+array(rows)]
    def read(k,val):
        out.append('read '+k+' = '+(val if isinstance(val,str)else array(val)))
        return k
    def lin(a,n):
        return plus(v for j,v in enumerate(n) if bit(a,j)) if a else 'zero'
    read('one',[1]*64)
    read('zero',[0]*64)
    read('pub',L)
    read('is51',[int(i==51)for i in V])
    raw=[read('x'+str(j),codes([b],64))for j,b in enumerate(X)]
    tags=[read('t'+str(j),lin(b,raw))for j,b in enumerate([3,4,8,48])]
    # the target is a joint inverse. No single input bit stands for the word.
    A='[braid([0,1,2,3,4,5,6])]'
    base=['pub',*tags]
    out+=['prove reuse(ds,pub,'+A+')','prove reuse(ds,'+array(tags)+','+A+')',
          'refute covers('+array(base)+','+array(raw)+')','prove force('+array(base)+',0,is51,"free")']
    for j,m in enumerate([8,4,10,1]):
        q=read('transport'+str(j),lin(m,tags))
        v=read('goal'+str(j),[bit(T[D[x]],j) for x in V])
        out.append('prove force(one,1,other('+q+','+v+'),0)')
    def build(p,bank,gates):
        for j,(a,b,*c) in enumerate(gates):
            q='change('+lin(a,bank)+','+lin(b,bank)+')'
            if c:q='other('+q+','+lin(c[0],bank)+')'
            bank[6+j if p=='g' else 5+j]=read(p+str(j),q)
        return bank
    bank=build('g',raw+['zero']*4+['one'],gs)
    for i,w in enumerate(variants):
        pre='u'+str(i)
        z='g4' if i==0 else read('alt',w['z'])
        h=build(pre,tags+['one','zero','zero'],w['products'])
        q=read(pre+'next','other('+z+','+lin(w['correction'],h)+')')
        chk=read(pre+'verify',w['next'])
        priv=array(tags+[z])
        joint=array(base+[z])
        out+=['prove covers('+joint+','+array(raw)+')','prove reuse(ds,'+priv+','+A+')',
              'prove compile(ds,'+priv+','+A+',31)','prove force(one,1,other('+q+','+chk+'),0)',
              'prove force('+joint+',0,is51,0)','prove force('+joint+',51,is51,1)']
        if not i:
            labels=list(dict.fromkeys(zip(L,T)))
            for j in V:
                test=read('event'+str(j),[int(x==j)for x in V])
                k=labels.index((L[j],T[j]))
                val='"free"' if list(zip(L,T)).count(labels[k])>1 else '1'
                out+=['prove force('+array(base)+','+str(k)+','+test+','+val+')',
                      'prove force('+joint+','+str(j)+','+test+',1)']
    split=read('split',[int(x in (12,63)) for x in V])
    read('wide','other(g4,split)')
    out+=['prove covers('+array(base+['wide'])+','+array(raw)+')',
          'prove reuse(ds,'+array(tags+['wide'])+','+A+')',
          'prove compile(ds,'+array(tags+['wide'])+','+A+',32)']
    return '\n'.join(out)+'\n'
def main():
    o=lower()
    gs=discover()
    z=evaluate(gs)
    v=check(z,*find_update(z))
    assert v['products']==[[6,11]] and v['correction']==38
    y=z^(1<<12)^(1<<63)
    assert all(parity(y,p)==v for p,v in equations(L))
    assert len(set(zip(T,codes([y],64))))==32
    o['wide']=codes([y],64)
    bad=[[63,1058],[103,32],[1152,54],[273,1027],[577,626,17]]
    w=check(evaluate(bad),[[12,10],[62,9]],106)
    o['controlGates']=bad
    o.update(gates=gs,variants=[v,w])
    vals,o['native']=run(Path(sys.argv[1]).resolve(),'Orbit',source(gs,[v,w]))
    assert vals['wide']==list(o['wide'])
    for i,u in enumerate([v,w]):
        assert vals['g4' if not i else 'alt']==list(u['z'])
        assert vals['u'+str(i)+'next']==list(u['next'])
    save('autonomy.json',o)
if __name__=='__main__':main()
