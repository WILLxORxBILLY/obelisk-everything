"""Bellman decision with free reads. Read all useful grades before moving."""
from world import *
@cache
def decide(s,h,f,t):
    if len(h)==16:return True
    # Full chart readings partition the remaining possibilities.
    for x in f:
        p=s&hits[x]
        if p and x not in h:
            return (not s^p or decide(s^p,h,f,t)) and decide(p,grow(h,x),f,t)
    if not t:return False
    return any(g!=f and decide(s,h,g,t-1) for g in moves(f))
if __name__=='__main__':
    for t in range(11):
        r=decide(allS,empty,start,t)
        print(t,r,decide.cache_info(),moves.cache_info(),flush=True)
        if r:break
