# Every law at once: a law is any choice of positive acts, so the cases are ALL histories. States = sets of meanings present (traces kept).
import itertools, random
def frame(n,edges):                               # n independent start marks, meanings = subsets
    adj=[0]*n
    for i,j in edges: adj[i]|=1<<j; adj[j]|=1<<i
    def B(u,v):
        s=0
        for i in range(n):
            if u>>i&1: s^=bin(adj[i]&v).count('1')&1
        return s
    par=lambda u:(bin(u).count('1')+sum(1 for i,j in edges if u>>i&1 and u>>j&1))&1
    return B,par
def histories(n,B,cap=200000):
    st=frozenset(1<<i for i in range(n)); seen={st}; todo=[st]
    while todo:
        X=todo.pop()
        for u in X:
            for v in X:
                if B(u,v) and u^v not in X:
                    Y=X|{u^v}
                    if Y not in seen:
                        seen.add(Y); todo.append(Y)
                        if len(seen)>cap: return None
    return seen
def name(u,n): return '+'.join('abcdef'[i] for i in range(n) if u>>i&1) or 'nothing'
out=[]
for title,n,E in (('one pair',2,[(0,1)]),('two silent pairs',4,[(0,1),(2,3)]),('a chain of four',4,[(0,1),(1,2),(2,3)])):
    B,par=frame(n,E); H=histories(n,B); H=sorted(H,key=lambda X:(len(X),sorted(X)))
    st={u:('forced yes' if all(u in X for X in H) else 'forced no' if all(u not in X for X in H) else 'free') for u in range(2**n)}
    even=[u for u in range(2**n) if not par(u)]; print(f'{title}: histories {len(H)} | forced yes {[name(u,n) for u in st if st[u]=="forced yes"]} | free {[name(u,n) for u in st if st[u]=="free"]} | forced no {[name(u,n) for u in st if st[u]=="forced no"]} | forced no = even parity: {set(even)=={u for u in st if st[u]=="forced no"}}')
    if n==4 and len(H)<=400:
        tag='silent' if (1,2) not in E else 'chain'
        o=[f'# {title}: a, b, c, d. Cases = all {len(H)} sets of meanings that some law can bring about (laws.py). "x is enacted" = its meaning is held by something present. Force (F16) decides.','model Histories {\n  case ['+', '.join(f'h{i}' for i in range(len(H)))+']\n}','read any = ['+', '.join('0' for _ in H)+']']
        for u in range(16):
            o.append(f'read q{u} = {[int(u in X) for X in H]}   # {name(u,4)}')
            o.append(f'prove force(any, 0, q{u}, '+{'forced yes':'1','forced no':'0','free':'"free"'}[st[u]]+')')
        open(f'enact_{tag}.obl','w').write('\n'.join(o)+'\n')
# how much can ever be enacted from independent marks?
rnd=random.Random(7)
def rank(rows):
    rows=list(rows); r=0
    while rows:
        p=rows.pop()
        if p: r+=1; low=p&-p; rows=[x^p if x&low else x for x in rows]
    return r
for n in (2,4,6):
    pairs=list(itertools.combinations(range(n),2)); G=[E for k in range(len(pairs)+1) for E in itertools.combinations(pairs,k)] if n<6 else [[e for e in pairs if rnd.random()<rnd.choice((.3,.5,.7))] for _ in range(400)]
    res={}; full=tot=viol=0
    for E in G:
        B,par=frame(n,E)
        if rank([sum(1<<j for i2,j2 in E for j in ((j2,) if i2==i else (i2,) if j2==i else ())) for i in range(n)])<n: continue
        X=set(1<<i for i in range(n)); fr=set(X)
        while fr:
            new={u^v for u in X for v in fr if B(u,v)}-X; X|=new; fr=new
        odd=sum(par(u) for u in range(2**n)); tot+=1; viol+=any(not par(u) for u in X); full+=len(X)==odd; res[(len(X),odd)]=res.get((len(X),odd),0)+1
    print(f'{n//2} pair(s), {tot} independent starts: something even was made in {viol} | everything odd was made in {full} | (most that is ever enacted, odd queries) of {2**n-1}: {res}')
