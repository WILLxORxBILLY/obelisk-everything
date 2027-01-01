from machine import *
from partial import check,merge
def price(r,t):
    fibres=collections.defaultdict(set)
    for x,y in zip(r,t):fibres[x].add(y)
    k=max(map(len,fibres.values()))
    local=[{v:i for i,v in enumerate(sorted(fibres[x]))} for x in r]
    probes=[[(local[j][v]>>b)&1 for j,v in enumerate(t)] for b in range((k-1).bit_length())]
    return k,probes
def main():
    begin=time.perf_counter()
    names,A,_=load();n=len(names)
    D=list(map(len,names));P=[j%2 for j in D];I=list(range(n))
    S=merge(list(zip(*A)),0,51)[1]
    L={'empty':[0]*n,'parity':P,'depth':D,'identity':I,'merge':S}
    assert all(check(v,A) for v in L.values())
    c=Core();ledger=[]
    for i,r in L.items():
        for j,t in L.items():
            k,probes=price(r,t)
            rep=c(i+'-'+j,records=r,targets=t,probes=probes)['repair']
            assert rep['sufficient'] and rep['minimum']==len(probes)
            ledger.append([i,j,k,len(probes)])
    # Use root / ABCDE (depth five) for a crossing with parity.
    assert check(S,A) and S[0]==S[51] and P[0]!=P[51]
    s=[int(i==51 or i==0) for i in I]
    assert price(S,s)[0]==price(P,P)[0]==1 and price(P,s)[0]==price(S,P)[0]==2
    # Prices of two derivable Boolean demands on two stable alternatives.
    src='''model Price {
 port [p,q]
 compare = [2,1]
}
read parity = [1,0,1,0]
read ask = [1,1,0,0]
read diff = other(parity,ask)
read same = other(diff,diff)
read joint = change(parity,ask)
prove force(parity,1,diff,"free")
prove force(ask,1,diff,"free")
refute covers(parity,diff)
refute covers(ask,diff)
prove covers([parity,ask],diff)
prove force(joint,1,diff,0)
rule = derive([parity,ask],diff)
prove derive([parity,ask],diff)
'''
    questions=[P,s];records=[P,S]
    actual=[price(rr,q)[0]-1 for q in questions for rr in records]
    assert actual==native('Price',src)['values']['diff']
    m=c('valuation',records=[1,0,1,0],targets=actual,probes=[[1,1,0,0]])['repair']
    assert m['minimum']==1
    c.close()
    dump('value.json',dict(ledger=ledger,classes={k:len(set(v)) for k,v in L.items()},
        crossing=actual,other=S,probe=m))
    print(ledger,actual,time.perf_counter()-begin)
if __name__=='__main__':main()
