import sys, json, math, random
sys.path.insert(0,'..')
import failures2_analyze as A
runs=json.load(open('../../raw/failures2/runs.json'))
by={}
for r in runs: by.setdefault((r['fam'],r['lam'],r['g']),{}).setdefault(r['m'],[]).append(r)
conds=list(by)
pre={c:{m:[(A.rate(r,1),A.tipped(r)) for r in rs] for m,rs in bm.items()} for c,bm in by.items()}
def tip_from(fr_by_m):
    # reuse A.tip_size with fake runs
    fake={m:[{'ch':[[0,1,0]] if t else [[1,0,0]]} for (_,t) in v] for m,v in fr_by_m.items()}
    return A.tip_size(fake)
rng=random.Random(7)
B=500
res={'all':[], 1.0:[],0.8:[],0.65:[], 'pooled_within':[], 'fam':[]}
for b in range(B):
    L={};T={}
    for c in conds:
        rb={m:[rng.choice(v) for _ in v] for m,v in pre[c].items()}
        a=[x for x,t in rb[3] if not t]; z=[x for x,t in rb[0]]
        L[c]=A.median(a)-A.median(z); T[c]=tip_from(rb)
    res['all'].append(A.spearman([L[c] for c in conds],[T[c] for c in conds]))
    pw=[]
    for lam in (1.0,0.8,0.65):
        u=[c for c in conds if c[1]==lam]
        s=A.spearman([L[c] for c in u],[T[c] for c in u]); res[lam].append(s); pw.append(s)
    res['pooled_within'].append(sum(pw)/3)
    # partial: residualize log leak and tip on lambda-means
    xs=[];ys=[]
    for lam in (1.0,0.8,0.65):
        u=[c for c in conds if c[1]==lam]
        mx=A.mean([math.log(L[c]) for c in u]); my=A.mean([T[c] for c in u])
        xs+=[math.log(L[c])-mx for c in u]; ys+=[T[c]-my for c in u]
    mx,my=A.mean(xs),A.mean(ys)
    res.setdefault('pearson_within_lam',[]).append(sum((x-mx)*(y-my) for x,y in zip(xs,ys))/math.sqrt(sum((x-mx)**2 for x in xs)*sum((y-my)**2 for y in ys)))
    # within (lam,g) cells: family comparison
    res['fam'].append(sum(1 for lam in (1.0,.8,.65) for g in (0,.5) if (L[('habit',lam,g)]>L[('plan',lam,g)])==(T[('habit',lam,g)]<T[('plan',lam,g)])))
def q(v,p): v=sorted(v); return v[int(p*(len(v)-1))]
for k,v in res.items():
    print(k, 'median %.2f  2.5%% %.2f  97.5%% %.2f'%(q(v,.5),q(v,.025),q(v,.975)), ' share<=-0.7: %.2f'%(sum(1 for x in v if x<=-0.7)/len(v)) if k!='fam' else '')
