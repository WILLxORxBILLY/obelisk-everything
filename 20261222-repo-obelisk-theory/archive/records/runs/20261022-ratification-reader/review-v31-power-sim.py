import random, statistics as st, math, sys
sys.path.insert(0, sys.argv[1]); import calib as C
src=open(sys.argv[1]+'/recheck.py').read(); src=src[:src.index('def stats')]; exec(src)
def fullD(c,x):
    same=rho_cell(c,x+'1',x+'2')
    return same-max(max(abs(rho_cell(c,x+'1',y+'2')),abs(rho_cell(c,y+'1',x+'2'))) for y in ('d','lg','st') if y!=x)
def bootD(c,x,rng,B=200):
    docs={}
    for it in c: docs.setdefault((it['s'],it['t'],id(it)//1 if 'doc' not in it else it['doc']),[]).append(it)
    bys={s:[k for k in docs if k[0]==s] for s in (0,1)}; out=[]
    for b in range(B):
        cc=[]
        for s in (0,1):
            for k in (rng.choice(bys[s]) for _ in bys[s]): cc+=[dict(z) for z in docs[k]]
        out.append(fullD(cc,x))
    v=sorted(z for z in out if not math.isnan(z)); return v[int(0.025*len(v))]
def addoc(c):
    for i,it in enumerate(c): it['doc']=(it['t'],it['s'],(i%16)//4)
REPS=60
for label,mk in (('declared simulator opt1',None),('sat-stance adv sig0.5',side_int_satstance),('side-int adv sig0.5',side_int)):
    rng=random.Random(21); n10=n05=0; Ds=[]
    for r in range(REPS):
        if mk is None:
            c=C.corpus(rng,'a'); C.reader(c,rng,'1',1.1,1.0); C.reader(c,rng,'2',1.1,1.0); addoc(c)
        else:
            c=corpus(rng); mk(c,rng,0.5,'1'); mk(c,rng,0.5,'2')
        D=fullD(c,'lg'); Ds.append(D)
        if D>=0.05:
            lo_=bootD(c,'lg',rng)
            n05+= lo_>0; n10+= (D>=0.10 and lo_>0)
    print(f"{label}: mean D_full(LG) {st.fmean(Ds):.2f}; D>=0.10&lo>0 {n10}/{REPS}; D>=0.05&lo>0 {n05}/{REPS}",flush=True)
