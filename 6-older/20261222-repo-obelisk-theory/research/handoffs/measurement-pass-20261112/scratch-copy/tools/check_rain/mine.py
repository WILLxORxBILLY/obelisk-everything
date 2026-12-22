"""Independent recomputation (checker-written). Python 3.9 stdlib."""
import csv, sys, random, statistics
from collections import defaultdict, Counter
F='../../raw/rain_data/rainfall_simulation_R11272017.csv'
def fl(x):
    x=x.strip()
    try: v=float(x)
    except ValueError: return None
    return v if v==v else None
def load():
    rows=list(csv.reader(open(F,encoding='utf-8-sig')))
    d=[r for r in rows[1:] if any(c.strip() for c in r)]
    E=defaultdict(lambda: defaultdict(list))
    for r in d:
        lab=r[6].strip().upper()
        if not lab: continue
        E[(r[0].strip(),r[2].strip(),r[3].strip(),r[4].strip(),r[5].strip())][lab].append(r)
    exps=[]
    for k,runs in E.items():
        e=dict(key=k,site=k[0],burned=any(r[1].strip()=='B' for rr in runs.values() for r in rr),runs={})
        for lab,rr in runs.items():
            ro=any(r[9].strip().lower().startswith('rate') or (fl(r[9]) or 0)>0 for r in rr)
            e['runs'].setdefault(lab,[]).append(dict(runon=ro,raw=[(fl(r[7]),fl(r[8]),fl(r[10])) for r in rr]))
        exps.append(e)
    return exps
def clean(raw, interrupt='drop'):
    x=sorted(t for t in raw if None not in t)
    pos=[i for i,v in enumerate(x) if v[1]>0]
    if not pos: return x
    if interrupt=='drop':
        return [v for i,v in enumerate(x) if v[1]>0 or i<pos[0] or i>pos[-1]]
    return x
def steps(x):
    out=[];cur=[]
    for i,(t,r,q) in enumerate(x):
        if r<=0:
            if cur: out.append(cur);cur=[]
            continue
        if cur:
            m=sum(x[j][1] for j in cur)/len(cur)
            if abs(r-m)>0.1*m: out.append(cur);cur=[]
        cur.append(i)
    if cur: out.append(cur)
    return [(sum(x[j][1] for j in s)/len(s), s) for s in out]
def win(x,s,a,b):  # q of readings in step s with tend-a <= t < tend-b  (b may be -inf -> include end)
    te=x[s[-1]][0]
    return [x[j][2] for j in s if te-a<=x[j][0] and (b is None or x[j][0]<te-b)]
