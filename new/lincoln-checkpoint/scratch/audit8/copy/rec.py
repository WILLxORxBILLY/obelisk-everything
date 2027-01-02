# The fixed law, by complete search over records: which questions can a plain record ask? h = list of start items; after each item acts, y acts.
import itertools, sys
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit8/copy/rule.py').read().split("if __name__")[0])
def records(n,E,Y,cap=10**6):
    D=table(n,E); P=letters(n,D,Y); Bs=[world(n,D,r) for r in Y]; s=tuple([1<<n]*len(Y)); seen={s:()}; fr=[s]; Q={}
    while fr:
        nx=[]
        for u in fr:
            q=tuple(b(1<<n,x) for b,x in zip(Bs,u)); Q.setdefault(q,seen[u])
            for c in range(n):
                v=tuple(P[n][k][P[c][k][x]] for k,x in enumerate(u))
                if v not in seen and len(seen)<cap: seen[v]=seen[u]+(c,); nx.append(v)
        fr=nx
    return Q,len(seen),len(seen)<cap
if __name__=='__main__':
    for name,n,E,Y in (('one pair a,b: things a,b,a+b',2,[(0,1)],(1,2,3)),('two silent items',2,[],(1,2,3)),('three silent items',3,[],tuple(range(1,8))),('two silent pairs, the six pair things',4,[(0,1),(2,3)],(1,2,3,4,8,12)),
                       ('a-b plus a silent item',3,[(0,1)],tuple(range(1,8))),('chain a-b-c',3,[(0,1),(1,2)],tuple(sorted(set(range(1,8)))))):
        Q,st,fin=records(n,E,Y); t=sum(q<=set(Y) for q in triples(n,table(n,E),E)); want=5**t*2**(len(Y)-3*t)
        print(f'{name}: {len(Q)} questions, the rule says {want}; longest record needed {max(map(len,Q.values()))}; states {st}{"" if fin else " (stopped)"}')
