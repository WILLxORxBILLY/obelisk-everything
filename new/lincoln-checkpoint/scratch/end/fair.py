# does the beat of three ever do everything one deep, or two deep? and does "the oldest pair not made yet"?
def deep(n):
    R={(1,'x'),(2,'y')}
    for _ in range(n): R=R|{(i[0]^j[0],(i,j)) for i in R for j in R if i[0]!=j[0]}
    return R
def go(pick,steps):
    it=[(1,'x'),(2,'y')]; have=set(it)
    for n in range(steps):
        i,j=pick(it,have,n); t=(i[0]^j[0],(i,j))
        if t not in have: have.add(t); it.append(t)
    return have
newest=lambda it,m:[i for i in it if i[0]==m][-1]
beat=lambda it,have,n:(lambda p:(newest(it,p[0]),newest(it,p[1])))(((1,2),(2,3),(3,1))[n%3])
def oldest(it,have,n):
    for b in range(len(it)):
        for i,j in [(it[k],it[b]) for k in range(b)]+[(it[b],it[k]) for k in range(b)]:
            if i[0]!=j[0] and (i[0]^j[0],(i,j)) not in have: return i,j
for name,p,N in (('beat of three, newest',beat,16),('oldest pair not made yet',oldest,120)):
    h=go(p,N); print(name,'| acts',N,'| new things',len(h)-2,'| not made, one deep:',len(deep(1)-h),'of 2, two deep:',len(deep(2)-h),'of 10')