def mean(v): return sum(v)/len(v)
def measure(e, P):
    o=dict(site=e['site'],burned=e['burned'],key=e['key'])
    D=e['runs'].get('DRY',[]); W=[w for w in e['runs'].get('WET',[]) if not w['runon']]
    if len(D)!=1 or len(W)!=1: o['why']='runs';return o
    dx=clean(D[0]['raw'],P['interrupt']); wx=clean(W[0]['raw'],P['interrupt'])
    ds=steps(dx); ws=steps(wx)
    if not ds or not ws or not(50<=ds[0][0]<=80) or not(50<=ws[0][0]<=80): o['why']='base';return o
    I0,s0=ds[0]; Iw,sw=ws[0]
    if abs(Iw-I0)>0.1*I0: o['why']='wetfirst';return o
    T=P['drytail']
    late=win(dx,s0,T,None); early=win(dx,s0,2*T,T)
    if len(late)<2: o['why']='unsettled';return o
    pd=mean(late)
    if P['settle']:
        if len(early)<2 or abs(pd-mean(early))>0.05*I0: o['why']='unsettled';return o
    share=pd/I0; o['share']=share
    if not(0.05<=share<=0.95): o['why']='share';return o
    # wet steps
    def wset(I,s):
        if wx[s[-1]][0]-wx[s[0]][0]<5: return None
        l=win(wx,s,5,None)
        if len(l)<2: return None
        h=len(l)//2
        if abs(mean(l[-h:])-mean(l[:h]))>0.08*I: return None
        return mean(l)
    pw=wset(Iw,sw)
    if pw is not None: o['gap']=pw/Iw-share
    # speed ratio
    def cross(x,s,lev):
        t0,q0=0.0,0.0
        for j in s:
            t,r,q=x[j]
            if q>=lev:
                if t<=t0: return t
                return t0+((lev-q0)/(q-q0) if q>q0 else 1)*(t-t0)
            if t>t0: t0,q0=t,q
        return None
    td=cross(dx,s0,0.5*pd); tw=cross(wx,sw,0.5*pd*Iw/I0)
    if td and td*6<=dx[s0[-1]][0] and tw is not None: o['speed']=tw/td
    k0=I0-pd
    if P['anchor']=='wetfirst':
        if pw is None: return o
        k0=Iw-pw; Ib=Iw; pb=pw
    else: Ib=I0; pb=pd
    cand=[]
    for I,s in ws[1:]:
        p=wset(I,s)
        if p is not None: cand.append((I,p))
    if not cand or k0<=0: return o
    I,p=max(cand) if P['top']=='highest' else cand[-1]
    if I<140: o['why']='top<140'; return o
    m=Ib*k0/(Ib-k0)
    pred=I/(1+I/m)-k0
    o['rise']=(I-p)-k0; o['pred']=pred; o['top']=I; o['_p']=(p,k0,m)
    if pred>=15:
        for tag,f in (('',1),('_lo',.95),('_hi',1.05)):
            J=I*f; o['idx'+tag]=((J-p)-k0)/(J/(1+J/m)-k0)
    return o
def boot(rows,k,rng,n=2000):
    by=defaultdict(list)
    for r in rows:
        if k in r: by[r['site']].append(r[k])
    v=[x for vs in by.values() for x in vs]
    if len(v)<8 or len(by)<4: return None
    um=lambda v: sorted(v)[len(v)//2]
    S=sorted(by); bs=sorted(um([x for s in (rng.choice(S) for _ in S) for x in by[s]]) for _ in range(n))
    return dict(n=len(v),sites=len(by),med=statistics.median(v),umed=um(v),lo=bs[100],hi=bs[1899])
BASEP=dict(interrupt='drop',drytail=10,settle=True,anchor='dry',top='highest')
def report(name,P,exps,filt=lambda e:True,keys=('idx','idx_lo','idx_hi','rise','gap','speed')):
    rows=[measure(e,P) for e in exps if filt(e)]
    rng=random.Random(20261112); out={}
    for k in keys: out[k]=boot(rows,k,rng)
    f=lambda s: 'n/a' if not s else f"{s['med']:+.3f} (upper-med {s['umed']:+.3f}) [{s['lo']:+.3f},{s['hi']:+.3f}] n={s['n']} sites={s['sites']}"
    vs=[]
    for k in ('idx','idx_lo','idx_hi'):
        s=out.get(k); vs.append(None if not s else 'rises' if s['lo']>0.35 else 'not' if s['hi']<0.35 else 'und')
    verdict='cannot say' if None in vs else 'RISES' if all(v=='rises' for v in vs) else 'DOES NOT RISE' if all(v=='not' for v in vs) else 'undecided'
    print(f"\n== {name}: C verdict {verdict}")
    for k in keys: print(f"   {k}: {f(out[k])}")
    return rows
if __name__=='__main__':
    exps=load()
    print("experiments",len(exps),"sites",len({e['site'] for e in exps}))
    c=Counter()
    for e in exps:
        for lab,rs in e['runs'].items():
            for r in rs: c[(lab,r['runon'])]+=1
    print(c)
    rows=report('adapted, as plan',BASEP,exps)
    print("why:",Counter(r.get('why') for r in rows))
    print("share usable", sum('share' in r for r in rows))
