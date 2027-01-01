"""Rebuild the archived sign and the return contrast on every phase."""
from collections import Counter
from pathlib import Path
from fractions import Fraction as Q
from math import log2
import csv,json
assert __debug__
read=lambda path:json.loads(Path(path+'.json').read_text())
g=read('../gate/centre');H=read('append/data');L=read('../rollback/ledger')['laws']
X=read('../marked/data')['X'];mask=lambda m:[(x&m).bit_count()%2 for x in X]
S=[1-2*x for x in mask(51)]
packet=list(csv.DictReader(open('../marked/packet.csv')))
assert len(packet)==4382 and len({r['name']for r in packet})==294
assert Counter((r['original'],r['weight'])for r in packet[:286])=={('1','512'):269,('-1','512'):17}
for k in range(8):
    rows=packet[286+512*k:798+512*k]
    assert [int(r['phase'])for r in rows]==list(range(512))
    assert [int(r['X6'])for r in rows]==X
    assert [int(r['four_slide'])for r in rows]==S
    assert {r['name']for r in rows}=={str(286+k)} and {r['weight']for r in rows}=={'1'}
    raw=[int(r['raw_rank'])for r in rows]
    assert sorted(raw)==list(range(512))
    assert [int(r['original'])for r in rows]==[(-1)**j for j in raw]
    assert all(mask(1<<k)==[r%2 for r in raw[t:]+raw[:t]]for k,t in enumerate((0,4,2,8,6,10)))
assert len({r['leaves']for r in packet[286:]})==4096
def inv(w):
    return (-1)**sum(i>j for k,i in enumerate(w)for j in w[k+1:])
assert [inv(g['words'][i])for i in H['original']]==S
assert sum(S)==0
def f(m):
    return sum(-p*log2(p)for p in ((1-m)/2,(1+m)/2)if p)
def coords(cells):
    size=sum(n for n,c in cells);assert size==512 and sum(c for n,c in cells)==0
    u=1-sum(Q(c*c,n)for n,c in cells if n)/size
    r=Q(36,49)+Q(4,147)*u
    C=sum(n*f(c/n) for n,c in cells if n)/size
    assert (3*r*r==64*(r-Q(36,49)))==(u==1)
    return dict(U=str(u),C=C,r2=str(r),biasRank=sum(c!=0 for n,c in cells))
def analyse(N):
    a=[1,-1,-1,1]
    rows=[];cells=[];loss=Q(0);D=[]
    for b,(s,t,u,v)in zip(a,N):
        A=s+t;B=u+v;x=s-t;y=u-v
        D.append([x,y])
        rows.append([A+B,b*(x-y)])
        cells.extend([[A,b*x],[B,-b*y]])
        if A*B:loss+=Q((x*B+y*A)**2,A*B*(A+B))
    assert D[0]==[-x for x in D[3]]and D[1]==[-x for x in D[2]]
    assert [[N[i][j]+N[k][j]for j in range(4)]for i,k in [(0,3),(1,2)]]==[[58,58,70,70],[70,70,58,58]]
    det=D[0][0]*D[1][1]-D[0][1]*D[1][0]
    r4=2+int(any(map(any,D)))+int(det!=0)
    r6=2+sum(any(c)for c in zip(*D))
    b4=coords(rows);b6=coords(cells)
    assert Q(b4['U'])-Q(b6['U'])==loss/512
    assert (b6['U']=='1')==(r4==2)==(r6==2)
    return dict(N=N,D=D,ranks=[r4,r6],four=b4,six=b6,extra=str(loss/512))
codes={'raw':H['original'],'swap':H['trade'],**{k:v['routes']for k,v in L.items()if k!='raw'}}
pre=['ABCD','ADCB','CBAD','CDAB'];post=['BADC','BCDA','DABC','DCBA']
labels=lambda bins:'['+','.join(map(str,bins))+']'
program=['model ReturnContrast { case 512 }']
def col(name,x):program.append('read '+name+' = '+labels(x))
for i in range(6):col('x'+str(i),mask(1<<i))
program+=['read answer = other(other(x0,x1),other(x4,x5))','read zero = other(x0,x0)']
panels={}
for q,(k,C) in enumerate(codes.items()):
    assert all(i^j in (0,3)for i,j in zip(C,H['original']))
    M=[(pre.index(g['words'][z][:4]),post.index(g['words'][z][4:]))for z in C]
    R=analyse([[M.count((i,j))for j in range(4)]for i in range(4)])
    if k!='swap':assert R['ranks']==H['tested'][k]['ranks']
    assert all(S[t]==(-1)**(i.bit_count()+j.bit_count())for t,(i,j) in enumerate(M))
    R['issued']=C;R['keys']=M;panels[k]=R
    print(k,R['ranks'],R['D'][:2],R['four']['U'],R['six']['U'],R['extra'])
    if k not in ('raw','swap','orbit'):continue
    a,b,c,d,u,v,w,h=[t+str(q)for t in 'abcd uvwh' if t!=' ']
    for i,name in enumerate((a,b,c,d)):col(name,[p[i//2]>>(i%2)&1 for p in M])
    program+= [f'read {u} = other({a},{b})',f'read {v} = other({c},{d})',f'read {w} = other({v},{d})',
               f'read {h} = other(answer,{d})',f'prove force(zero,0,other(answer,other({u},{v})),0)',
               f'prove force(zero,0,other({h},other({u},{w})),0)',
               f'refute covers([{a},{b},{d}],answer)',f'refute covers([{a},{b},answer],{d})',
               f'prove covers([answer,{h}],{d})',f'prove derive([answer,{d}],{h})',
               f'prove derive([{a},{b},{h}],{c})',f'refute perp([{a},{b},{c},{d}])']
    for z,m in [(f'[{a},{b}]',4),(f'[{a},{b},{d}]',8)]:
        for j in range(m):program.append(f'prove force({z},{j},answer,"free")')
        program.append(f'prove force({z},{m},answer,"infeasible")')
    if q:program.append(f'prove force(zero,0,other({d},d0),0)')
assert panels['raw']['D'][:2]==[[4,-4],[4,-4]] and panels['swap']['D'][:2]==[[4,4],[4,4]]
# Read the actual two lags of the rim at every phase and recover all
# 255 missing directions by the criterion for a power-of-two tape.
def ranks(*columns):
    def differs(y,q):return any(sum(y[i::q])!=sum(y[i+q//2::q])for i in range(q//2))
    return 1+sum(q//2 for q in [1<<j for j in range(1,10)]if any(differs(y,q)for y in columns))
A=mask(9);B=mask(36);T=mask(45)
assert B==A[2:]+A[:2] and all(a^b==t for a,b,t in zip(A,B,T))
assert ranks(A,B)==257 and ranks(T)==256 and ranks(A,B,T)==512
assert Counter(zip(A,B,S))=={(i,j,s):104 if i==j else 24 for i in (0,1)for j in (0,1)for s in (-1,1)}
assert Counter(sum(S[i::256])for i in range(256))=={2:64,-2:64,0:128}
print('4382 rows; centre ranks 257 and 512. Phase / half pairs / single sign verified')
Path('ReturnContrast.obl').write_text('\n'.join(program)+'\n')
Path('packet.json').write_text(json.dumps(dict(X=X,S=S,panels=panels,pre=pre,post=post),separators=(',',':'))+'\n')
