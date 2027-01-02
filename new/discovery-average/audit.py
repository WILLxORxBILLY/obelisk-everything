"""Check physical identifications and bias equations without evaluating the optimizer."""
from check import check,parse,D,save
from fractions import Fraction as Q
import json
from collections import Counter
def main():
    check('opt',True)
    data,trees,labels=parse('opt')
    lines=(D/'prices').read_text().splitlines()
    gain,scale=map(Q,lines[0].split())
    bias={int(x):int(y)/scale for x,y in (l.split() for l in lines[1:])}
    assert list(trees)==[0,*bias]
    cold=int((D/'attain.log').read_text().splitlines()[0].split()[1])/(270*scale)
    bias[0]=cold-gain
    transitions=json.loads((D/'matrix.json').read_text())
    rows={};tails={}
    for r,tree in trees.items():
        counts=Counter()
        def walk(u,t):
            if u is None: counts[t]+=1
            elif u[0]<0:walk(u[1],t+1)
            else:
                if u[1] is not None:walk(u[1],t)
                walk(u[2],t)
        walk(tree,0)
        assert sum(counts.values())==270
        tails[r]=[counts[t] for t in range(7)]
    for f,(r,_,_) in data.items():
        agg=Counter()
        for j,c in transitions[str(f)].items():agg[data[int(j)][0]]+=c
        v=[agg[k] for k in trees if k]
        assert sum(v)==270 and rows.setdefault(r,v)==v
        cost=sum(t*n for t,n in enumerate(tails[r]))
        assert cost+sum(bias[k]*n for k,n in agg.items())==270*(gain+bias[r])
    save('balances.json',dict(gain=str(gain),bias={k:str(bias[k]) for k in trees},turns=tails,counts=rows))
    print('mean',float(gain),'cold bias',float(bias[0]),'min',float(min(bias.values())),'max',float(max(bias.values())))
    print('cold counts',tails[0])
if __name__=='__main__':main()
