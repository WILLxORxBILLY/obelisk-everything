import sys,itertools; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426'); sys.dont_write_bytecode=True
import AskingSides as S
T=lambda E,n:[[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
def setup(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n)
    for x in range(1,1<<n): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    made={1<<i for i in range(n)}; new=set(made); om=lambda a,b: bin(im[a]&b).count('1')&1
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    return n,im,made,om
# 1. a row of links, meanings only as far as comparing tells: is there an asking then?
for n in range(3,11):
    n,im,made,om=setup(T([(i,i+1) for i in range(n-1)],n)); ims={im[x]:x for x in made}; M=sorted(made); ex=None; rad=sum(im[x]==0 for x in range(1,1<<n))
    for h,q,r in itertools.permutations(M,3):
        if h<r and not(om(h,q)or om(h,r)or om(q,r)) and im[h^q^r] in ims and im[h^q^r] not in(im[h],im[q],im[r]):
            p=[p for p in M if om(p,q) and not om(p,h) and not om(p,r)]
            if p: ex=(h,p[0],q,r,ims[im[h^q^r]]); break
    print('row of',n,': silent to all',rad,'; asking as far as comparing tells:',ex,flush=True)
# 2. with H held, and only MADE things that are silent to all of H acting (done twice): is every x outside the sums of H turned over by one of them, or by something held?
def span(l):
    s={0}
    for x in l: s|={a^x for a in s}
    return s
def test(adj):
    n,im,made,om=setup(adj); M=sorted(made); bad=tot=0; ex=None; seen=set()
    def go(H,c):
        nonlocal bad,tot,ex
        s=frozenset(span(H))
        if s in seen: return
        seen.add(s); act=[y for y in M if all(not om(y,h) for h in H)]
        for x in range(1,1<<n):
            if x in s: continue
            tot+=1
            if not any(om(y,x) for y in act): bad+=1; ex=ex or (H,x)
        for i,y in enumerate(c): go(H+[y],[z for z in c[i+1:] if not om(z,y)])
    go([],M); return tot,bad,ex,sum(im[x]==0 for x in range(1,1<<n))
for nm,a in (('E6',T([(0,1),(1,2),(2,3),(3,4),(2,5)],6)),('row of 4',T([(0,1),(1,2),(2,3)],4)),('row of 6',T([(i,i+1) for i in range(5)],6))): print(nm,'(cases, not turned by single made acts, first, silent to all)',test(a))
t=b=f=0
for n in range(2,6):
    for a in S.linked(n):
        r=test(a)
        if r[3]==0: t+=r[0]; b+=r[1]; f+=1
print('linked starts of 2 to 5 with nothing silent to all:',f,'cases',t,'not turned by single made acts',b)
