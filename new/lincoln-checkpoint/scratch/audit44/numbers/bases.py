# Kinds x, y, both: counts by level (start, plus twice a product). Which bases settle?
def run(p,s=(1,1,0),T=4000):
    n=tuple(v%p for v in s); seen={}; t=0; h=[]
    while n not in seen and t<T:
        seen[n]=t; h.append(n); a,b,c=n; n=((s[0]+2*b*c)%p,(s[1]+2*a*c)%p,(s[2]+2*a*b)%p); t+=1
    return t-seen[n] if n in seen else None, h[seen[n]:] if n in seen else None
print('start x, y. base: length of the cycle of the last digits (1 = settles)')
print({b:run(b)[0] for b in range(2,37)})
primes=[p for p in range(3,400) if all(p%q for q in range(2,p))]
one=[p for p in primes if run(p)[0]==1]
print('odd primes below 400 where the last digit (of every kind) does settle:',one)
for p in one[:6]: print(' ',p,'last two digits: cycle',run(p*p,T=200000)[0],'at',run(p)[1])
print('base 3, kind x:',[h[0] for h in run(3)[1]])
print('start of three x and three y, base 3, last 1..5 digits: cycle',[run(3**k,(3,3,0))[0] for k in range(1,6)])
print('start of five x, five y, base 5:',[run(5**k,(5,5,0))[0] for k in range(1,5)],' ten and ten, base 10:',[run(10**k,(10,10,0))[0] for k in range(1,5)])
# every start up to 6 of each: which small bases settle for all?
import itertools
allok={b:all(run(b,s)[0]==1 for s in itertools.product(range(7),repeat=3)) for b in range(2,17)}
print('bases up to 16 whose last digit settles for every start (0 to 6 of each kind):',[b for b in allok if allok[b]])
