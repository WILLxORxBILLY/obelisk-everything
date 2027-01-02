# 1. does "does not come to rest" suffice for something new for ever?  2. does "nothing left out" need reading WHAT was made?
def deep(n):
    R={(1,'x'),(2,'y')}
    for _ in range(n): R=R|{(i[0]^j[0],(i,j)) for i in R for j in R if i[0]!=j[0]}
    return R
# 1. the same beat of three, but the OLDEST thing of each meaning is used
it=[(1,'x'),(2,'y')]; have=set(it); new=0
for n in range(300):
    p,q=((1,2),(2,3),(3,1))[n%3]; i=[a for a in it if a[0]==p][0]; j=[a for a in it if a[0]==q][0]; t=(p^q,(i,j))
    if t not in have: have.add(t); it.append(t); new+=1
print('beat of three with the oldest thing of each meaning: new things in 300 acts',new)
# 2. a bare counter: act number n names two PLACES in the list, by a fixed table; it never looks at what was made. A silent pair, or an empty place, is a wait.
def table(n):
    b=0
    while (b+1)**2<=n: b+=1
    k=n-b*b; return (k,b) if k<=b else (b,k-b-1)
it=[(1,'x'),(2,'y')]; twice=0; empty=0; have=set(it)
for n in range(400):
    a,b=table(n)
    if a>=len(it) or b>=len(it): empty+=1; continue
    i,j=it[a],it[b]
    if i[0]==j[0]: continue
    t=(i[0]^j[0],(i,j)); twice+=t in have; have.add(t); it.append(t)
print('counter and places only: turns',400,'| repeats',twice,'| turns at an empty place',empty,'| not made, two deep:',len(deep(2)-have),'of 10')
