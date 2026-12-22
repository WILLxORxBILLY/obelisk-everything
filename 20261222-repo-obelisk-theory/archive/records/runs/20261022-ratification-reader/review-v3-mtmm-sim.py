import random, statistics as st, math, sys
sys.path.insert(0, sys.argv[1]); import calib as C
src=open(sys.argv[1]+'/recheck.py').read(); src=src[:src.index('def stats')]; exec(src)
def stance_rel(c): return rho_cell(c,'st1','st1r')
def full_D(c,ax,other):
    same=rho_cell(c,ax+'1',ax+'2')
    cross=max(abs(rho_cell(c,ax+'1',y+'2')) for y in ('st',other)); cross=max(cross,max(abs(rho_cell(c,y+'1',ax+'2')) for y in ('st',other)))
    return same-cross
R={}
for name,f,sig in (('sat-stance adversary',side_int_satstance,0.5),('sat-stance adversary',side_int_satstance,1.0)):
    rng=random.Random(3); out=[]
    for r in range(100):
        c=corpus(rng); f(c,rng,sig,'1'); f(c,rng,sig,'2'); f(c,rng,sig,'1r')
        out.append((full_D(c,'d','lg'),full_D(c,'lg','d'),stance_rel(c)))
    print(name,sig,'full D dep %.2f LG %.2f; stance retest rho_cell %.2f'%tuple(st.fmean(x[i] for x in out if not math.isnan(x[i])) for i in range(3)))
for opt in ('a','b'):
    rng=random.Random(11); out=[]
    for r in range(100):
        c=C.corpus(rng,opt); C.reader(c,rng,'1',1.1,1.0); C.reader(c,rng,'2',1.1,1.0); C.reader(c,rng,'1r',1.1,1.0,sysk='1')
        out.append((full_D(c,'d','lg'),full_D(c,'lg','d'),stance_rel(c)))
    print('declared simulator opt',opt,'full D dep %.2f LG %.2f; stance retest rho_cell %.2f'%tuple(st.fmean(x[i] for x in out) for i in range(3)))
