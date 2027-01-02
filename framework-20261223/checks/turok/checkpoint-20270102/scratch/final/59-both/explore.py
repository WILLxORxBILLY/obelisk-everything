import itertools
B=lambda x,y:(x[0]*y[1]+x[1]*y[0]+x[2]*y[3]+x[3]*y[2])%2
add=lambda x,y:tuple((u+v)%2 for u,v in zip(x,y))
e=[tuple(int(i==j) for j in range(4)) for i in range(4)]
a1,b1,a2,b2=e; c1=add(a1,b1); x0=(0,1,0,1)
rows=[]
for p1,p2,q1,q2,r in itertools.product((0,1),repeat=5):
    x=x0;mv=[]
    for ch,q in ((p1,a1),(p2,a2),(q1,b1),(q2,b2),(r,c1)):
        m=ch*B(x,q)
        if m:x=add(x,q)
        mv.append(m)
        if len(mv)==2: xa=x
    rows.append((p1,p2,q1,q2,r,xa,x,sum(mv),mv,B(xa,x),B(x0,x)))
ends={}
for t in rows: ends.setdefault(t[6],set()).add(t[7])
print('ends with more than one bill:',{k:v for k,v in ends.items() if len(v)>1})
# does cmp = p1q1+p2q2 still, or what?
import itertools as it
bad=[t for t in rows if t[9]!=(t[0]*t[2]+t[1]*t[3])%2]; print('cmp != p1q1+p2q2 in',len(bad),'cases', [t[:5] for t in bad][:6])
print('c1 moves in', sum(t[8][4] for t in rows), 'cases; c1 moved iff:', sorted({t[:5] for t in rows if t[8][4]})[:10])
print('---')
f=lambda t:dict(p1=t[0],p2=t[1],q1=t[2],q2=t[3],r=t[4],bp=t[7]%2,cmp=t[9],cmp0=t[10],mc=t[8][4])
D=[f(t) for t in rows]
print('cmp0 == p1^p2 always:',all(d['cmp0']==d['p1']^d['p2'] for d in D))
print('bill_par == cmp0^cmp always:',all(d['bp']==d['cmp0']^d['cmp'] for d in D))
gap=[d['bp']^d['cmp0']^d['cmp'] for d in D]
for name,fn in [('mc',lambda d:d['mc']),('r(1+p1)',lambda d:d['r']*(1-d['p1'])),('r',lambda d:d['r']),('r*p1*q1',lambda d:d['r']*d['p1']*d['q1'])]:
    print(name, all(g==fn(d) for g,d in zip(gap,D)))
print('cmp0 - (p1^p2) equals mc:',all((d['cmp0']^d['p1']^d['p2'])==d['mc'] for d in D))
print('cmp - (p1q1^p2q2) equals r(1+p1):',all((d['cmp']^(d['p1']&d['q1'])^(d['p2']&d['q2']))==d['r']*(1-d['p1']) for d in D))
