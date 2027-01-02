# Items are derivations: a start item, or [actor, target]. Doing the same act twice makes the same derivation, so nothing new.
# A law reads how many items are present (2, 3, 4, or 5 and more) and performs positive pairs. At each stage ANY non-empty set of allowed acts may be done.
import itertools, random
B=lambda u,v:((u&1)*(v>>1)+(u>>1)*(v&1))%2
def mean(d): return d if isinstance(d,int) else mean(d[0])^mean(d[1])
def acts(X,law):
    if not law[min(len(X),5)-2]: return []
    return [(i,j) for i in X for j in X if i!=j and B(mean(i),mean(j)) and (i,j) not in X]
CAP=6
def outcomes(start,law):
    # every state that can be reached and is then stuck, or that grows past CAP items ("goes on")
    seen={frozenset(start)}; todo=[frozenset(start)]; ends=set()
    while todo:
        X=todo.pop(); A=acts(X,law)
        if not A: ends.add(X); continue
        for r in range(1,min(len(A),CAP+1-len(X)+1)+1):
            for s in itertools.combinations(A,r):
                Y=X|set(s)
                if len(Y)>CAP: ends.add('goes on'); continue
                if Y not in seen: seen.add(Y); todo.append(Y)
    return ends
rows=[]
print('laws that read how many items are present, from {is, isnt}; allowed at (2, 3, 4, 5+):')
for law in itertools.product((0,1),repeat=4):
    if not law[0]: continue
    e=outcomes([1,2],law); rows.append((law,int(len(e)==1))); print('  ',law,'different endings by order:',len(e),'| order never matters:',len(e)==1)
# schedules of the full law make the same items; "again every round" does not
def full(X): return [(i,j) for i in X for j in X if i!=j and B(mean(i),mean(j)) and (i,j) not in X]
def depth(d): return 0 if isinstance(d,int) else 1+max(map(depth,d))
rnd=random.Random(6); D2=set([1,2])
for _ in range(2): D2|=set(full(D2))
ok=0
for _ in range(200):
    X={1,2}; todo=True
    while True:                       # random order, only acts whose result has depth 2 or less
        A=[a for a in full(X) if depth(a)<=2]
        if not A: break
        X|=set(rnd.sample(A,rnd.randint(1,len(A))))
    ok+=X==D2
print('every positive pair, 200 random orders: same items up to depth 2 in',ok)
def again(order):                     # copies counted: each sweep performs every positive pair of what is there, again
    X=[1,2]
    for step in range(2):
        P=[(i,j) for i in range(len(X)) for j in range(len(X)) if B(X[i],X[j])]
        if order=='together': X=X+[X[i]^X[j] for i,j in P]
        else:
            k=0
            while k<len(X):
                for j in range(len(X)):
                    if j!=k and B(X[k],X[j]) and len(X)<400: X.append(X[k]^X[j])
                k+=1
                if k>=len(P): break
    return len(X)
print('"again every round", two sweeps: items if all act together',again('together'),', if they act one after another',again('one by one'))
o=['# Laws of performing that may read how many items are present, from {is, isnt}. "order_free" was measured by orders.py over every order of acts. Force decides.',
 'model Laws {\n  case ['+', '.join('l'+''.join(map(str,l)) for l,_ in rows)+']\n}']
for k,n in enumerate(('at2','at3','at4','at5')): o.append(f'read {n} = {[l[k] for l,_ in rows]}')
o.append(f'read order_free = {[f for _,f in rows]}\nread some = [1, 1, 1, 1, 1, 1, 1, 1]')
o+=['# every law here takes a first step (at2 = 1)','prove force(order_free, 1, at3, 1)','prove force(order_free, 1, at4, 1)','prove force(order_free, 1, at5, 1)','prove force(some, 1, at3, "free")','prove force(some, 1, at5, "free")']
open('noclock_force.obl','w').write('\n'.join(o)+'\n')
