from collections import defaultdict
class P(dict):
    def __add__(s,o): o=c(o); r=defaultdict(int,s); [r.__setitem__(k,r[k]+v) for k,v in o.items()]; return P({k:v for k,v in r.items() if v})
    __radd__=__add__
    def __neg__(s): return P({k:-v for k,v in s.items()})
    def __sub__(s,o): return s+(-c(o))
    def __mul__(s,o):
        o=c(o); r=defaultdict(int)
        for (i,j),v in s.items():
            for (k,l),w in o.items(): r[(i+k,j+l)]+=v*w
        return P({k:v for k,v in r.items() if v})
    __rmul__=__mul__
    def __pow__(s,n):
        r=c(1)
        for _ in range(n): r=r*s
        return r
    def m2(s): return P({k:1 for k,v in s.items() if v%2})
def c(x): return x if isinstance(x,P) else P({(0,0):x} if x else {})
a,b=P({(1,0):1}),P({(0,1):1})
r1=(a+a*b,b+a*b,c(0)); q1=(a**2+a**2*b,b**2+a*b**2,c(0)); r2=(a**2*b+b,a*b**2+a,a+b); q2=(a**2*(a**2*b+b)+(a+b)*(a**2+1),a**2*b**3+a**2*b,a+b)
# Q = [(1+ab)(1+ab+ab(a+b)) + (a+b)^3] / (1+b) by twos, dividing by 1+b in b
N=((1+a*b)*(1+a*b+a*b*(a+b))+(a+b)**3).m2(); Q=c(0); R=N
while R:
    k=max(R,key=lambda t:(t[1],t[0]))
    if k[1]==0: break
    t=P({(k[0],k[1]-1):1}); Q=(Q+t).m2(); R=(R+t*(1+b)).m2()
print('rest',dict(R))
c1=Q*b+a*(1+a*b)*(1+b**2); c2=Q; c3=b*(1+a)
K=[]
for i,g in enumerate((a*(a**4+b**4),c(0),c(0))):
    d=g-(c1*r1[i]+c2*q1[i]+c3*r2[i]+c3*q2[i]); assert all(v%2==0 for v in d.values()),(i,dict(d)); K.append(P({k:v//2 for k,v in d.items()}))
def f(p):
    if not p: return '0'
    return ' + '.join('(%d) * a ^ %d * b ^ %d'%(v,i,j) for (i,j),v in sorted(p.items()))
T=open('template.lean').read()
for n,p in (('C1',c1),('C2',c2),('C3',c3),('KX',K[0]),('KY',K[1]),('KD',K[2])): T=T.replace(n,f(p))
open('OneFrame.lean','w').write(T); print('written')
