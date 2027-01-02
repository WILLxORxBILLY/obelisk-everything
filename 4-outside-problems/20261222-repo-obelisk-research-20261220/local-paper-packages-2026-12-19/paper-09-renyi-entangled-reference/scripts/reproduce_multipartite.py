"""Sharp product-marginal bounds, exact examples. Python 3.12 standard library.
Optional CORE LOCAL OUT arguments run both exact finite engines and pin their receipts.
No network or data files required. The panels use alpha=2/3, k=3.
"""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import product, combinations
from math import prod
from pathlib import Path
import hashlib, json, subprocess, sys


def dec(z): return D(z.numerator)/D(z.denominator)
def diagonal(w): return [[str(x) if i==j else 0 for j in range(len(w))] for i,x in enumerate(w)]

def direct_affinity(probs,words,tau,locals_,a):
    return sum(dec(p)**a * dec(tau.get(w[0],0)*prod(s.get(v,0) for s,v in zip(locals_,w[1:])))**(1-a)
               for w,p in zip(words,probs) if p)

def prepare_state(w, cross=None):
    n=1<<(len(w)-1).bit_length(); m=diagonal(w+[F(0)]*(n-len(w)))
    if cross:
        i,j,t=cross; assert w[i]*w[j]>=t*t; m[i][j]=m[j][i]=str(t)
    return m

def shots(w, cols): return [sum(p*x for p,x in zip(w,col,strict=True)) for col in cols]
def effects(cols,n): return [diagonal(c+[0]*(n-len(c))) for c in cols]
def outcome(k): return list(product(range(2),repeat=k))


def copies_panel():
    k=3; u=F(1,2); words=outcome(k+1); uniform={0:u,1:u};tau={0:F(1)}
    cols=[[int(w[i]==0) for w in words] for i in range(k+1)]
    cols += [[int(w[i+1]==w[0]) for w in words] for i in range(k)]
    cols += [[int(not any(w[1:])) for w in words]]
    rows=[]; results=[]; records=[]; targets=[]; probes=[[] for _ in range(k)]
    for mask in outcome(k):
        ell=sum(mask)
        weights=[(u/F(2**(k-ell)) if all(not m or w[0]==w[i+1] for i,m in enumerate(mask)) else F(0)) for w in words]
        assert sum(weights)==1
        # The first branch has a product conditional law, determined from the table.
        act=[sum(v for w,v in zip(words,weights) if w[0]==0 and w[i]==0)/u for i in range(1,k+1)]
        star=[{0:s,1:1-s} for s in act]; m3=F(1,2**(2+ell)); s3=u*u
        with localcontext() as ctx:
            ctx.prec=74;a=D(2)/3; qm=direct_affinity(weights,words,tau,[uniform]*k,a); qo=direct_affinity(weights,words,tau,star,a)
            assert abs(qm**3-dec(m3))<D('1e-70') and abs(qo**3-dec(s3))<D('1e-70')
            assert abs(qm.ln()/qo.ln()-dec(1+F(ell,2)))<D('1e-68')
        measured=shots(weights,cols); assert measured[:4]==[u]*4
        assert measured[-1]/u**k==(2**max(ell-1,0))  # mass after simultaneous whitening of all slots
        for i in range(k): probes[i].append(int(measured[4+i]>F(3,4)))
        state=prepare_state(weights);rows.append({'op':'quantum','input':{'state':state,'effects':effects(cols,len(state))}})
        results.append(list(map(str,measured)));records.append(list(map(str,measured[:4])))
        targets.append([str(m3),str(s3),list(map(str,act))])
    assert len({json.dumps(t) for t in targets})==8
    print('Copied flags: 8 states, exact positive ratios 1, 3/2, 2, 5/2; simultaneous whitening mass reaches 4 instead of 1.')
    return rows,results,dict(records=records,targets=targets,probes=probes),3


