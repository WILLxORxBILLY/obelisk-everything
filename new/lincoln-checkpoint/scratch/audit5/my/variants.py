# What each premise does. Meanings as bitmasks over n independent start items unless said otherwise.
import itertools
from trace_lib import pc,mk,act
def pairsof(n): return list(itertools.combinations(range(n),2))
def frame(n,E):
    P=pairsof(n); return mk(n,sum(1<<k for k,p in enumerate(P) if p in E),P)
B=lambda img,u,v: pc(img[u]&v)&1
def name(u): return '+'.join('abcdefgh'[i] for i in range(8) if u>>i&1) or 'nothing'
two=frame(4,{(0,1),(2,3)}); chain=frame(4,{(0,1),(1,2),(2,3)}); one=frame(2,{(0,1)})
# 1. "a start item is forced yes" when the target is replaced (F19 crossing keeps the actor and replaces the target)
def reach(img,start,moves):
    seen={start}; todo=[start]
    while todo:
        X=todo.pop()
        for Y in moves(img,X):
            if Y not in seen: seen.add(Y); todo.append(Y)
    return seen
def crossing(img,X):       # X = sorted tuple (multiset)
    for i,a in enumerate(X):
        for j,x in enumerate(X):
            if i!=j and B(img,a,x): Z=list(X); Z[j]=a^x; yield tuple(sorted(Z))
for t,img,s in (('one pair',one,(1,2)),('two silent pairs',two,(1,2,4,8)),('chain of four',chain,(1,2,4,8))):
    H=reach(img,s,crossing); n=len(s)
    forced=[u for u in range(1<<n) if all(u in X for X in H)]; never=[u for u in range(1<<n) if all(u not in X for X in H)]
    print('1.',t,'F19 crossing (target replaced):',len(H),'states | forced yes:',[name(u) for u in forced],'| forced no:',[name(u) for u in never])
# 2. 'nothing' on one pair, no parity needed: the smallest failure of the "present thing" reading
print('2. one pair {a,b}: "nothing"=[a,a] is ever present under positive turns:',any(0 in X for X in reach(one,(1,2),crossing)))
# 3. if a query itself may act once (F18 states T_a for the pairing B of F8, i.e. for any generated query a)
for t,img,n in (('one pair',one,2),('two silent pairs',two,4),('chain of four',chain,4)):
    ok=[]
    for s in range(1,1<<n):
        ok.append(any(B(img,s,y) and (y^s^(y if B(img,y,y^s) else 0))==s for y in (1<<i for i in range(n))))
    print('3.',t,': nonzero queries that make themselves present in two acts (s turns a start item y, then y turns the result):',sum(ok),'of',len(ok))
# 4. what a silent act leaves
def clos(img,start,silent):
    X=set(start)
    while True:
        Y=set(X)
        for u in X:
            for v in X:
                if u==v: continue
                if B(img,u,v): Y.add(u^v)
                elif silent=='zero': Y.add(0)
                elif silent=='sum': Y.add(u^v)
        if Y==X: return X
        X=Y
for sil in ('copy','zero','sum'):
    X=clos(two,(1,2,4,8),sil); print('4. two silent pairs, silent act leaves',sil,': meanings present',len(X),'| nothing' ,0 in X,'| a+c',5 in X)
