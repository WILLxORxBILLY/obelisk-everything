# Agent-written, 2026-12-24. Checks for step 26 of DERIVATION.md. Own code, no libraries, about one second.
import itertools, random
random.seed(4); B=(0,1)
# a charge on n wires = (swap bits, mark bits) as integers; bit 0 is the side's own wire
par=lambda x:bin(x).count('1')&1
q=lambda c:par(c[0]&c[1])                       # change of a charge with itself
D=lambda c,d:par(c[0]&d[1])^par(c[1]&d[0])      # other
# 1. zero-sum sets of different non-zero swap patterns on k partner wires: sizes that occur
for k in (1,2,3,4):
    sizes=set()
    for r in range(2,8):
        for S in itertools.combinations(range(1,2**k),r):
            t=0
            for s in S:t^=s
            if t==0: sizes.add(r)
    print('partner wires',k,'zero-sum sizes',sorted(sizes),'odd change (size 1,2 mod 4):',sorted(x for x in sizes if x%4 in(1,2)))
# 2. can every swap pattern have an axis? solve the linear conditions over two values
def solvable(k):
    P=range(1,2**k); var={(d,i):n for n,(d,i) in enumerate(itertools.product(P,range(k)))}; N=len(var); rows=[]
    M=lambda d,e:sum(1<<var[d,i] for i in range(k) if e>>i&1)
    for d in P:
        rows.append(M(d,d)|1<<N)
        for e in P:
            if e>d: rows.append((M(d,e)^M(e,d))|1<<N)
    piv={}
    for r in rows:
        while r&((1<<N)-1):
            h=(r&((1<<N)-1)).bit_length()-1
            if h in piv: r^=piv[h]
            else: piv[h]=r;break
        else:
            if r: return False
    return True
print('an axis for every pattern:',{k+1:solvable(k) for k in range(0,8)},'(key = wires)')
# 3. most axes found, by many greedy runs (each run cannot be extended)
def greedy(n):
    s=[(1,0),(0,1)]; C=[(a,b) for a in range(2**n) for b in range(2**n) if (a,b)!=(0,0) and q((a,b))==0 and D((a,b),s[0]) and D((a,b),s[1])]
    while C:
        c=random.choice(C); s.append(c); C=[d for d in C if D(c,d)]
    return s
best={}
for n in range(1,9):
    best[n]=max((greedy(n) for _ in range(40 if n<7 else 6 if n<8 else 3)),key=len)
print('axes found',{n:len(s) for n,s in best.items()},'needed for the sphere',{n:2**(n-1)+1 for n in best})
# 4. five wires: a state whose gap those axes do not see
n=5; ax=best[5]; sw={c[0] for c in ax}
miss=[s for s in range(2**n) if s&1 and s not in sw]
def lean(c,f): return sum(v*f.get(k^c[0],0)*(-1)**par((k^c[0])&c[1]) for k,v in f.items())
f={0:1,miss[0]:1}
print('five wires: patterns with no axis',len(miss),'| state with t²',sum(v*v for v in f.values())**2,'sum of squares seen',sum(lean(c,f)**2 for c in ax))
