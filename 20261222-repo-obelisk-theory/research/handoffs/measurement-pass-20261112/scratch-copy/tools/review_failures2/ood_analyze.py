import sys, json, math, random
sys.path.insert(0,'..')
import failures2_analyze as A
runs=json.load(open('../../raw/failures2/runs.json'))
by={}
for r in runs: by.setdefault((r['fam'],r['lam'],r['g']),{}).setdefault(r['m'],[]).append(r)
xs=[];ys=[]
for c,bm in by.items():
    xs.append(math.log(A.leak(bm)[0])); ys.append(A.tip_size(bm))
a,b=A.fit_line(xs,ys)
print(f"line fitted on the 12: tip = {a:.3f} + {b:.3f} * ln(leak)   (leak as a fraction)")
res=[]
for f in sys.argv[1:]: res+=json.load(open(f))
nb={}; drop={}
for r in res:
    if r['settle_share']<0.9: drop[r['tag']]=drop.get(r['tag'],0)+1; continue
    nb.setdefault(r['tag'],{}).setdefault(r['m'],[]).append(r)
rng=random.Random(11)
print(f"{'condition':40s} | leak@3 /1000 +- unc (n fail) | pred tip | true tip | miss | tip fractions near crossing | dropped")
for tag,bm in nb.items():
    L,U,n=A.leak_with_unc(bm,rng,3,1)
    tt=A.tip_size(bm)
    pred=a+b*math.log(L) if L>0 else float('nan')
    near=' '.join(f"{m}:{sum(A.tipped(r) for r in bm[m])}/{len(bm[m])}" for m in sorted(bm) if m>0 and 0<sum(A.tipped(r) for r in bm[m])<len(bm[m]) or (m>0 and m-1 in bm and sum(A.tipped(r) for r in bm[m])==len(bm[m]) and sum(A.tipped(r) for r in bm[m-1])==0))
    extra=''
    if 6 in bm and len(bm[6])>=20:
        L6,U6,n6=A.leak_with_unc(bm,rng,6,1); extra=f"  [leak@6 {L6*1000:.2f}+-{U6*1000:.2f}; pred from leak@6 in 24-units x2 = {2*(a+b*math.log(L6)):.1f}]"
    print(f"{tag:40s} | {L*1000:7.2f} +- {U*1000:5.2f} ({n:2d}) | {pred:6.2f} | {tt:6.2f} | {pred-tt:+5.2f} | {near} | {drop.get(tag,0)}{extra}")
