import numpy as np, itertools, time
src=open('/home/user/obelisk-everything/framework-20261223/checks/SixWaysScan.py',encoding='utf8').read()
exec(src[src.index('def waves'):src.index("print('  six ways and a nothing")])
six6=six[:6]      # x, z, y, -x, -z, -y ; kinds 0 (x), 1 (z), 2 (y)
def refl(w): # turn by kind w: swaps the other two kinds; x -> x + y = z by y, y -> y + x = z by x, x -> x - z = -y by z
    m={0:{2:1,1:2,5:4,4:5},1:{0:5,5:0,2:3,3:2},2:{0:1,1:0,3:4,4:3}}[w]; return m
vec=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
G=np.array([[2,-1],[-1,2]])
for w in range(3):
    for i in range(6):
        if i%3!=w: 
            v=vec[i]-(vec[i]@G@vec[w])*vec[w]; assert (vec[refl(w)[i]]==v).all(),(w,i)
print('the three turns are v - (v|w) w: checked')
def options(s):
    out=[]
    for w in range(3):
        if s[w] or s[w+3]:
            m=refl(w); t=list(s)
            for i in range(6):
                if i%3!=w: t[m[i]]=s[i]
            if sum((vec[i]@G@vec[w]) for i in range(6) if s[i] and i%3!=w)==0 and tuple(t)!=s: out.append((w,tuple(t)))
    return out
cnt={}
for s in itertools.product((0,1),repeat=6):
    o=options(s); k=tuple(s[i]+s[i+3] for i in range(3)); cnt.setdefault((tuple(sorted(k)),len(o)),0); cnt[(tuple(sorted(k)),len(o))]+=1
print('numbers of each kind (sorted), how many turners have balanced others and change something: states',cnt)
def act(s):
    o=options(s); return o[0][1] if len(o)==1 else s
assert all(act(act(s))==s for s in itertools.product((0,1),repeat=6)); print('its own way back: yes')
A=[]
for s in itertools.product((0,1),repeat=6):
    t=act(s)
    if t!=s: A.append([a-b for a,b in zip(t,s)])
print('kept amounts at a place:',6-np.linalg.matrix_rank(np.array(A)))
for d in (.5,.25): print('small waves, seats',d,'taken:',waves(six6,act,d))
