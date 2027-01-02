# noCopy ("fire a positive pair only if nothing present means u+v") on more than one pair: does the run stop after one round? And one at a time instead of in rounds?
import itertools, random
def B(u,v,r): return sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
def rounds(st,r):
    R=list(st); n=[len(R)]
    while True:
        P=set(R); new=[u^v for u in R for v in R if B(u,v,r) and (u^v) not in P]
        if not new: return n
        R+=new; n.append(len(R))
        if len(R)>4000: return n+['...']
def single(st,r,seed):
    R=list(st); rnd=random.Random(seed)
    while True:
        P=set(R); c=[(u,v) for u in R for v in R if B(u,v,r) and (u^v) not in P]
        if not c: return sorted(R)
        u,v=rnd.choice(c); R.append(u^v)
print('one pair [x,y]: items per round',rounds([1,2],1),'| one act at a time:',{tuple(single([1,2],1,s)) for s in range(50)})
print('chain of four on two pairs: items per round',rounds([1,2,5,8],2),' other start [1,2,4,8]:',rounds([1,2,4,8],2))