def parity_panel():
    k=3;u=F(1,2);bits=outcome(k+1);words=bits+[(2,)*(k+1)]; tau={0:u,1:u}; real_m={0:u/2,1:u/2,2:1-u}; star={0:u,1:u}
    # Common support is spanned by the 16 bit words plus the all-2 word, embedded
    # isometrically into 32 coordinates. The effects below are restrictions of the physical effects.
    subsets=[v for n in range(1,k+1) for v in combinations(range(k+1),n)]
    cols=[[int(w[0]!=2) for w in words]]
    cols += [[int(w[0]!=2 and sum(w[i] for i in vs)%2==0) for w in words] for vs in subsets]
    # The visible flag can be read at ANY included party, equivalently at position 0 on this support.
    cols += [[int(w[0]!=2 and sum(w)%2==0) for w in words]]
    rows=[];results=[];records=[];targets=[];probe=[]; all_marg=[]
    for parity in [True,False]:
        q=2 if parity else 1
        weights=[u*F(q,len(bits)) if not parity or sum(w)%2==0 else F(0) for w in bits]+[1-u]
        assert sum(weights)==1;state=prepare_state(weights,(0,len(bits),F(1,64)))
        # The coherence joins distinct physical levels at EVERY party: it vanishes in every proper partial trace and in the tau sandwich.
        marg=[]
        for omit in range(k+1):
            d={}
            for w,t in zip(words,weights):
                j=w[:omit]+w[omit+1:]; d[j]=d.get(j,F(0))+t
            marg.append(d)
        all_marg.append(marg)
        with localcontext() as ctx:
            ctx.prec=74;a=D(2)/3;qm=direct_affinity(weights,words,tau,[real_m]*k,a);qs=direct_affinity(weights,words,tau,[star]*k,a)
            m3=F(1,32*q);s3=F(1,4*q)
            assert abs(qm**3-dec(m3))<D('1e-70') and abs(qs**3-dec(s3))<D('1e-70')
            assert abs(qm.ln()/qs.ln()-dec(F(2) if parity else F(5,2)))<D('1e-68')
        same=(s3**5==m3**2); assert same!=parity
        measured=shots(weights,cols); assert measured[-1]==(u if parity else u/2)
        results.append(list(map(str,measured)));records.append(list(map(str,measured[:-1])));probe.append(int(measured[-1]<F(3,8)))
        rows.append({'op':'quantum','input':{'state':state,'effects':effects(cols,len(state))}}); targets.append(int(same))
        print('Visible parity' if parity else 'Visible product', 'Q_m^3=',m3,'Q_*^3=',s3,'equality=',same)
    assert all_marg[0]==all_marg[1] and records[0]==records[1] and targets==[0,1]
    return rows,results,dict(records=records,targets=targets,probes=[probe]),1


def coherence_panel():
    # Two free references, no anchor. Both states have exactly the same entire joint diagonal.
    p=F(4,5); weights=[p,F(0),F(0),1-p]; m=p*p+(1-p)**2
    psi=diagonal(weights);psi[0][3]=psi[3][0]='2/5'; assert F(2,5)**2==p*(1-p)
    eff=[diagonal([int(i==j) for i in range(4)]) for j in range(4)]+[psi]
    rows=[]; records=[]; targets=[]; probes=[]; expected=[]
    for pure in (False,True):
        state=psi if pure else diagonal(weights); projection=m+(2*F(2,5)**2 if pure else 0)
        if pure:
            # sqrt(R) x sqrt(R)=diag(4,2,2,1)/5. The rank-one expectation is m.
            # HS Schwarz gives max <psi|sqrt(S1) x sqrt(S2)|psi> = p.
            assert p**3-m**2==F(31,625)>0 and m>p*p
            with localcontext() as ctx:
                ctx.prec=74; ratio=dec(m).ln()/dec(p).ln()
            violation=True
        else:
            # Q_*^3=m and Q_m^3=(1+4*cuberoot(4))^3/625; certify Q_m^6 > Q_*^9.
            lo=F(25,16); assert lo**3<4 and (((1+4*lo)**3/F(625))**2)>m**3
            with localcontext() as ctx:
                ctx.prec=74;a=D(2)/3;qm=dec(p)**(2-a)+dec(1-p)**(2-a); ratio=3*qm.ln()/dec(m).ln()
            violation=False
        assert (ratio>D('1.5'))==violation and ratio<2
        print('Identical diagonal,', 'pure' if pure else 'dephased','ratio =',format(ratio,'.14f'),'; exceeds 3/2:',violation)
        measured=weights+[projection]; records.append(list(map(str,weights))); targets.append(int(violation)); probes.append(int(projection>F(9,10)));expected.append(list(map(str,measured)))
        rows.append({'op':'quantum','input':{'state':state,'effects':eff}})
    return rows,expected,dict(records=records,targets=targets,probes=[probes]),1


