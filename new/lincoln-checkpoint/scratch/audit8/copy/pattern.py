# "all of a1..an" as one record: ruler word r_k = r_(k-1) a_k r_(k-1); g = r_(n-1) a_n; record = g g
import itertools
def one(r,s): a,b=s; b2=b^(a&r); return (a^b2,b2)
def ask(h,rd):
    s=(1,0)
    for c in h: s=one(rd[c],s)
    return s[1]
def ruler(n): return [] if n==0 else ruler(n-1)+[n-1]+ruler(n-1)
for n in range(1,11):
    g=ruler(n-1)+[n-1]; h=g+g
    allok=all(ask(h,rd)==int(all(rd)) for rd in itertools.product((0,1),repeat=n))
    print(n,'all of them: record length',len(h),allok, ''.join(map(str,h)) if n<5 else '')
# shortest records, complete search in layers; stops at 400,000 states
def shortest(n,f):
    rds=list(itertools.product((0,1),repeat=n)); s=tuple((1,0) for _ in rds); goal=tuple(int(f(r)) for r in rds); seen={s}; fr=[(s,'')]
    while fr:
        for u,h in fr:
            if tuple(b for _,b in u)==goal: return h
        nx=[]
        for u,h in fr:
            for c in range(n):
                v=tuple(one(r[c],x) for r,x in zip(rds,u))
                if v not in seen: seen.add(v); nx.append((v,h+'abcd'[c]))
        if len(seen)>400000: return f'none with {len(h)} entries or fewer'
        fr=nx
for n in (1,2,3,4): print(n,'shortest: all',shortest(n,all),'| any',shortest(n,any))
