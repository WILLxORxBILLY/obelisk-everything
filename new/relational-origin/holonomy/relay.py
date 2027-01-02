"""Run an anonymous 100-call service from comparisons alone.
The program can be compiled once, and then executed with the traces removed."""
from optimum import *
START=[7,0,3,0,4,0,1,2,4]
INSERT=[(20,4),(23,4),(29,4),(37,4),(52,2),(56,2),(56,4),(59,4),(66,4),(74,4),(80,2),(83,2)]
def sequence(t):
    for a in START:yield a,6,None
    for n,u in enumerate(views[t]['work']):
        for j,a in INSERT:
            if (n+shift(t))%88==j:yield a,6,n
        yield u['src'],u['dst'],n
def decode(H,last=None):
    key,P0=canonical(H)
    if len(P0)==1:return key,(),P0[0]
    if last is None:raise ValueError('unordered entrance needs orientation')
    S=[(tuple(sorted([p.index(a)for a in last])),p)for p in P0]
    e=min(k for k,p in S)
    p,=[p for k,p in S if k==e]
    return key,e,p
def keystr(key):
    h,e=key
    return ','.join(map(str,h))+'|'+','.join(map(str,e))
def select(T,H,last=None):
    key,e,p=decode(H,last)
    a,b=T[keystr((key,e))]
    return p[a],p[b]
def generate():
    T={};data={};status={};codes={};sign={};targets={}
    for t in D:
        G,last=setup(t);old=start(t);records=[];commands=[]
        for k,(a,b,n)in enumerate(sequence(t)):
            H=gram(G)
            key,e,p=decode(H,last if k==0 else None)
            assert bool(e)==(k==0)
            if k==0:
                _,P0=canonical(H)
                assert len({(q.index(a),q.index(b))for q in P0})==2
            obs=keystr((key,e));output=[p.index(a),p.index(b)]
            assert T.setdefault(obs,output)==output
            code=codes.setdefault(obs,len(codes))
            rel=null(H);s=scalar(G,[j for j in p if hit(rel,j)])
            assert sign.setdefault(obs,s)==s
            stage='launch' if n is None else 'write'if b==6 else 'move'
            f=dict(stage=stage,step=k,n=n,src=a,dst=b,word=[literal(u)for u in G],
                   H=H,id=code,closure=s,dep=rel)
            if n is not None:
                u=views[t]['work'][n]
                if k==len(START):assert G==old
                assert G[:6]+G[7:]==old[:6]+old[7:]
                mode=next(j for j in [-1,2,4]if G[6][0]==old[6][0]^(0 if j<0 else G[j][0]))
                assert status.setdefault(obs,(stage,(n+shift(t))%88,mode))==(stage,(n+shift(t))%88,mode)
                r=72^(0 if mode<0 else 1<<mode)
                assert parity(H[7],r)==0 and parity(H[8],r)==1
                reply=hit(H[6],3)
                assert reply==(mode!=-1)
                f.update(mode=mode,reply=reply,at=u['at'],target=u['dst'],role=r,original=u['scalar'])
                if b!=6:
                    if n in twins[t]:
                        z=scalar(old,cycle(u['h']))
                        assert z==1-reply
                        f.update(split=twins[t][n],phase=z)
                        assert targets.setdefault(obs,z)==z
                    old[b]=hot(old[a],old[b])
            commands.append((a,b));records.append(f)
            G[b]=hot(G[a],G[b])
        assert G==old==start(t)
        for a,b in commands[::-1]:G[b]=mul(G[b],G[a],True)
        assert G==setup(t)[0]
        data[t]=records
        print(t,'launch 9, unsigned service 100, signed recovery and true inverse OK',
              'marker levels',sorted(Counter(x['mode']for x in records[9:]).items()))
    assert len(T)==118 and len(status)==100 and len(targets)==20
    # Test the cap edge shifted to its reflected image.
    for t in D:
        G,e=setup(t);H=gram(G)
        assert select(T,H,e)==(7,6)
        R=canonical(H)[1];p,q=R
        flip=tuple(q[p.index(i)] for i in P)
        alt=select(T,H,tuple(flip[j]for j in e))
        assert alt!=(7,6)
        print(t,'opposite initial incidence selects',alt)
    print(len(T),'graph rules, 100 working classes, 20 split positions, zero sign reads after first selection')
    return T,data
def playback(T,t,rounds):
    # State going to the selector consists only of current comparison answers.
    # Exercise with an arbitrary changing presentation. No path index is passed.
    G,last=setup(t);result=[]
    for k in range(9+100*rounds):
        p=tuple(((1,2,4,5,7,8)[k%6]*j+k//4)%9 for j in P)
        h=gram([G[j]for j in p])
        args=(tuple(p.index(j)for j in last),)if not k else ()
        i,j=select(T,h,*args)
        a,b=p[i],p[j]
        result.append((a,b,list(map(literal,G))))
        G[b]=hot(G[a],G[b])
    assert G==start(t)
    return result
def control(T,t,records):
    result=playback(T,t,3)
    assert result==[(r['src'],r['dst'],r['word'])for r in records+records[9:]*2]
    print(t,len(result),'contact selections from unlabeled comparisons under renumbering')
def launch_audit(T,records):
    # Work keys are independently protected. Test the five-write launch and
    # every shortest path from its forced first hit to this exact signed marker.
    for t in D:
        G,_=setup(t);G[6]=hot(G[7],G[6])
        goal=start(t)
        def paths(g,r,word,bad):
            if not r:
                if g==goal:yield word,bad
                return
            h=gram(g);key,P0=canonical(h)
            for i in range(6):
                if hit(h[i],6):
                    mismatch=(len({(p.index(i),p.index(6))for p in P0})>1)
                    if len(P0)==1:
                        p=P0[0];rule=T.get(keystr((key,())))
                        # Only use comparison with work below.
                        mismatch=mismatch or (key in workkeys and rule!=[p.index(i),p.index(6)])
                    u=g[:];u[6]=hot(g[i],g[6])
                    yield from paths(u,r-1,word+[i],bad or mismatch)
        workkeys={canonical(tuple(x['H']))[0]for x in records[t][9:]}
        a=list(paths(G,4,[],False))
        assert len(a)==3 and all(x for _,x in a)
        print(t,'three shortest signed launches all fail after releasing orientation at first hit')
if __name__=='__main__':
    T,records=generate()
    save('selector.json',json.dumps(T,sort_keys=True,separators=(',',':'))+'\n')
    save('relay.json',json.dumps(records,separators=(',',':'))+'\n')
    launch_audit(T,records)
    T=json.load(open('selector.json'))
    for t in D:control(T,t,records[t])
