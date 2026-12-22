import json, fa, collections
runs=json.load(open('../../raw/failures/runs.json'))
# persistence after release for tipped runs
k=collections.Counter()
for r in runs:
    if fa.tipped(r):
        last=r['rec'][-1]; k['tipped']+=1
        if last[0]/sum(last)<0.5: k['still off original at end of recovery']+=1
        if last[1]/sum(last)>0.5: k['on rival at end of recovery']+=1
print(dict(k))
# when is tipping decided? bin of first crossing for tipped runs, m=6..8
first=collections.Counter()
for r in runs:
    if fa.tipped(r) and 5<=r['m']<=8:
        for i,b in enumerate(r['ch']):
            if b[0]/sum(b)<0.5: first[i]+=1; break
print('first 5,000-meeting challenge bin with original share <0.5 (tipped runs, m 5-8):',sorted(first.items()))
# pull dial rho, X0 restricted, 8 conds
A_x0=[5.0,4.4,4.8,6.1,3.6,4.9,3.9,6.2]; T_x0=[5.5,6.5,7.43,7.75,5.5,5.57,6.5,7.0]
print('pull dial 8 conds X0 rho %.2f; habit only %.2f'%(fa.spearman(A_x0,T_x0),fa.spearman(A_x0[:4],T_x0[:4])))
# share of A predictions below truth
A=[5.0,4.6,3.8,2.6,10.5,2.1,3.6,4.9,3.9,6.2,1.5]; T=[5.5,5.6,7.43,7.67,5.8,3.5,5.5,5.57,6.5,7.0,3.42]
print('A below truth in',sum(a<t for a,t in zip(A,T)),'of',len(A))
