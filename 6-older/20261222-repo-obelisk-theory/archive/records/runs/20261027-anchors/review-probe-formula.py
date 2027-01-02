import sys, json, os, math
sys.dont_write_bytecode = True
RUN = sys.argv[1]; sys.path.insert(0, RUN)
import anchors77 as A
J = json.load(open(os.path.join(RUN, "results77.json")))["results"]
# independent formula: Var(b_d)=s^2/(k*Sd), Var(b_h)=s^2/(k*Sh); rho=f*b_h/b_d -> rho-1 ~ (b_h-1) - (b_d-f)/f
def sxx(v): mu=sum(v)/len(v); return sum((x-mu)**2 for x in v)
rat_small=[]; rat_big=[]
for key,r in J.items():
    c=r["cell"]
    if c["arm"]!="main" or c["reader"]!="G" or c["dist"]=="S0": continue
    f={"S1":.9,"S2":1.1,"S3":.9,"S4":1.1}[c["dist"]]
    hs,ds=A.anchor_positions(c["layout"],c["m"])
    sd=c["par"]*math.sqrt(1/(f*f*c["k"]*sxx(ds))+1/(c["k"]*sxx(hs)))
    ratio=r["p95_absrho"]/(1.96*sd)
    (rat_small if sd<=0.05 else rat_big).append((ratio,key))
for name,v in (("sd<=0.05",rat_small),("sd>0.05",rat_big)):
    v.sort(); print(name, len(v), "ratio min %.3f max %.3f"%(v[0][0],v[-1][0]), v[0][1], v[-1][1])
# pick geometry: height anchors at ends of writers' height range
s=0.01; f=0.9
for hlo,hhi in ((0.1,0.9),(0.40,0.85),(0.45,0.80)):
    Sd=sxx([0,1.2]); Sh=sxx([hlo,hhi])
    for k in (3,5,10):
        sd=s*math.sqrt(1/(f*f*k*Sd)+1/(k*Sh)); print("h anchors",hlo,hhi,"k",k,"P95 %.4f"%(1.96*sd))
    kn=(1.96/0.03)**2*s*s*(1/(f*f*Sd)+1/Sh); print("   k needed %.1f"%kn)
# step reader I0.5: per-read sd and k needed ignoring bias; and with first-moment bias of S4 wide m2
sig=0.1*math.sqrt(0.25+1/12)
for f in (0.9,1.1):
  kn=(1.96/0.03)**2*sig*sig*(1/(f*f*0.72)+1/0.32); print("I0.5 k needed (gaussian approx) f",f,"%.1f"%kn)
bias=0.0230
# k needed so that |bias|+1.96 sd <= 0.03 roughly (rough): sd <= (0.03-bias)/1.96
sdmax=(0.03-bias)/1.645
kn=sig*sig*(1/(0.81*0.72)+1/0.32)/sdmax**2*1.0; print("I0.5 S4 wide m2 with bias 0.023, k needed approx (one-sided) %.0f"%kn)
