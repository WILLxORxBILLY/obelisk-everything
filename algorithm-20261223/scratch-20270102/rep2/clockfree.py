import itertools, random, collections
n=33; M=3**n-1; D=M//2; j0=(D+1)//2
starts=[(j0*pow(9,k,D))%D for k in range(n)]
rows=[[(18*((pow(3,t,D)*j)%D))//D for t in range(n)] for j in starts]
def identifies(S):
    return len({tuple(r[t] for t in S) for r in rows})==len(rows)
crit=lambda S:len(set(S)|{(t+1)%n for t in S})>=32
fail=[]; agree=True
for tri in itertools.combinations(range(n),3):
    S=[t for t in range(n) if t not in tri]
    idf=identifies(S); agree&= idf==crit(S)
    if not idf: fail.append(tri)
pairs=collections.Counter(p for tr in fail for p in itertools.combinations(tr,2))
edges=[p for p,c in pairs.items() if c>=2]
adj=collections.defaultdict(set)
for a,b in edges: adj[a].add(b); adj[b].add(a)
cycle=len(edges)==n and all(len(adj[v])==2 for v in range(n))
seen={0}; st=[0]
while st:
    x=st.pop()
    for y in adj[x]:
        if y not in seen: seen.add(y); st.append(y)
cycle&= len(seen)==n
random.seed(4); rand_ok=True
for _ in range(3000):
    S=[t for t in range(n) if random.random()<random.choice([.5,.8,.9,.95])]
    rand_ok&= identifies(S)==crit(S)
print("starts distinct:",len(set(starts))==n,"| failing triples:",len(fail),"of",len(list(itertools.combinations(range(n),3))),"| criterion agrees on all triples:",agree,"| on 3,000 random subsets:",rand_ok)
print("graph of pairs in two failing triples is one cycle through all 33 tests:",cycle,"| neighbours of test 0:",sorted(adj[0]))
