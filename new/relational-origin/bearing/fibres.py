"""Separate role recovery from recovering the next action. No retained numbering."""
from untyped import *
def compute():
    sets={}
    for t,d in json.load(open('untyped.json')).items():
        for i,u in enumerate(d['work']):
            # A provisional sign on each symbol is sufficient for finding
            # the smallest unsigned key. Enumerate ALL unsigned ties independently.
            key,R,_=canon([(abs(j),0)for j in u['actors']+[u['x'],u['y']]])
            for p in bare(u['gram'],key[0]):
                roles=tuple(p.index(j) for j in (7,8,3,6))
                act=p.index(u['src']),p.index(u['dst'])
                sets.setdefault(key[0],[]).append((roles,act,u['scalar'],u['code'],t,i))
    out={t:{}for t in D};hist=Counter()
    for k,V0 in sets.items():
        roles,act,scalar,codes,ts,ii=map(set,zip(*V0))
        assert len(roles)==1 and len(scalar)==len(act)==len(codes) and ts==set(D)
        hist[len(scalar)]+=1
        for _,a,b,c,t,i in V0:
            assert all((x==a)==(y==b)for _,x,y,*z in V0)
            if len(scalar)>1:out[t][i]=next(j for *_,z,q,j in V0 if z!=c and q==t)
    print('Unordered unsigned work classes',len(sets),'role or marker conflicts 0, action counts',sorted(hist.items()))
    assert hist=={1:68,2:10}
    return out
if __name__=='__main__':
    save('twins.json',json.dumps(compute(),separators=(',',':'))+'\n')
