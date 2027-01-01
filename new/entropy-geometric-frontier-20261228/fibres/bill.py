"""Fair P6 assignments with truthful, phase-bound edit receipt."""
from fractions import Fraction as Q
from pathlib import Path
from math import comb,prod,gcd,log2
from functools import lru_cache
from itertools import product
import json
assert __debug__
data=json.load(open('packet.json'));raw=data['panels']['raw'];N=raw['N']
@lru_cache(None)
def gain(i,j):
    return (Q(4*i*j,i+j) if i+j else Q(0),Q((i+j)**(i+j),i**i*j**j))
def put(d,k,item):
    if k not in d or item[0]>d[k][0]:d[k]=item
def band(a,b,t):
    u={};c={};qty=0;opt=0;ties=set()
    assert gcd(a,b,t)==2
    for z in range(t+1):
        for i in range(max(0,z+a-t),min(z,a)+1):
            for j in range(max(0,z+b-t),min(z,b)+1):
                cells=[[i,j],[z-i,z-j],[a-i,b-j],[t-a-z+i,t-b-z+j]]
                k=2*z+a+b-2*(i+j)
                if k==abs(a-b):qty+=1;opt+=comb(a,i)*comb(b,j)*comb(t-a,z-i)*comb(t-b,z-j)
                U,C=zip(*(gain(*p)for p in cells))
                q=sum(U);r=prod(C)
                old=tuple(map(gain,(a,t-a),(b,t-b)))
                assert q<=old[0][0]+old[1][0] and r<=old[0][1]*old[1][1]
                eq=q==old[0][0]+old[1][0]
                assert eq==(r==old[0][1]*old[1][1])==(i*t==a*z and j*t==b*z)
                if eq:ties.add((k,z))
                put(u,k,(q,[[z,i,j]]));put(c,k,(r,[[z,i,j]]))
    assert qty==5 and len(ties)==3
    return u,c,qty,opt,ties
def combine(banks,mult):
    d={0:(Q(int(mult)),[])}
    for b in banks:
        nxt={}
        for (k,(x,A)),(j,(y,B))in product(d.items(),b.items()):
            put(nxt,k+j,(x*y if mult else x+y,A+B))
        d=nxt
    return d
blocks=[(i,3-i,j,N[i][j]+N[3-i][j])for i in (0,1)for j in (0,2)]
U,C,mats,assign,ties=zip(*(band(N[i][j],N[i][j+1],t)for i,l,j,t in blocks))
u=combine(U,False);c=combine(C,True)
assert set(u)==set(c)==set(range(16,497,2))
target=Q(42671,42840)
best=min(k for k,r in u.items()if r[0]==target*512)
assert best==sum(min(k for k,v in t)for t in ties)==248
assert sum(min(k for k,v in t if 0<v<b[-1]) for t,b in zip(ties,blocks))==256
def certify(opt):
    sel=[0]*512
    rows=[x[:] for x in raw['keys']]
    for (i,l,j,t),(z,r,s)in zip(blocks,opt):
        for h,cur in enumerate([r,s]):
            for row,n in [(i,N[i][j+h]-cur),(l,z-cur)]:
                bins=[a for a,(x,y)in enumerate(raw['keys'])if (x,y)==(row,j+h)]
                assert 0<=n<=len(bins)
                for a in bins[:n]:rows[a][0]=3-row;sel[a]=1
    out={};both={}
    for a,((x,y),e,b)in enumerate(zip(rows,sel,data['S'])):
        assert raw['keys'][a]==[3-x if e else x,y]
        out[x,y//2]=out.get((x,y//2),0)+b
        both.setdefault((x,y//2,e),[0,0])[int(b<0)]+=1
    assert not any(out.values())
    v,z=zip(*(gain(*p)for p in both.values()))
    return sum(sel),sum(v),prod(z),sel
rows=[]
for k in sorted(u):
    v,x=u[k];r,y=c[k];i,a,b,_=certify(x);j,h,o,_=certify(y)
    assert k==i==j and a==v and o==r
    rows.append(dict(k=k,U=str(v/512),C=(log2(r.numerator)-log2(r.denominator))/512,Uplan=x,Cplan=y,matched=b==r or h==v))
assert next(r for r in rows if r['k']==248)['U']=='42671/42840'
print('Minimum edit tables',prod(mats),'named assignments',prod(assign),'selected common optima',sum(r['matched']for r in rows))
for k in [16,18,20,100,248,256]:
    r=rows[(k-16)//2];print(k,r['U'],round(r['C'],12),r['Uplan'])
print('All 241 bills and 482 optimal plans reconstructed on the 512 original occurrences')
assert all(r["matched"]for r in rows)
plans={'low':u[16][1],'least':u[248][1],'full':[[T//2,N[i][k]//2,N[i][k+1]//2]for i,l,k,T in blocks]}
assert certify(plans['full'])[:3]==(256,u[256][0],c[256][0])
edits={k:certify(x)[3]for k,x in plans.items()}
Path('bill.json').write_text(json.dumps(dict(edits=edits,blocks=blocks,rows=rows,tables=prod(mats),assignments=str(prod(assign))),separators=(',',':'))+'\n')
# The flag is an attached input. Its native readback uses no answer lookup.
program=['model Edited { case 512 }']
def add(name,v):program.append('read '+name+' = ['+','.join(map(str,v))+']')
for name,bit in [('x',0),('y',1)]:add(name,[i>>bit&1 for i,j in raw['keys']])
add('J',[j//2 for i,j in raw['keys']])
for i in [0,1,4,5]:add('t'+str(i),[v>>i&1 for v in data['X']])
program+=['read sign = other(other(t0,t1),other(t4,t5))','read zero = other(x,x)']
for r,E in enumerate(edits.values()):
    e,n,o,a,b=[l+str(r)for l in 'enoab']
    add(e,E)
    program += [f'read {n} = other(x,{e})',f'read {o} = other(y,{e})',
                f'read {a} = other({n},{e})',f'read {b} = other({o},{e})',
                f'prove force(zero,0,other(x,{a}),0)',f'prove force(zero,0,other(y,{b}),0)',
                f'prove covers([{n},{o},J,{e}],x)',f'prove derive([{n},{o},J,{e}],y)',
                f'refute covers([{n},{o},J],sign)',f'refute covers([{n},{o},J,{e}],sign)']
    cells={}
    for t,(i,j)in enumerate(raw['keys']):
        z=(i^(3*E[t]),j//2,E[t]);cells.setdefault(z,set()).add(int(data['S'][t]<0))
    for k,w in enumerate(cells.values()):
        v=str(next(iter(w)))if len(w)==1 else '"free"'
        program.append(f'prove force([{n},{o},J,{e}],{k},sign,{v})')
    program.append(f'prove force([{n},{o},J,{e}],{len(cells)},sign,"infeasible")')
    print('Bill',sum(E),'joint cells',len(cells),'pure',sum(len(w)==1 for w in cells.values()))
Path('Flag.obl').write_text('\n'.join(program)+'\n')
