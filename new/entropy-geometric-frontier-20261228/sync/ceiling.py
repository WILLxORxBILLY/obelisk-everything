"""Rational upper bounds with synchronized readers."""
from pathlib import Path
import runpy
home=Path(__file__).resolve().parent
P=runpy.run_path(str(home.parent/'capture/rig.py'))
globals().update({k0:v0 for k0,v0 in P.items()if not k0.startswith('_')})
os.chdir(home)
a0=Q(4,147);depth=Q(6,7);unit=10**19
def logint(i):
    if i<2:return 0
    e=i.bit_length()-1;t=Q(i,1<<e)
    def l(x):return 2*sum(x**j/j for j in range(1,44,2))
    return i*int(unit*(e*l(Q(1,3))+l((t-1)/(t+1))))
ln=list(map(logint,range(321)))
def cert(parts,linear):
    t=depth**2+a0*(1-sum(Q(i*i,n)for i,n in parts)/256)
    K=int(unit*sum(t**i/(2*(2*i+1))for i in range(180)))
    assert t**180*unit/(1-t)<1
    def weight(j,n):return K*j*j//n-(ln[n+j]+ln[n-j]-2*ln[n])//2
    A=[0]+[max((weight(j,n),n)for n in range(j,257))for j in range(1,65)]
    opt=sum(weight(j,n)for j,n in parts)
    dp=[{(0,0):0}]
    for j in range(1,65):
        dct={}
        for i in range(1,j+1):
            for (c,q),u in dp[j-i].items():
                key=(min(c+1,4),min(q+i%2,4))
                dct[key]=max(dct.get(key,-10**30),u+A[i][0])
        dp.append(dct)
    assert 2*max(max(z.values())for z in dp[:64])<opt-10**10
    for (c,q),u in dp[64].items():
        for (e,r),v0 in dp[64].items():
            if linear and (max(c,e)<3 or q+r==2 or (q==r==2 and min(c,e)==2 and max(c,e)==3)):continue
            if opt-u-v0<=10**10:
                assert opt==u+v0 and sorted([(c,q),(e,r)])==([(3,2)] if linear else [(1,0)])*2
    assert opt==dp[64][3 if linear else 1,2 if linear else 0]*2
    for j,n in parts:
        assert A[j]==(weight(j,n),n)
        assert max(weight(j,x0)for x0 in range(j,257)if x0!=n)<weight(j,n)-10**10
    def visit(left,least,values,amount):
        if sum(i%2 for i in values)>2:return
        if not left:
            if len(values)>=3 and sum(i%2 for i in values)==2 and opt-2*amount<=10**10:
                assert values==[10,27,27] and 2*amount==opt
            return
        for j in range(least,left+1):visit(left-j,j,values+[j],amount+A[j][0])
    if linear:visit(64,1,[],0)
    print(parts,'other class gap > 1e-9 in scaled-integer comparison. t',t)
    return t
t0=cert([(64,83)]*2,False)
t1=cert([(27,35),(27,35),(10,13)]*2,True)
word=[(q,dual(q))for q in map(lambda s0:int(s0,16),prog['words'][0]['actors'])]
def check(bits0,call=True):
    g=pack(bits0);a=solve(piv,g);W,e=device(a) if call else ([],0)
    assert trace(a)==g
    for u in range(8 if call else 0):
        for i,x in enumerate(X[u]):capture(W,e,x,bits0[i],u,i)
    assert step(W,0)==0
    z=a
    for _ in range(512):z=step(word,z)
    assert (a==z)==(rank(g)<=249)
    return dict(rank=rank(g),actor=hex(a),returns=z==a,delta=hex(z^a),word=[hex(x)for x,y in W])
def data(labels):
    cells=[]
    for j in sorted(set(labels)):
        sel=[h[i]for i in I if labels[i]==j];n=len(sel);neg=sum(sel)
        cells.append([n-neg,neg])
    beta=[Q(p-q,p+q)for p,q in cells]
    U=a0*sum(Q(p+q,512)*(1-x*x)for (p,q),x in zip(cells,beta))
    C=float(a0)*sum((p+q)*density(x)/512 for (p,q),x in zip(cells,beta))
    r2=depth**2+U
    S=density(sqrt(float(r2)))
    H=-sum((p+q)/512*log2((p+q)/512)for p,q in cells)
    return dict(labels=labels,cells=cells,beta=beta,U=U,t=r2,S=S,C=C,total=S+C,H=H,
                dyadic=all(x in [-1,0,1]for x in beta))
def make(linear,dyadic):
    codes=[None]*256
    for r in [2,3,6,7]:
        for side in [0,1]:
            ix=[i for i in range(r,256,8)if h[i]==side]
            if linear and not dyadic:
                # Each sign uses ten in the exceptional code and 27 in each other.
                n={2:4,3:4,6:1,7:1}[r]
                rem=len(ix)-n
                cut={2:4,3:6,6:7,7:10}[r] if not side else {2:8,3:6,6:8,7:5}[r]
                vals=[4+side]*n+[2*side]*cut+[2*side+1]*(rem-cut)
            elif linear and side:
                n=4 if r<4 else 1
                vals=[1]*n+[2]*n+[3]*(len(ix)-2*n)
            else:vals=[3*side]*len(ix)
            assert len(vals)==len(ix)
            for i0,v0 in zip(ix,vals):codes[i0]=v0
    live=sorted(SPLIT,key=lambda i:(i%8,i))
    ext=[4]*128 if dyadic else [0]*8+[1]*8+[2]*8+[3]*4+[4,5,6,7]+[3]*4+[4]*2+[5]*2+[6]*88 if linear else [0]*19+[3]*19+[4]*90
    for i0,o in zip(live,ext):codes[i0]=o
    bits0=codes*2
    row=data(bits0)
    assert row['dyadic']==dyadic
    assert row['t']==(depth**2+a0/2 if dyadic else t1 if linear else t0),row['cells']
    if linear:
        row['readers']=[check([(o>>k0)&1 for o in bits0])for k0 in range(3)]
        assert all(t['returns']for t in row['readers'])
    return row
rows=[make(x,y)for y in [False,True]for x in [False,True]]
low=[check([i>>j&1 for i in I],False)for j in range(8)]
E=[int(7<=i%128<=15)for i in I];G=[a^b for a,b in zip(h,E)]
Z=[int(i%128<18)for i in I]
rows+=[data(G),data([g+2*z for g,z in zip(G,Z)]),data(h)]
rows[4]['readers']=[check(G)];rows[5]['readers']=[check(Z)]
assert rows[4]['U']==Q(51,7168) and rows[5]['U']==a0*Q(9,64)
assert rows[5]['dyadic'] and rows[6]['dyadic']
for i,t in enumerate(rows):print(i,t['cells'],t['U'],t['t'],'%.12f'%t['total'],[u['rank']for u in t.get('readers',[])])
for n in [128,256]:
    valid=[]
    for j in range(n//2+1,n+1):
        r=Q(55*n,64*(2*j-n))
        if r<=1 and all((k*(1+r)/2).denominator==1 for k in (j,n-j)):valid.append(r)
    assert valid==[1,Q(55,64)]
raw=json.dumps(dict(rows=rows,low=low),default=str,separators=(',',':'))+chr(10)
if '--build' in sys.argv:Path('ceiling.json').write_text(raw)
assert Path('ceiling.json').read_text()==raw
print('PASS')
