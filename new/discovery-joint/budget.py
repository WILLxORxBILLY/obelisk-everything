"""Spend combined budget, keeping the added actor on the all-miss prefix only."""
from menu import *
from safe import options
from turn import decide
def limited(a,b,cap):
    menu=E+[a]
    @cache
    def search(s,h,f,t,used,u):
        if len(h)==16:return None
        if u<0:return False
        if h==empty and t>3:return False
        if (used or h!=empty) and not decide(s,h,f,min(u,cap-t)):return False
        for x in options(s,h,f):
            p=s&hits[x]
            no=search(s^p,h,f,t,used,u-1) if s^p else None
            if no is False:continue
            yes=search(p,grow(h,x),f,t,used,u)
            if yes is not False:return [x,no,yes]
        if t<cap and u:
            for j,v in enumerate(menu):
                if v==a and (used or h!=empty or s.bit_count()>b):continue
                g=reached(f,v)
                if f==g:continue
                z=search(s,h,g,t+1,used or v==a,u-1)
                if z is not False:return [-1-j,z]
        return False
    tree=search(allS,empty,start,0,False,24-4)
    print(a,b,cap,tree is not False,search.cache_info().currsize,flush=True)
    search.cache_clear()
    return tree
if __name__=='__main__':
    sparse=json.load(open(D/'sparse.json'))
    plans={}
    for x,ws in json.load(open(D/'single.json')).items():
        a=int(x)
        b=min(blind(w[:w.index(a)]).bit_count() for w in ws)
        if x in json.load(open(D/'flex.json')):plans[a]=sparse[x]
        else:
            for c in range(6,9):
                z=limited(a,b,c)
                if z is not False:
                    plans[a]=z;break
    save('limited.json',plans)
