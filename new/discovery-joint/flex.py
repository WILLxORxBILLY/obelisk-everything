from menu import *
from safe import options
def sparse(a,minima,mode):
    # Offer the extra actor only once, before any signed answer is present.
    menu=E+[a]
    @cache
    def free(s,h,f,t):
        if len(h)==16:return True
        for x in f:
            p=s&hits[x]
            if p and x not in h:
                return (not s^p or free(s^p,h,f,t)) and free(p,grow(h,x),f,t)
        return bool(t) and any(f!=reached(f,b) and free(s,h,reached(f,b),t-1) for b in menu)
    @cache
    def search(s,h,f,t,used,k):
        if len(h)==16:return None
        if not free(s,h,f,t):return False
        for x in options(s,h,f):
            p=s&hits[x]
            no=search(s^p,h,f,t,used,k+1) if s^p else None
            if no is False:continue
            yes=search(p,grow(h,x),f,t+int(h==empty and k<8),used,k)
            if yes is not False:return [x,no,yes]
        if t:
            for j,b in enumerate(menu):
                if b==a and (used or (mode==0 and (h!=empty or s.bit_count()>minima))):continue
                g=reached(f,b)
                if f==g:continue
                z=search(s,h,g,t-1,used or b==a,k)
                if z is not False:return [-1-j,z]
        return False
    tree=search(allS,empty,start,5,False,0)
    print(a,minima,mode,tree is not False,search.cache_info().currsize,flush=True)
    free.cache_clear();search.cache_clear()
    return tree
def main():
    plans={}
    for x,ws in json.load(open(D/'single.json')).items():
        a=int(x)
        b=min(blind(w[:w.index(a)]).bit_count() for w in ws)
        for mode in range(1):
            tree=sparse(a,b,mode)
            if tree is not False:
                plans[a]=tree;break
    save('flex.json',plans)
if __name__=='__main__':main()
