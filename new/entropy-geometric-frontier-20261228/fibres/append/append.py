"""All counts, matrix ranks and polynomial coefficients are computed exactly."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from math import log2,sqrt,gcd
from pathlib import Path
import json
assert __debug__
def read(f):return json.loads(Path(f).read_text())
ledger=read('../../rollback/ledger.json'); node=ledger['node'];words=ledger['words']
original=ledger['laws']['raw']['routes']
assert len(original)==512 and len(words)==16
assert original==[r[2] for r in read('../../gate/centre.json')['phases']]
def sign(h):
    s=(-1)**sum(i>j for k,i in enumerate(h)for j in h[k+1:]if i!='E' and j!='E')
    if h in node:assert s==(-1)**node[h]['b']
    return s
def key(h):return ''.join(str(h.count(j))for j in 'ABCDE')
assert [sign(words[j])for j in original]==[(-1)**(x&51).bit_count()for _,x,*rest in ledger['phases']]
terminal=sorted(h for h in node if len(h)==9)
assert len(node)==231 and len(terminal)==44 and set(words)<=set(terminal)
def grouped(v,f):
    d=defaultdict(list)
    for k in v:d[f(k)].append(k)
    return d
by=grouped(sorted(node),key)
assert len(by)==60
def stats(hist,w):
    pairs=[(z[1],z[-1])for z in hist.values()]
    assert sum(p+n for p,n in pairs)==w
    return sum(F(4*p*n,(p+n)*w)for p,n in pairs),round(sum(v*log2((p+n)/v)for p,n in pairs for v in (p,n)if v)/w,13)
def rank(A):
    b={}
    for row in A:
        r=list(map(F,row))
        for j in range(len(r)):
            if not r[j]:continue
            if j not in b:
                b[j]=[z/r[j]for z in r];break
            r=[x-r[j]*y for x,y in zip(r,b[j])]
    return len(b)
# Characteristic polynomial of smaller Gram matrix by Newton sums.
def spectra(A,norm):
    if len(A)>len(A[0]):A=list(zip(*A))
    nr=list(map(sum,A));nc=list(map(sum,zip(*A)))
    B=[[sum(F(a*b,nr[i]*c if norm else 1)for a,b,c in zip(row,s,nc))for s in A]for i,row in enumerate(A)]
    t=[0];M=B;co=[1]
    for i in range(len(B)):
        t.append(sum(v[j]for j,v in enumerate(M)))
        co.append(-F(sum(t[j]*co[i+1-j]for j in range(1,i+2)),i+1))
        M=[[sum(a*b for a,b in zip(row,col))for col in zip(*B)]for row in M]
    return list(map(str,co))
profiles=[];edges=[];tot=F();tr=F()
for v,hh in by.items():
    ws=sorted(w[len(hh[0]):]for w in terminal if w.startswith(hh[0]))
    assert ws and all({w[len(h):]for w in terminal if w.startswith(h)}==set(ws)for h in hh)
    a=sum(sign(h)>0 for h in hh);n=len(hh);u=1-F(2*a-n,n)**2;tot+=u*n;tr+=u
    assert len({node[h]['q']for h in hh})==1+int(0<a<n)
    profiles.append(dict(key=v,depth=len(hh[0]),n=n,m=len(ws),pos=a,neg=n-a,grade=node[hh[0]]['g'],U=str(u)))
    for j in sorted({w[0]for w in ws if w}):
        t=key(hh[0]+j);nt=len(by[t])
        assert set(h+j for h in hh)=={y for y in by[t]if y[-1]==j}
        e=sign(hh[0]+j)*sign(hh[0])
        assert all(sign(h+j)==e*sign(h)for h in hh)
        edges.append(dict(src=v,dst=t,j=j,n=n,total=nt,D=str(1-F(n,nt)),inc=e,m=str(F(e*(2*a-n),n))))
profiles.sort(key=lambda q:(q['depth'],q['key']))
assert len(edges)==85 and sum(e['D']=='0'for e in edges)==37
assert tr==F(618769,27225) and tot/231==F(29236,38115)
assert Counter(0 if z['U']=='0'else 1 if z['U']=='1'else 2 for z in profiles)=={0:35,1:6,2:19}
peer=read('peer.json')
assert Counter(f"{e['n']//gcd(e['n'],e['total'])}/{e['total']//gcd(e['n'],e['total'])}"for e in edges)==peer['defect']['fractions']
for r in profiles[1:]:
    q=[(1-F(e['D']),F(e['m']))for e in edges if e['dst']==r['key']]
    assert sum(a for a,b in q)==1
    m=sum(a*b for a,b in q)
    assert sum(a*(1-b*b)+a*(b-m)**2 for a,b in q)==F(r['U'])
print('231 prefixes, 60 profiles, 85 edges. Sign defect rank 25, unit eigenspace 6, trace',tr,'mean',tot/231)
suf=sorted({h[i:] for h in terminal for i in range(10)})
cols=[[sign(h+w)if h+w in terminal else 0 for h in sorted(node)]for w in suf]
unit=[[1]*len(node)]
sq=[[z*z for z in row]for row in cols]
ind=[[int(z==c)for z in row]for c in (1,-1)for row in cols]
assert [rank(M)for M in (cols,cols+unit,cols+sq,ind)]==[60,61,85,85]
print('Raw, raw + total, raw + square, categorical ranks 60,61,85,85')
rows=Counter(words[k]for k in original)
moved={h:rows[h[:6]+{'ABC':'CBA','CBA':'ABC'}[h[6:]]]if h[5]=='D'else rows[h]for h in words}
alt=original.copy()
for i,h in enumerate(words):
    for k in [j for j,v in enumerate(original)if v==i][:max(0,rows[h]-moved[h])]:alt[k]^=3
assert Counter(words[k]for k in alt)==moved
assert all((i^j)in (0,3)and sign(words[i])==sign(words[j])for i,j in zip(original,alt))
assert sum(x!=y for x,y in zip(alt,original))==16
panels={}
def census(L,t):
    groups=grouped(sorted(L),lambda y:key(y[:t]))
    W=sum(L.values());u=F();aU=F();back=F();delta=F();chi=F();transport=0.
    views=[defaultdict(Counter)for _ in range(3)]
    blocks=[];items=[]
    for v,z in groups.items():
        H=sorted(set(x[:t]for x in z));Wds=sorted(set(x[t:]for x in z))
        A=[[L.get(x+y,0)for y in Wds]for x in H]
        assert all(a>0 for row in A for a in row)
        n=list(map(sum,A));m=list(map(sum,zip(*A)));nv=sum(n)
        a=list(map(sign,H));b=[sign(H[0]+r)*a[0]for r in Wds]
        assert all(sign(h+w)==x*y for h,x in zip(H,a)for w,y in zip(Wds,b))
        qH=grouped(range(len(H)),lambda i:a[i])
        B=[[sum(A[i][j]for i in qH[k])for j in range(len(b))]for k in qH]
        c=[sum(i*j for i,j in zip(row,b))for row in A]
        old=sum(F(x*y,nv)for x,y in zip(n,a))
        aU+=nv*(1-old**2)
        obs=sum(F(x*y,nv)for x,y in zip(c,a))
        u+=nv*(1-obs**2)
        for h,nn,cc,sg in zip(H,n,c,a):
            for view,lab in zip(views,[v,(v,sg),h]):
                view[lab][1]+=(nn+sg*cc)//2;view[lab][-1]+=(nn-sg*cc)//2
        block=dict(key=v,h=H,w=Wds,N=A,a=a,b=b,signedSum=c,n=n,m=m,rank=rank(A),rankQ=rank(B),Ua=str(1-old**2),d=str(obs),
            squared=spectra(A,True),rawSquared=spectra(A,False))
        blocks.append(block)
        if not t:continue
        part=grouped(range(len(H)),lambda i:H[i][-1])
        for j,ids in part.items():
            before={H[i][:-1]for i in ids}
            s=key(next(iter(before)));assert all(key(x)==s for x in before)
            prior=Counter(y[:t-1]for y in L if key(y[:t-1])==s for _ in range(L[y]))
            assert set(prior)==before
            ne=sum(n[i]for i in ids);q=F(ne,nv)
            me=sum(F(a[i]*n[i],ne)for i in ids)
            chi2=sum((F(n[i],ne)-F(prior[H[i][:-1]],sum(prior.values())))**2/F(prior[H[i][:-1]],sum(prior.values())) for i in ids)
            aff=sum(sqrt(F(n[i],ne)*F(prior[H[i][:-1]],sum(prior.values())))for i in ids)
            assert (abs(1-aff)<1e-10)==(chi2==0)
            chi+=ne*chi2
            back+=ne*(1-q)
            transport+=ne*(1-float(q)*aff**2)
            delta+=ne*(1-me**2)
            items.append(dict(src=s,dst=v,j=j,ne=ne,q=str(q),me=str(me),Ds=str(1-q),D0=str(1-q*me*me),chi2=str(chi2),aff=round(aff,13)))
        inc=[k for k in items if k['dst']==v]
        assert sum(F(e['D0'])-F(e['Ds'])+F(e['q'])*(F(e['me'])-old)**2 for e in inc)==1-old**2
    (base,cv),(signed,cq),(prefix,cp)=[stats(h,W)for h in views]
    assert base==u/W and base>=signed>=prefix and cv>=cq>=cp
    r=sum(k['rank']for k in blocks);rq=sum(k['rankQ']for k in blocks)
    return dict(t=t,rows=len(views[-1]),profiles=len(blocks),rank=r,rankQ=rq,edgeCount=len(items),blocks=blocks,incoming=items,
        transportLoss=round(transport/W,13),backLoss=str(back/W),mismatch=str(chi/W),Ua=str(aU/W),inside=str(delta/W),
        Uprofile=str(base),UQ=str(signed),UP=str(prefix),CV=cv,CH=cq,CP=cp)
for name,L in [('broad',Counter(terminal)),('phase',rows),('flat',{h:32 for h in words}),('trade',moved)]:
    R=panels[name]=[census(L,t)for t in range(10)]
    print(name,'profile, weighted and signed-quotient ranks',*[sum(z[k]for z in R)for k in ('profiles','rank','rankQ')])
    for a in ('Uprofile','UQ','UP','Ua','mismatch'):print(a,[z[a]for z in R])
    assert all(z['rank']==z['profiles']for z in R)==all(not F(z['mismatch'])for z in R)
def branch(z,k):return sorted(x[k]for x in z['blocks'])
for t,(p,q)in enumerate(zip(panels['phase'],panels['trade'])):
    for k in ('profiles','rank','rankQ','UQ','Uprofile','CH','Ua','edgeCount','backLoss'):
        assert (p[k]!=q[k])==(k in ('UQ','Uprofile','CH')and t in (2,3)),(k,t,p[k],q[k])
    for k in ('src','dst','j','ne','q','me'):
        assert [e[k]for e in p['incoming']]==[e[k]for e in q['incoming']],(t,k)
    assert branch(p,'squared')==branch(q,'squared')
    assert (branch(p,'rawSquared')==branch(q,'rawSquared'))==(t!=8)
    assert (p['UP']==q['UP'])==(t not in (2,3,4,5))
    assert abs(p['transportLoss']-q['transportLoss'])<1e-10
    assert p['UQ']==ledger['laws']['raw']['cuts'][t]['Q']['U'] and p['UP']==ledger['laws']['raw']['cuts'][t]['P']['U']
assert panels['trade'][4]['UP']=='1'and panels['phase'][4]['UP']=='255/256'
print('16 outward-only changes preserve all normalized Gram spectra and signed profile counts, changing UP at 2 through 5')
def block_costs(A):
    # B projects to positive/negative inversion order. Columns BADC,BCDA,DABC,DCBA.
    BN=[[A[j][u]+A[3-j][u]for u in range(4)]for j in range(2)]
    assert BN==[[58,58,70,70],[70,70,58,58]]
    cols=[[[h[k],h[k+1]]for h in A]for k in (0,2)]
    assert (rank(A)==2)==(sum(map(rank,cols))==2)==all(h[0]==h[1] and h[2]==h[3]for h in A)
    return [rank(A),sum(map(rank,cols))]
tested={}
for name,r in ledger['laws'].items():
    assert all((i^j)in (0,3)for i,j in zip(original,r['routes']))
    R=Counter(words[k]for k in r['routes'])
    A=[[R[h+w]for w in panels['phase'][4]['blocks'][0]['w']]for h in panels['phase'][4]['blocks'][0]['h']]
    ranks=block_costs(A)
    assert (ranks[0]==2)==(r['cuts'][6]['P']['U']=='1')
    tested[name]=dict(ranks=ranks,U6=r['cuts'][6]['P']['U'],N=A)
    print('Rank pair and U6',name,ranks,tested[name]['U6'])
for name in ('phase','trade'):
    assert block_costs(panels[name][4]['blocks'][0]['N'])==[3,4]
for A in panels.values():
    for y in A:
        chi=sum(sum(h['n'])*(sum(F(x*x,i*j)for row,i in zip(h['N'],h['n'])for x,j in zip(row,h['m']))-1)for h in y['blocks'])
        y['pearson']=str(chi/sum(sum(h['n'])for h in y['blocks']))
for name in ('phase','trade'):
    y=panels[name];assert F(y[4]['pearson'])==F(7,512)
    assert F(y[6]['pearson'])==F(y[7]['mismatch'])==1-F(y[6]['UP'])
Path('data.json').write_text(json.dumps(dict(tested=tested,profiles=profiles,edges=edges,panels=panels,original=original,trade=alt),separators=(',',':'))+'\n')