def no_anchor():
    # Two duplicated classical labels, probabilities (1/2, 1/128,...,1/128).
    with localcontext() as ctx:
        ctx.prec=76;a=D(2)/3; p=[F(1,2)]+[F(1,128)]*64; assert sum(p)==1
        z=sum(t*t for t in p); s=[t*t/z for t in p]
        qm=sum(dec(t)**(2-a) for t in p);qs=sum(dec(t)**a*dec(v)**(2*(1-a)) for t,v in zip(p,s))
        assert z==F(65,256) and abs(qs**3-dec(z))<D('1e-70') and abs(qm**3-dec(F(125,1024)))<D('1e-70')
        assert F(125,1024)**2 < z**3 and F(125,1024) > z**2
        print('Unanchored k=2: Q_m^3=125/1024, Q_*^3=65/256, ratio=',format(qm.ln()/qs.ln(),'.14f'))
        # Two qubits already break the one-slot constant. Taking head:tail=j^3:1 makes both cubes rational.
        j=3; prob=F(j**3,1+j**3); m3=F((1+j**4)**3,(1+j**3)**4); s3=prob**2+(1-prob)**2
        assert (m3,s3)==(F(68921,76832),F(365,392))
        assert s3**3-m3**2==F(15354009,5903156224)>0
        print('Binary unanchored example: p=27/28, exact ratio',format(dec(m3).ln()/dec(s3).ln(),'.14f'))
        for k in (2,3,6):
            a=D('.6'); c=1+k*(1-a)/a; L=a+k*(1-a); vals=[]
            for n in [10,10**3,10**12,10**60]:
                qm=D('.5')**L*(1+D(n)**(1-L)); candidate=D('.5')**a
                vals.append(qm.ln()/candidate.ln())
            assert all(x<y for x,y in zip(vals,vals[1:])) and abs(vals[-1]-c)<D('1e-20')
            small=D('1e-34'); qm=(1-small)**L + small**L; trial=(1-small)**a
            assert abs(qm.ln()/trial.ln()-c)<D('1e-11')
            qm_pure=((1-small)**c+small**c)**a
            assert abs(qm_pure.ln()/trial.ln()-c)<D('1e-11')
        print('Unanchored sharpness: diffuse fixed-mass tails and fixed-dimensional near-product controls checked for k=2,3,6.')


def low_order_parity():
    # Direct spectra for the two attaining candidate products on the parity branch.
    # P is the projection onto a coherent first bit and all remaining active bits.
    k=3; words=outcome(k); d=len(words);h=F(1,2)
    P=[[h if x[1:]==y[1:] else F(0) for y in words] for x in words]
    assert all(sum(P[i][j]*P[j][l] for j in range(d))==P[i][l] for i in range(d) for l in range(d))
    for z in (0,1):
        ids=[i for i,x in enumerate(words) if sum(x)%2==z]
        assert len(ids)==d//2 and all(P[i][j]==(h if i==j else 0) for i in ids for j in ids)
    with localcontext() as ctx:
        ctx.prec=72
        for a in (D('.25'),D(1)/3,D('.49'),D('.5'),D('.51'),D(2)/3,D('.9')):
            t=1-a;r=t/a;u=D('.5');scale=u**a*D(d)**(-a)*u**t
            uniform=scale*d*(D(1)/d)**(r*a)
            coherent=scale*d*((D(2)/d)**r/2)**a
            best=D(2)**(-a-min(a,t))
            assert abs(max(uniform,coherent)-best)<D('1e-68')
            assert (coherent>uniform)==(a<D('.5')) or (a==D('.5') and abs(coherent-uniform)<D('1e-68'))
        print('Parity optimizer transition at 1/2: rational parity compressions and seven direct spectral checks passed.')


def pack(x):return json.dumps(x,sort_keys=True,ensure_ascii=False,separators=(',',':'))

def replay(name,case,core,local,folder):
    steps,expected,p,minimum=case; root=Path(folder);root.mkdir(parents=True,exist_ok=True)
    def run(tag,engine,request):
        data=pack(request).encode();raw=subprocess.check_output([engine,'run'],input=data); out=json.loads(raw); assert 'error' not in out
        (root/(name+'-'+tag+'.request.json')).write_bytes(data+b'\n'); (root/(name+'-'+tag+'.result.json')).write_bytes(raw);return out
    j=len(steps); steps=steps+[{'op':'finite','input':p}]
    steps.append({'op':'apply','input':{'program':{'ref':j,'path':['repair','decoder']},'ids':{'ref':j,'path':['repair','record_ids']}}})
    req={'steps':steps,'outputs':list(range(len(steps)))}
    res=run('base',core,req); vals=[entry['value'] for entry in res['results']];assert [v['records'] for v in vals[:j]]==expected
    sha=hashlib.sha256(pack([res['release'],req['steps'],req['outputs'],res['results']]).encode()).hexdigest();assert sha==res['sha256'] and run('checked',core,dict(req,expected=sha))==res
    alt=run('recovery',local,{'tool':'recovery','input':p}); assert vals[j]['repair']['minimum']==alt['probe_search']['minimum']==minimum
    labels=dict(zip(vals[j]['target_ids'],p['targets'])); decoded=[labels[x] for x in vals[j+1]['outputs']]
    assert decoded==p['targets'] and vals[j]['target_ids']==alt['target_ids'] and vals[j]['current']['collision']==alt['collision']
    print(name,'checked receipt',sha,'decoded every original label; minimum bits:',minimum)


if __name__=='__main__':
    no_anchor(); low_order_parity()
    for name,case in [('copies',copies_panel()),('parity',parity_panel()),('coherence',coherence_panel())]:
        if len(sys.argv)>1: replay(name,case,*sys.argv[1:])
