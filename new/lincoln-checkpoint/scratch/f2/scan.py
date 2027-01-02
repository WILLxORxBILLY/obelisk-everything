# F2 taken apart. Two answers 0, 1. D(a,b) and D(b,a) are two separate facts here. s: the answer a thing gives to itself, the same for every thing that is there (no names). Not asked: that it is "silent", nor that D is the same both ways.
# t: what [u,v] is to w, from what u and v are to w. r: what w is to [u,v], from what w is to u and to v. 16 tables each.
# [u,v] is made when u and v are other: when D(u,v) is not the answer a thing gives to itself.
import itertools
def T(k): return lambda a,b: k>>(2*a+b)&1
NAMES={6:'exactly one',14:'one or both',8:'both',0:'never',15:'always',12:'as the first',10:'as the second',3:'not the first',5:'not the second',9:'the same',1:'neither',7:'not both',2:'only the second',4:'only the first',11:'not first-only',13:'not second-only'}
def run(items,depth,new,symdemand=False,verbose=False):
    surv={}
    prs=[(i,j) for i in range(items) for j in range(items) if i!=j]
    for s in (0,1):
        for kt in range(16):
            for kr in range(16):
                t,r=T(kt),T(kr); good=[]
                for vals in itertools.product((0,1),repeat=len(prs)):
                    D0=dict(zip(prs,vals)); 
                    for i in range(items): D0[i,i]=s
                    if all(D0[p]==s for p in prs): continue      # no two others
                    memo={}
                    def d(a,b):
                        if isinstance(a,int) and isinstance(b,int): return D0[a,b]
                        q=memo.get((a,b))
                        if q is None:
                            q=t(d(a[0],b),d(a[1],b)) if not isinstance(a,int) else r(d(a,b[0]),d(a,b[1]))
                            memo[a,b]=q
                        return q
                    def d2(a,b):   # the other way to work it out
                        if isinstance(a,int) and isinstance(b,int): return D0[a,b]
                        return r(d2(a,b[0]),d2(a,b[1])) if not isinstance(b,int) else t(d2(a[0],b),d2(a[1],b))
                    things=list(range(items)); ok=True
                    for _ in range(depth):
                        add=[(u,v) for u in things for v in things if d(u,v)!=s and (u,v) not in things]
                        for (u,v) in add:
                            z=(u,v); 
                            if d(z,z)!=s or d2(z,z)!=s: ok=False; break
                            if new:
                                me=(d(z,u),d(z,v)); no=(s,s) if False else None
                                if me==(d(u,u),d(u,v)) or me==(d(v,u),d(v,v)): ok=False; break     # told from each of its makers, by the two
                        if not ok: break
                        things+=add
                        if len(things)>40: things=things[:40]
                        for a in things:
                            for b in things:
                                if d(a,b)!=d2(a,b): ok=False; break
                            if not ok: break
                        if not ok: break
                    if ok: good.append(tuple(vals))
                if good: surv[s,kt,kr]=good
    return surv
for items in (2,3):
    sv=run(items,2,True)
    print(items,'items:',len(sv),'rules leave some start with two others')
    for (s,kt,kr),g in sorted(sv.items()):
        prs=[(i,j) for i in range(items) for j in range(items) if i!=j]
        sym=all(all(dict(zip(prs,v))[i,j]==dict(zip(prs,v))[j,i] for i,j in prs) for v in g)
        print('  to itself',s,'| [u,v] to w:',NAMES[kt],'| w to [u,v]:',NAMES[kr],'| starts',len(g),'| all the same both ways:',sym, g if items==2 else '')
