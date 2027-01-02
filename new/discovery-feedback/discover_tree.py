"""Generate the first joint witness without using an earlier panel, policy or motion."""
from safe import *
def tree(s,h,f,t,policy):
    if len(h)==16:
        assert not s&(s-1)
        return None
    a=policy[s,h,f,t]
    if a<0:
        return [a,tree(s,h,moves(f)[-a-1],t-1,policy)]
    p=s&hits[a]
    return [a,tree(s^p,h,f,t,policy) if s^p else None,tree(p,grow(h,a),f,t,policy)]
if __name__=='__main__':
    t=0
    while not decide(allS,empty,start,t):t+=1
    print('turn bound',t,decide.cache_info())
    assert solve(allS,empty,start,t)
    print('safe tree',solve.cache_info(),decide.cache_info())
    save('first.json',tree(allS,empty,start,t,choices))
