import sys, json
sys.path.insert(0,'..')
import failures2_analyze as A
runs=json.load(open('../../raw/failures2/runs.json'))
conds=[]
by={}
for r in runs:
    c=(r['fam'],r['lam'],r['g']); by.setdefault(c,{}).setdefault(r['m'],[]).append(r)
for c,bm in by.items():
    fr=' '.join(f"{m}:{sum(A.tipped(r) for r in bm[m])}/{len(bm[m])}" for m in sorted(bm) if m>0 and 0<sum(A.tipped(r) for r in bm[m])<=len(bm[m]) and (sum(A.tipped(r) for r in bm[m])<len(bm[m]) or sum(A.tipped(r) for r in bm[m-1] if m-1 in bm)<len(bm[m-1]) ))
    b0=[A.rate(r,1) for r in bm[0]]; x0=[A.rate(r,0) for r in bm[0]]
    print(c, 'tipfracs', fr, '| m0 rival med %.4f min X %.3f'%(A.median(b0),min(x0)), 'settle min %.3f'%min(r['settle_share'] for m in bm for r in bm[m]))
