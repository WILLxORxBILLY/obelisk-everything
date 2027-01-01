from reuse import *
from discover import read,classes
from transport import carry,first
from returns import solve
def main(path):
    data=json.loads(Path(path).read_text())
    assert data['rank']==4 and data['trials']['2']['flip'] is None and data['trials']['4']['lift']==20
    for x,W in data['cases']:
        assert W==json.loads(json.dumps(solve(4,x)[0]))
    raw=dict((tuple(w),s) for w,s in dict(data['cases'])[5])
    a=json.loads(read('evidence/atlas.json'))
    P=[tuple('ABCDE'.index(i) for i in q['h']) for q in a['rows']]
    assert {w:r['p'] for w,r in zip(P,a['rows']) if r['p'] is not None}==raw
    pairs=[carry(w,4,(0,2)) for w in P]
    lamp=[int(u>v) for u,v in pairs]
    term=[1+raw[w] if w in raw else 0 for w in P]
    grade=[z['g'] for z in a['rows']]
    assert classes(grade)==classes([tuple(sorted(z)) for z in pairs])
    pos={w:j for j,w in enumerate(P)};n=len(P)
    actions=[[pos.get(w+(i,),n) for w in P]+[n] for i in range(5)]
    c=Core()
    def close(tag,goal):
        r=c(tag,records=goal+[9],targets=list(range(n+1)),actions=actions)['memory']['ids']
        assert r[-1]==max(r) and r.count(r[-1])==1
        return r[:-1]
    u=close('legal',[0]*n);s=close('signed',term)
    assert classes(zip(u,lamp))==s==[z['q'] for z in a['rows']]
    assert classes(zip(u,grade))==u
    reps=c('order',records=u,targets=s,probes=[lamp])['repair']
    assert reps['minimum']==1
    c.close()
    split=[j for j in set(u) if len({l for a,l in zip(u,lamp) if a==j})==2]
    assert len(split)==25
    # Complete moving histories plus one arbitrary control rank.
    tested=0
    for d in (2,4,6):
        for w,b in solve(d,3)[0]:
            assert int(carry(w,d,(0,1))==(1,0))==b
            tested+=1
    print(len(set(u)),len(set(s)),len(set(pairs)),len(split),tested)
    dump('orientation.json',dict(ordered=pairs,orientation=lamp,legal=u,signed=s,split=sorted(split),controls=tested))
if __name__=='__main__':main(sys.argv[1])
