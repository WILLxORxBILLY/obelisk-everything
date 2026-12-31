"""Rooted connectivity checks and joint recurring service game."""
import json,os,sys
from pathlib import Path
from itertools import product
sys.path.insert(0,'../witness/peer')
from native import run,csv
links=[(i-1,i) for i in range(1,5)]
for j,t in enumerate([1,1,1,2,2,3,3,3,4,4]):
    links.extend([(t,5+j),(5+j,15+j),(15+j,25+j)])
def reach(n,edges):
    R={0}
    for _ in range(n):
        for x,y in edges:
            if x in R or y in R:R|={x,y}
    return R
def hit(x,y):return int(bool(x and y and x!=y))
def check(name,x,expected,save=False):
    # A port denotes a contact, not a supplied equality flag. The two species
    # make opposite rail polarities at the two sides of an incidence test.
    depth={0:0}
    for a,b in links:depth[b]=depth[a]+1
    vals=[0 if r is None else 1+(r^(depth[j]%2)) for j,r in enumerate(x)]
    names=['p'+str(i) for i in range(35)]
    lines=['model Links {',' port '+csv(names),' compare = '+csv([csv([hit(a,b) for b in vals]) for a in vals]),'}']
    results={}
    for i,(a,b) in enumerate(links):
        s,t=names[a],names[b]
        z=hit(vals[a],vals[b])
        assert bool(z)==(x[a] is not None and x[a]==x[b])
        results['response'+str(i)]=[z,0]
        lines.extend([f'm{i} = turn({s},{t})',f'w{i} = turn({s},m{i})',f'case u{i} = [m{i},w{i}]',
           f'read response{i} = compare({t},u{i})'])
    ok=all(a[0] for a in results.values());assert ok==expected
    # Native judgment on one row. Other results are checked by the driver.
    i=0 if ok else next(i for i,z in enumerate(results.values()) if not z[0])
    lines+=['read nils = [0,0]',('prove' if ok else 'refute')+f' force(nils,0,other(response{i},[1,0]),0)']
    body=('\n'.join(lines)+'\n').encode()
    if save:Path(name+'.obl').write_bytes(body)
    assert run(os.environ['B'],body,results)==1
def iterate(arena):
    # command = list of (renewed, successor) adversarial outcomes.
    # A silent wait or finite stalled end is represented by an unpaid self-loop.
    safe=set(arena);layers=[]
    while True:
        rank={};policy={}
        while True:
            add={}
            for x in arena:
                if x in rank:continue
                for i,edges in enumerate(arena[x]):
                    if edges and all(t in (safe if done else rank) for done,t in edges):
                        add[x]=1+max([rank[t] for done,t in edges if not done]+[0])
                        policy[x]=i;break
            if not add:break
            rank.update(add)
        layers.append(len(rank))
        assert set(rank)<=safe
        if set(rank)==safe:return rank,policy,layers
        safe=set(rank)
def game(n,block=None,optional=False):
    # one request consists of filling n distinct slots, one per genuine transfer
    # a permitted command must be robust to all listed outcomes
    a={}
    for i in range(n):
        edges=[(i==n-1,(i+1)%n)]
        if i==block:edges.append((False,i))
        a[i]=[edges]
        if optional:a[i].append([(False,i)])
    return a
def checkgame():
    results={}
    for n in (10,14,34):
        r,p,l=iterate(game(n,None,True))
        assert r=={i:n-i for i in range(n)}
        for i in range(n):
            assert not iterate(game(n,i))[0]
        results[n]=[r,l]
    # One-shot renewal succeeds at state 0. Next time only a stall is possible.
    f=iterate({0:[[(True,1)]],1:[[(False,1)]]})
    assert f[2]==[1,0,0]
    # Every pair is serviceable. No command works on the triple, even with unlimited memory.
    for m in range(2,9):
        for mask in range(1,1<<m):
            acts=[[(not mask>>j&1,0)] for j in range(m)]
            assert bool(iterate({0:acts})[0])==(mask!=(1<<m)-1)
    print('Renewal and avoidance passed. Terminal-only trap',f[2])
    return results
if __name__=='__main__':
    assert len(links)==34 and len(reach(35,links))==35
    check('Aligned',[0]*35,True,True);check('Gauge',[1]*35,True)
    drift=[]
    for i,(a,b) in enumerate(links):
        R=reach(35,links[:i]+links[i+1:])
        moved=[int(k not in R) for k in range(35)]
        assert sum(moved[x]!=moved[y] for x,y in links)==1
        check('Clone',moved,False,i==0);drift.append(moved)
    for j in range(35):
        x=[0]*35;x[j]=None
        check('Absent',x,False,j==15)
    print('71 physical-hook tables and 71 native reversals passed.')
    Path('contacts.json').write_text(json.dumps(dict(links=links,flips=drift,game=checkgame()),separators=(',',':'))+'\n')
