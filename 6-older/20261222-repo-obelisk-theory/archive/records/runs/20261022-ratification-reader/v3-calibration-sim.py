# tracker #5.
# Design-time calibration (point estimates) of the declared-reading simulator for protocol v3. No model calls.
import random, math, statistics as st, sys
sys.path.insert(0,'.')
T,NC=5,16
def ranks(v):
    idx=sorted(range(len(v)),key=lambda i:v[i]);r=[0]*len(v);i=0
    while i<len(v):
        j=i
        while j+1<len(v) and v[idx[j+1]]==v[idx[i]]: j+=1
        for k in range(i,j+1): r[idx[k]]=(i+j)/2+1
        i=j+1
    return r
def nr(v): n=len(v); return [x/(n+1)-0.5 for x in ranks(v)]
def pear(x,y):
    mx,my=st.fmean(x),st.fmean(y);sx=math.sqrt(sum((a-mx)**2 for a in x));sy=math.sqrt(sum((b-my)**2 for b in y))
    if sx==0 or sy==0: return float('nan')
    return sum((a-mx)*(b-my) for a,b in zip(x,y))/(sx*sy)
def rho_cell(items,kx,ky,sides=(0,1),sub=None,minc=4):
    X,Y,W=[],[],[]
    for t in range(T):
        for s in sides:
            c=[it for it in items if it['t']==t and it['s']==s and (sub is None or sub(it))]
            if len(c)<minc: continue
            X+=nr([it[kx] for it in c]);Y+=nr([it[ky] for it in c]);W+=nr([it['wc'] for it in c])
    rxy,rxw,ryw=pear(X,Y),pear(X,W),pear(Y,W)
    return (rxy-rxw*ryw)/math.sqrt((1-rxw**2)*(1-ryw**2))
def auc(items,k,sub=None):
    tot=0;n=0
    for t in range(T):
        a=[it[k] for it in items if it['t']==t and it['s']==1 and (sub is None or sub(it))]
        f=[it[k] for it in items if it['t']==t and it['s']==0 and (sub is None or sub(it))]
        if len(a)<5 or len(f)<5: continue
        u=sum(1 if x>y else 0.5 if x==y else 0 for x in a for y in f)/(len(a)*len(f))
        tot+=u*(len(a)+len(f));n+=len(a)+len(f)
    return tot/n if n else float('nan')
cl=lambda x,lo,hi:max(lo,min(hi,int(round(x))))
def corpus(rng,opt):
    out=[]
    for t in range(T):
        for s in (0,1):
            for i in range(NC):
                rec=rng.random()<(0.5 if s else 0.1)
                if rec:
                    d=rng.gauss(3.0,0.8) if opt=='a' else rng.gauss(1.6 if s else 0.8,1.0)
                else:
                    d=rng.gauss(0.5 if s else 0.2,0.5)
                z=rng.gauss(0,1)
                stance=(-1.3 if s else 1.3)-0.3*(d-1.0)+0.6*z
                lg=(-0.8 if s else 0.8)+rng.gauss(0,1)-0.3*d
                out.append(dict(t=t,s=s,rec=rec,d=d,st=stance,lg=lg,wc=rng.lognormvariate(5.0+(0.14 if s else 0),0.4)))
    return out
def reader(items,rng,tag,sysd,noise,sysk=None):
    for it in items:
        if sysk is None: it['sys'+tag]=(rng.gauss(0,sysd),rng.gauss(0,sysd),rng.gauss(0,sysd),rng.random())
        sd,sl,ss,sk=it['sys'+(sysk or tag)]
        it['d'+tag]=cl(it['d']+sd+rng.gauss(0,noise),0,4)
        it['lg'+tag]=cl(1.3*(it['lg']+sl+rng.gauss(0,noise)),-3,3)
        it['st'+tag]=cl(it['st']+ss+rng.gauss(0,noise),-2,2)
        it['k'+tag]=it['rec'] if sk>0.1 else (not it['rec'])
def disc(c,a,b,x):
    same=rho_cell(c,x+a,x+b); cross=max(abs(rho_cell(c,x+a,'st'+b)),abs(rho_cell(c,'st'+a,x+b)))
    return same,cross,same-cross
if __name__=='__main__':
 for opt in ('a','b'):
   for sysd,noise in ((0.9,0.8),(1.1,1.0)):
     rng=random.Random(11);R=[]
     for r in range(150):
         c=corpus(rng,opt)
         reader(c,rng,'1',sysd,noise);reader(c,rng,'2',sysd,noise);reader(c,rng,'1r',sysd,noise,sysk='1')
         sd,cd,dd=disc(c,'1','2','d');sl,clg,dl=disc(c,'1','2','lg')
         rt=rho_cell(c,'d1','d1r')
         desc=rho_cell(c,'d1','d2',sub=lambda it: (not it['k1']) and (not it['k2']))
         ps=min(rho_cell(c,'d1','d2',sides=(s,)) for s in (0,1))
         wr=rho_cell(c,'d1','st1')
         a_all=auc(c,'d1');a_desc=auc(c,'d1',lambda it: not it['k1'])
         R.append((sd,cd,dd,sl,clg,dl,rt,desc,ps,wr,a_all,a_desc))
     m=[st.fmean(x[i] for x in R if not math.isnan(x[i])) for i in range(12)]
     print(f"opt {opt} sys {sysd} noise {noise}: dep same {m[0]:.2f} cross {m[1]:.2f} disc {m[2]:.2f} | LG same {m[3]:.2f} cross {m[4]:.2f} disc {m[5]:.2f} | retest {m[6]:.2f} | desc-only {m[7]:.2f} | min per-side {m[8]:.2f} | within d,st {m[9]:.2f} | AUC all {m[10]:.2f} desc {m[11]:.2f}")
