# SPDX-License-Identifier: MIT
"""Planning for the own-target pilot (tracker #55), part B: noise-free statistics of every world (no blurred record
scored) and predicted pass counts from a noncentral chi-square model of checks M and G1 (G2 taken as 0.95 (n = 5) or
0.8 (n = 2) where the noise-free rule beats the line, else 0.3), computed before predictions.md was written.
Needs tg.pkl from planning_targets.py in the working directory. Usage: /usr/bin/python3 -u planning_noise_free.py CACHE.json"""
import sys, time, math, pickle, statistics as stt, multiprocessing as mp
P=__import__("os").path.dirname(__import__("os").path.abspath(__file__))
sys.path.insert(0,P)
import own_target_pilot as O
T,V,G,G4,lik,D,NK=O.T,O.V,O.G,O.G4,O.lik,O.D,O.NK

def ncx2_sf(k, lam, c, terms=400):
    # P(ncchi2(k, lam) > c) via Poisson mixture of central chi2 sf
    def chi2_sf(df, x):
        # regularized upper gamma Q(df/2, x/2)
        a=df/2.0; xx=x/2.0
        # series for P then 1-P
        if xx < a+1:
            s=term=1.0/a; n=a
            for _ in range(1000):
                n+=1; term*=xx/n; s+=term
                if term<s*1e-15: break
            P=s*math.exp(-xx+a*math.log(xx)-math.lgamma(a))
            return 1-P
        # continued fraction
        b=xx+1-a; cc=1e300; d=1/b; h=d
        for i in range(1,1000):
            an=-i*(i-a); b+=2; d=an*d+b; d=1/d if d!=0 else 1e300; cc=b+an/cc; dl=d*cc; h*=dl
            if abs(dl-1)<1e-15: break
        return math.exp(-xx+a*math.log(xx)-math.lgamma(a))*h
    if lam==0: return chi2_sf(k,c)
    tot=0.0
    mu=lam/2; lo=max(0,int(mu-12*math.sqrt(mu)-60)); hi=int(mu+12*math.sqrt(mu)+60)
    for j in range(lo,hi):
        w=math.exp(-lam/2+j*math.log(lam/2)-math.lgamma(j+1))
        tot+=w*chi2_sf(k+2*j,c)
    return tot

if __name__=="__main__":
    tg=pickle.load(open("tg.pkl","rb"))
    with mp.Pool(4, initializer=T._init, initargs=(sys.argv[1],)) as pool:
        base=pool.map(T.truth,[(s,d) for s in T.SEEDS for d in D])
        truth={(s,d):r for s,d,r in base}
        worlds={m:{} for m in O.OWN+("decel_in","equal")}
        for s,x,ds,recs6,hx,tc,nrec in tg:
            assert recs6==truth[(s,x)]
            worlds["own_route"].setdefault(s,{})[x]=O.route_world(recs6,hx,ds)
            for m,q in O.FACTORS.items(): worlds[m].setdefault(s,{})[x]=O.chord_world(recs6[0],hx,q)
            worlds["equal"].setdefault(s,{})[x]=recs6
            worlds["decel_in"].setdefault(s,{})[x]=G4.step_path(truth[(s,"tent")][0],G4.STEPS["decel_in"])
        outs={m:pool.map(V.job,[(s,0.0,0,worlds[m][s]) for s in T.SEEDS],chunksize=2) for m in worlds}
    for m in ("equal","decel_in")+O.OWN:
      for n in (5,2):
        for ti,x in enumerate(D):
            l1=[];lm=[];l3=[];g2r=[];dec=[0,0,0];decr=[0,0,0];decs=[]
            for (seed,_,j,res) in outs[m]:
                recs,grid,route=res[x]
                wins=list(range(n))
                sse=G.line_sse(recs[:n+1]); l1.append(sse)
                lm.append(math.dist(recs[n],recs[0])**2/2)
                l3.append(G4.perp_sse(recs[:n+1]))
                fc=[min(sum(grid[xx][w][ki] for w in wins) for ki in range(NK)) for xx in range(3)]
                rt=[sum(route[xx][w] for w in wins) for xx in range(3)]
                g2r.append((min(fc)/(6*len(wins)), sse/(3*(n+1)-6)))
                dec[fc.index(min(fc))]+=1; decr[rt.index(min(rt))]+=1; decs.append(fc.index(min(fc)))
            out=[]
            for sg in (0.01,0.03):
                for fac in (1.0,1.25):
                    sc=sg*fac; dof=3*(n+1)-6; crit=G.CHI2_99[dof]
                    ps=[]; edec=[0.0,0.0,0.0]
                    for i in range(60):
                        pg1=ncx2_sf(dof,l1[i]/sg**2,crit*(sc/sg)**2)
                        pm=ncx2_sf(3,lm[i]/sg**2,V.CHI2_3_99*(sc/sg)**2)
                        g2=(0.95 if n==5 else 0.8) if g2r[i][0]<g2r[i][1] else 0.3
                        p=pm*pg1*g2; ps.append(p); edec[decs[i]]+=p
                    # Poisson-binomial P(>=4)
                    dist=[1.0]
                    for p in ps:
                        nd=[0.0]*(len(dist)+1)
                        for k,v in enumerate(dist): nd[k]+=v*(1-p); nd[k+1]+=v*p
                        dist=nd
                    pb=sum(dist[4:])
                    out.append(f"s{sg} x{fac}: E[all]={8*sum(ps):.0f}/480 P(batch)={pb:.2f} Edec(fc)={'/'.join('%.0f'%(8*e) for e in edec)}")
            print(f"{m:13s} n{n} {x:6s} lamG1/s^2@.01 med {stt.median(l1)/1e-4:8.1f} q10 {sorted(l1)[6]/1e-4:7.1f}; lamG3 med {stt.median(l3)/1e-4:6.2f}; noise-free G2 (rule<line) {sum(1 for a,b in g2r if a<b)}/60; nf dec free_cell {dec} route {decr} | "+" | ".join(out))
