"""Regenerate policies using only the bank, actor menu and the proved lower bound."""
from menu import *
from safe import options
def construct(menu,d):
    decisions={}
    @cache
    def free(s,h,f,t):
        if len(h)==16:return True
        for x in f:
            p=s&hits[x]
            if p and x not in h:
                return (not s^p or free(s^p,h,f,t)) and free(p,grow(h,x),f,t)
        return bool(t) and any(f!=reached(f,a) and free(s,h,reached(f,a),t-1) for a in menu)
    @cache
    def search(s,h,f,t):
        if len(h)==16:return True
        if not free(s,h,f,t):return False
        for x in options(s,h,f):
            p=s&hits[x]
            if (s==p or search(s^p,h,f,t)) and search(p,grow(h,x),f,t):
                decisions[s,h,f,t]=x
                return True
        if t:
            for j,a in enumerate(menu):
                if f!=reached(f,a) and search(s,h,reached(f,a),t-1):
                    decisions[s,h,f,t]=-1-j
                    return True
        return False
    def make(s,h,f,t):
        if len(h)==16:return None
        a=decisions[s,h,f,t]
        if a<0:return [a,make(s,h,reached(f,menu[-a-1]),t-1)]
        p=s&hits[a]
        return [a,make(s^p,h,f,t) if s^p else None,make(p,grow(h,a),f,t)]
    t=d+2
    root=(allS,empty,start,t)
    ok=search(*root)
    print(menu[-1],d,t,ok,free.cache_info().currsize,search.cache_info().currsize,flush=True)
    tree=make(*root) if ok else None
    free.cache_clear();search.cache_clear()
    return tree
if __name__=='__main__':
    plans={}
    for a in [0,*map(int,json.load(open(D/'single.json')))]:
        menu=E+([a] if a else [])
        d=len(inspect(menu))
        tree=construct(menu,d)
        if tree:plans[a]=tree
    save('plans.json',plans)
