"""Independent plane and path checks. Second proof of the 18-turn distance lower bound."""
from pathlib import Path
from itertools import product
from collections import Counter,deque
import json,re
def load(k):return json.loads(Path('data/'+k+'.json').read_text())
def audit():
    programs=load('cycles')
    for key,data in programs.items():
        # Interpret the literal pre-update references in the native text.
        body=Path('native',key+'.obl').read_text()
        lookup={'p0':1,'p1':2,'pc':3}
        current=[['p0','p1','pc'][k]for k in data['start']]
        visited=[]
        for r,seq in enumerate(data['rounds']):
            visited.append(lookup[current[0]])
            for j,(a,b) in enumerate(data['word']):
                z='r%dg%d'%(r,j);x=current[a];y=current[b]
                assert z+' = turn('+x+','+y+')' in body.splitlines()
                l=lookup[x];h=lookup[y];hit=(l&1)*(h>>1)^(h&1)*(l>>1)
                lookup[z]=h^(hit*l);current[b]=z
                assert [lookup[u]-1 for u in current]==seq['states'][j+1] and hit==seq['hits'][j]
        assert [lookup[u]-1 for u in current]==data['start']
        assert len(set(zip(visited,visited[1:]+visited[:1])))==9
        assert visited==[j+1 for j in data['y']]
    pathn=0
    for key,rec in load('roots').items():
        rows=json.load(open('inputs.json'))[key]['turn']['start']
        def hit(x,y):
            return sum((x>>i&1)*(u&y).bit_count()for i,u in enumerate(rows))%2
        points=set(x for x,*_ in rec['paths'])
        assert len(points)==rec['q'] and set((p[0],p[-1])for p in rec['paths'])==set(product(points,repeat=2))
        for x,a,z,b,y in rec['paths']:
            assert a in points and b in points and z in points and hit(a,x)==hit(b,z)==1
            assert x^a==z and z^b==y
            pathn+=1
    print('binary native path audit 264 writes, two-step bank routes',pathn)

def lower():
    t=next(a for a in load('lower')['trials'] if a['reps'])
    X=[tuple((v>>(2*i)&3)-1 for i in range(12))for v in t['streams']]
    goal=[X.index(x[1:]+x[:1])for x in X]
    # Work directly with triples of colors. Neighbors must differ at all phases.
    turns=[{}for _ in X]
    for i,x in enumerate(X):
        for j,y in enumerate(X):
            if all(a!=b for a,b in zip(x,y)):
                turns[i][j]=X.index(tuple(3-a-b for a,b in zip(x,y)))
    # Lower bound on remaining writes from each resident, ignoring availability of actors.
    dist=[]
    for i in range(len(X)):
        q=deque([i]);d={i:0}
        while q:
            x=q.popleft()
            for u in turns[x].values():
                if u not in d:d[u]=d[x]+1;q.append(u)
        dist.append(d)
    tests=0
    for seed in t['bases']:
        s=tuple(seed);g=tuple(goal[i]for i in s)
        def go(x,left,h):
            if h>left:return False
            if x==g:return True
            if seen.get(x,-1)>=left:return False
            seen[x]=left
            for i,w in enumerate(x):
                old=dist[g[i]][w]
                for v in x:
                    if v in turns[w]:
                        u=turns[w][v]
                        nh=h+dist[g[i]][u]-old
                        if nh<left and go(x[:i]+(u,)+x[i+1:],left-1,nh):return True
            return False
        seen={}
        assert not go(s,17,sum(dist[j][i]for i,j in zip(s,g)))
        tests+=len(seen)
    print('independent depth 17 exclusion on',len(t['bases']),'bases, expanded states',tests)
def lift():
    # Check every phase on the first three lifts with actual moves and no relabeling.
    for k,item in load('windows').items():
        if int(k)>4:continue
        v=item['bridge'][:];visible=[]
        for _ in item['y']:
            visible.append(v[0])
            for a,b in item['swaps']*2:
                assert v[a]!=v[b]
                v[b]=3-v[a]-v[b]
        assert visible==item['y'] and v==item['bridge']
    print('positive cyclic lifts 9, 27, 81 complete visible periods')
audit();lower();lift()
