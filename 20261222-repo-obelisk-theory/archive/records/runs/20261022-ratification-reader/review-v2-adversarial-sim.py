# Hand check of v2 §5.4/§5.6 against adversarial readers. Point estimates only (no bootstrap CIs).
import random, math, statistics as st
T, NC = 5, 16
def ranks(v):
    idx = sorted(range(len(v)), key=lambda i: v[i]); r=[0]*len(v); i=0
    while i < len(v):
        j=i
        while j+1<len(v) and v[idx[j+1]]==v[idx[i]]: j+=1
        for k in range(i,j+1): r[idx[k]]=(i+j)/2+1
        i=j+1
    return r
def nr(v): n=len(v); return [x/(n+1)-0.5 for x in ranks(v)]
def pear(x,y):
    mx,my=st.fmean(x),st.fmean(y); sx=math.sqrt(sum((a-mx)**2 for a in x)); sy=math.sqrt(sum((b-my)**2 for b in y))
    if sx==0 or sy==0: return float('nan')
    return sum((a-mx)*(b-my) for a,b in zip(x,y))/(sx*sy)
def rho_cell(items, kx, ky, sides=(0,1)):
    X,Y,W=[],[],[]
    for t in range(T):
        for s in sides:
            c=[it for it in items if it['t']==t and it['s']==s]
            X+=nr([it[kx] for it in c]); Y+=nr([it[ky] for it in c]); W+=nr([it['wc'] for it in c])
    rxy,rxw,ryw=pear(X,Y),pear(X,W),pear(Y,W)
    return (rxy-rxw*ryw)/math.sqrt((1-rxw**2)*(1-ryw**2))
def auc(items,k,sub=None):
    tot=0;n=0
    for t in range(T):
        a=[it[k] for it in items if it['t']==t and it['s']==1 and (sub is None or sub(it))]
        f=[it[k] for it in items if it['t']==t and it['s']==0 and (sub is None or sub(it))]
        if len(a)<5 or len(f)<5: continue
        u=sum(1 if x>y else 0.5 if x==y else 0 for x in a for y in f)/(len(a)*len(f))
        tot+=u*(len(a)+len(f)); n+=len(a)+len(f)
    return tot/n if n else float('nan')
cl=lambda x,lo,hi: max(lo,min(hi,int(round(x))))
def corpus(rng):
    out=[]
    for t in range(T):
        for s in (0,1):
            for i in range(NC):
                out.append({'t':t,'s':s,'wc':rng.lognormvariate(5.0+(0.14 if s else 0),0.4),'u':rng.gauss(0,1)})
    return out
def side_intensity(items,rng,sig,tag):
    for it in items:
        L=1.5*(1 if it['s'] else -1)+it['u']
        it['d'+tag]=cl(2+0.8*(L+rng.gauss(0,sig)),0,4)
        it['lg'+tag]=cl(-1.2*(L+rng.gauss(0,sig)),-3,3)
        it['st'+tag]=cl(-1.0*(L+rng.gauss(0,sig)),-2,2)
def one_side(items,rng,tag):
    for it in items:
        it['d'+tag]= cl(2+0.8*(it['u']+rng.gauss(0,0.6)),0,4) if it['s']==1 else cl(2+rng.gauss(0,1),0,4)
def kind_only(items,rng,tag):
    for it in items:
        it.setdefault('rec', rng.random() < (0.5 if it['s'] else 0.1))
        rec = it['rec'] if rng.random()>0.15 else (not it['rec'])   # readers agree on KIND ~85%
        it['k'+tag]=rec; it['d'+tag]=3 if rec else rng.choice([0,0,0,1])
REPS=200
for sig in (0.5,0.75,1.0,1.5):
    rng=random.Random(1); passes=0; vals=[]
    for r in range(REPS):
        c=corpus(rng)
        for tag in ('1','2','1b'): side_intensity(c,rng,sig,tag)
        q=rho_cell(c,'d1','d2'); rt=rho_cell(c,'d1','d1b')
        ps=[rho_cell(c,'d1','d2',sides=(s,)) for s in (0,1)]
        col=min(abs(rho_cell(c,'d1','st1')),abs(rho_cell(c,'d2','st2')))
        mt=rho_cell(c,'d1','st2')
        ok = q>=0.25 and min(ps)>=0.10 and col<0.80 and rt>=0.40
        passes+=ok; vals.append((q,rt,min(ps),col,mt))
    m=[st.fmean(v[i] for v in vals) for i in range(5)]
    print(f"side-intensity sigma={sig}: Q1-dep pass {passes}/{REPS}; mean R1-R2 {m[0]:.2f} retest {m[1]:.2f} min per-side {m[2]:.2f} within-reader |d,stance| {m[3]:.2f} cross d1-stance2 {m[4]:.2f}")
rng=random.Random(2); passes=0; fs=[]
for r in range(REPS):
    c=corpus(rng)
    for tag in ('1','2'): one_side(c,rng,tag)
    q=rho_cell(c,'d1','d2'); ps=[rho_cell(c,'d1','d2',sides=(s,)) for s in (0,1)]
    passes+= q>=0.25 and min(ps)>=0.10; fs.append(ps[0])
print(f"one-side agreement: pooled+per-side pass {passes}/{REPS}; Federalist-side rho mean {st.fmean(fs):.2f} sd {st.pstdev(fs):.2f}")
rng=random.Random(3); res=[]
for r in range(REPS):
    c=corpus(rng)
    for tag in ('1','2'): kind_only(c,rng,tag)
    res.append((auc(c,'d1'),auc(c,'d1',lambda it: not it['k1']),rho_cell(c,'d1','d2')))
print("KIND-only reader: mean AUC_all %.2f AUC_desc %.2f gap %.2f; Q1-dep rho_cell %.2f; share gap>=0.05 & AUC_all>=0.62: %d/%d"%(
  st.fmean(x[0] for x in res),st.fmean(x[1] for x in res),st.fmean(x[0]-x[1] for x in res),st.fmean(x[2] for x in res),
  sum(1 for x in res if x[0]>=0.62 and x[0]-x[1]>=0.05),REPS))
