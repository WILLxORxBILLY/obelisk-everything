"""Joint pulse support, affine acquisitions and exact 128-state loading."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from autonomy import bit,parity,solve
from search import basis,span,codes,conflict,step,save
from native import run,array,plus
import json
from itertools import combinations
X=json.loads(Path('../joint/origin.json').read_text())['X']
V=range(512)
Z=range(128)
K=[x+64*X[(j+1)%512] for j,x in enumerate(X)]
T=[i%128 for i in V]
advance=[(i+1)%512 for i in V]
pulse=[int(i==125) for i in T]
def profile():
    safe=set(range(4096))-{K[i]^K[j]for i,j in combinations(V,2)if T[i]!=T[j]}
    u={()}
    safeSpaces=[]
    while u:
        safeSpaces.append(sorted(u))
        u={basis(c+(v,))for c in u for v in safe if v not in span(c)and all(x^v in safe for x in span(c))}
    assert list(map(len,safeSpaces))==[1,35,25,4]
    masks=[]
    for c in safeSpaces[-1]:
        assert all(i.bit_count()==1 for i in c)
        m=4095^sum(c)
        assert len({x&m for x in K})==512
        masks.append(m)
    m=2859
    u=[x&m for x in K]
    assert pulse==[int(x in {41,778,2088,2827})for x in u]
    assert conflict(u,T)==[0,349] and conflict(X,T)==[0,8]
    assert len(set(X))==64
    assert conflict(T,step(T,advance)) is None
    print('affine kernel counts',list(map(len,safeSpaces)),'minimum masks',sorted(masks),'all injective')
    print('Seven-wire collision',conflict(u,T),'pulse',conflict(pulse,step(pulse,advance)),'pulse counts',[pulse.count(0),pulse.count(1)])
    return sorted(masks),safeSpaces
def invariant(m):
    # Retain simultaneous column and its shift difference during elimination.
    d={}
    good=[(1<<512)-1]
    stats=[]
    twins=[]
    for k in range(1,8):
        for z in range(1,4096):
            if z&m!=z or z.bit_count()!=k:continue
            v=sum((x&z==z)<<i for i,x in enumerate(K))
            w=(v^(v>>128))&((1<<384)-1)
            while w and w.bit_length() in d:
                a,b=d[w.bit_length()]
                w^=a
                v^=b
            if w:d[w.bit_length()]=w,v
            else:good.append(v)
        b=basis(good)
        r=codes(b,128)
        if m==4095 and k==3:
            assert {j for j in Z if r[j]!=r[0]}=={55}
        stats.append((len(b),len(set(r))))
        twins.append(conflict(r,Z))
        if stats[-1][0]==128:break
    assert stats==([(1,1),(1,1),(2,2),(27,128),(128,128)] if m==4095 else
                   [(1,1),(1,1),(1,1),(8,8),(17,124),(92,128),(128,128)])
    print(m,stats,'first twins',twins)
    return dict(stats=stats,twins=twins)
def factor(a,n,mask,detail=False):
    # ANF coefficient of left monomial i is an output-vector polynomial on the right.
    right=(1<<n)-1-mask
    basisCost=(1<<mask.bit_count())+(1<<right.bit_count())-n-2
    def masks(x):
        allbits=x
        while x:
            yield x
            x=(x-1)&allbits
    P=sorted(masks(mask))
    Q=sorted(masks(right))
    assert (len(P)+1)*(len(Q)+1)==len(a)
    price=basisCost
    rows=[]
    for i in P:
        signals=[sum(bit(a[i|j],h)<<k for k,j in enumerate(Q)) for h in range(7)]
        B=basis(signals)
        price+=len(B)
        if detail:
            cols=span(B)
            rows.append((i,B,[cols.index(t)for t in signals]))
    return dict(cost=price,axes=mask,rows=rows,left=P,right=Q) if detail else (price,mask)
def compile_split(a):
    n=(len(a)-1).bit_length()
    _,m=min(factor(a,n,i)for i in range(1,len(a)-1))
    d=factor(a,n,m,True)
    # Re-expand every mixed coefficient independently.
    for i,B,C in d['rows']:
        for j,k in enumerate(d['right']):
            assert sum(bit(span(B)[v],j)<<t for t,v in enumerate(C))==a[i|k]
    return d
def design(m):
    sensors=[p for p in range(12) if bit(m,p)]
    keys=[sum(bit(x,p)<<j for j,p in enumerate(sensors))for x in K]
    assert sorted(keys)==list(V)
    def coeff(z):
        h=0
        for i,y in enumerate(keys):
            if y&z==y:h^=1<<(i%128)
        return h
    B=basis(coeff(z)for z in V if z.bit_count()>6)
    A=[sum((bit(i,j+4) and i%16==r)<<i for i in Z)for r in range(16)for j in range(3)]
    L=solve([(v,0) for v in B],A)[1]
    assert len(B)==36 and len(L)==12
    I=[x for x in span(L) if all(x>>(3*r)&7 for r in range(16))]
    ok=set(I)
    def f(x,i):return parity(i>>4,(x>>(3*(i%16)))&7)
    for v,w in combinations(I,2):
        if v^w not in ok:continue
        c=[i%16+(f(v,i)<<4)+(f(w,i)<<5) for i in Z]
        pairs=[(sum(1<<i for i,x in enumerate(c)if x==j),1) for j in range(64)]
        assert all(p.bit_count()==2 for p,_ in pairs)
        t=solve([(b,0)for b in B]+pairs,[1<<j for j in Z])
        if t:break
    else:raise AssertionError('missing code')
    names=[x+64*bit(t[0],j)for j,x in enumerate(c)]
    assert sorted(names)==list(Z)
    def anf(y):
        a=y[:]
        for j in range((len(a)-1).bit_length()):
            for i in range(len(a)):
                if bit(i,j):a[i]^=a[i^(1<<j)]
        return a
    def recipe(y):
        a=anf(y)
        assert anf(a)==y
        needed={i for i,x in enumerate(a)if x}
        for i in sorted(range(len(a)),reverse=True):
            if i in needed:needed.add(i&(i-1))
        return dict(anf=a,split=compile_split(a),products=[i for i in sorted(needed)if i.bit_count()>1],
                    degrees=[max(i.bit_count()for i,x in enumerate(a)if bit(x,j))for j in range(7)])
    enc=recipe([names[keys.index(i)%128]for i in V])
    update=recipe([names[(names.index(i)+1)%128]for i in Z])
    assert max(enc['degrees'])==6
    print('factored',enc['split']['cost'],update['split']['cost'])
    print(m,'load',len(enc['products']),enc['degrees'],'update',len(update['products']),update['degrees'])
    return dict(sensors=sensors,labels=names,load=enc,update=update,choice=[v,w,t[0]])
def program(d):
    out=['# Resident context = one step of the phase tape. Only the chosen adjacent wires enter load.',
         'model Tape { case 512 }']
    def read(k,v):
        out.append('read '+k+' = '+(v if isinstance(v,str)else array(v)))
        return k
    def terms(p,x,r):
        q={0:'one',**{1<<i:z for i,z in enumerate(x)}}
        d=r['split']
        for m in d['left']+d['right']:
            if m not in q:
                u=m&-m
                q[m]=read(p+str(m),'change('+q[u]+','+q[m-u]+')')
        outputs=[[q[i]for i in q if bit(r['anf'][i],j)]for j in range(7)]
        for i,B,C in d['rows']:
            for t,b in enumerate(B):
                v=plus(q[m]for k,m in enumerate(d['right'])if bit(b,k))
                g=read(p+'a'+str(i)+'k'+str(t),'change('+q[i]+','+v+')')
                for j,c in enumerate(C):
                    if bit(c,t):outputs[j].append(g)
        return [read(p+'b'+str(j),plus(v))for j,v in enumerate(outputs)]
    read('one',[1]*512)
    read('raw',X)
    read('small',[i&2859 for i in K])
    read('residue',T)
    read('start',[int(i==0) for i in T])
    read('pulse',pulse)
    read('later',step(pulse,advance))
    out+=['refute covers(raw,residue)','refute covers(small,residue)','prove covers(small,pulse)',
          'prove force(small,'+str(K[0]&2859)+',start,"free")','refute covers(pulse,later)','prove force(pulse,0,later,"free")']
    x=[read('x'+str(i),[bit(a,i)for a in K])for i in d['sensors']]
    y=terms('g',x,d['load'])
    z=terms('h',y,d['update'])
    out+=['prove covers('+array(x)+',residue)','prove covers(residue,'+array(y)+')',
          'prove covers('+array(y)+',residue)','prove covers('+array(y)+','+array(z)+')']
    for j in range(7):
        b=read('want'+str(j),[bit(d['labels'][(i+1)%128],j)for i in V])
        out+=['prove force(one,1,other('+b+','+z[j]+'),0)']
    for j in Z:
        out+=['prove force('+array(y)+','+str(j)+',pulse,'+str(pulse[j])+')']
    return '\n'.join(out)+'\n'
def main():
    masks,safe=profile()
    ranks={m:invariant(m) for m in masks+[4095]}
    designs={m:design(m) for m in masks}
    d=designs[1503]
    val,receipt=run(Path(sys.argv[1]).resolve(),'Tape',program(d))
    for p,offset in [('g',0),('h',1)]:
        for j in range(7):
            assert val[p+'b'+str(j)]==[bit(d['labels'][(i+offset)%128],j)for i in V]
    assert receipt['cost']['checker']==sum(d[k]['split']['cost']for k in ['load','update'])
    save('tape.json',dict(safe=safe,keys=K,ranks=ranks,designs=designs,native=receipt))
if __name__=='__main__':main()
