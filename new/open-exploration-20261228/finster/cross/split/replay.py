"""Independent reconstruction by exact collocation on every accepted rectangle."""
from flint import fmpq as Q, fmpq_mat
from functools import cache
from math import comb
import csv
if not __debug__:
    raise SystemExit('enable assertions')

A,B,C,E,K,J=Q(1993,50000),Q(33,5000),Q(33,100),Q(909,50000),Q(3,160),Q(419,50000)
a,b,c=Q(39,200),Q(1,100),Q(9,50)
p,l=Q(4991,25000),Q(843,1000)
F=Q(9401,10000)
pen=E+4*a*a+10*b*b/B+20*c*c
top=(K-J*2/3)*2/3
assert top>0 and K>J*4/3 and (K-J*5/9)*5/9>Q(18,2300)
for d in [Q(0),top]:
    assert p-l*d>0 and (p-l*d)**2<=A-C*d
assert 8*a*(p-l*top)+b*166-pen>F
assert 4*E*(Q(2,75)-2*B/3-K/90)>A*A
assert Q(9,100)+B+Q(9,100)+A/8<Q(192,1000)
assert F-Q(192,2000000)>Q(47,50)

def scalar(tag,case,u,v):
    if tag in ['free','edge','three']:
        L=K-J*u*2/3
        d=L*u*2/3
        if tag=='free':
            y=4*L*(1-v)+9*v/100
            al=Q(43,100)-B-2*y
            x=(y+L*L/al)/2
        elif tag=='edge':
            y=(3+v)*L
            x=y-2*L
        else:
            y=3*L*(1+99*v)/100
            x=L=y/3
        e=x*(y-x)+L**2
        h2=y*y-e
        h3=y**3-2*y*e+x*L*L
        price=Q(43,200)*(y*y-2*e)-Q(9,200)*y*y
        gap=price+E*d*d-y*d*(A-C*d)-B*h2-h3
        return 4*al*gap if tag=='free' else gap
    if tag=='norm':
        s=Q(339,100)*(1-u)+13*u
        loss=F+pen-8*a*(p-l*Q(9,100)/(s*s))-b*(16+s*s)
        H=(3*s*s+8)-(s-2/s)*((s*s-2*s-2)/(2*s))**2
        return (2*c*H*Q(3,10)/s-loss)*s**4
    R=1+5*u
    sh=9*v
    W=(R+1+sh)*10*u
    eig=(R+1+sh,R+1-sh,-10*u)
    M=sum(x*x for x in eig)
    if case=='lowU':return Q(9,5)-W
    if case=='highT':return M-150
    H=(64+12*M+2*sum(x**3 for x in eig))/6
    price=(F+pen-8*a*p-b*(16+M))*W**2+8*a*l*(K*W-J)
    return 4*c*c*H**2*(K*W-J)*W**2-price**2

@cache
def matrix(n):
    t=[Q(i,max(n,1)) for i in range(n+1)]
    return t,fmpq_mat([[comb(n,i)*x**i*(1-x)**(n-i) for i in range(n+1)] for x in t]).inv()

deg={'pair':(12,8),'lowU':(2,1),'highT':(2,2),'norm':(6,0),
     'three':(5,3),'free':(6,4),'edge':(5,3)}
def partition(paths):
    if '' in paths:
        assert len(paths)==1
        return
    assert paths
    for side in 'LR':
        partition([x[1:] for x in paths if x[0]==side])
def grid(path,n):
    left=Q(0)
    width=Q(1)
    for sign in path:
        assert sign in 'LR'
        width/=2
        if sign=='R':left+=width
    points,M=matrix(n)
    return [left+width*x for x in points],M

rows=list(csv.DictReader(open('cells.csv')))
assert {r['polynomial'] for r in rows}==set(deg)-{'lowU','highT'}
for tag in ['three','edge','free','norm','pair']:
    group=[r for r in rows if r['polynomial']==tag]
    partition([r['path'] for r in group])
    total=0
    for row in group:
        path,case=row['path'],row['reason']
        assert case=='proof' or tag=='pair' and case in ('lowU','highT')
        m,n=deg[tag if case=='proof' else case]
        x,M=grid(path[::2],m)
        y,N=grid(path[1::2],n)
        G=fmpq_mat([[scalar(tag,case,u,v) for v in y] for u in x])
        values=M*G*N.transpose()
        lo=min(values.entries())
        assert lo==Q(row['lower']) and lo>0,(tag,path,lo)
        total+=len(values.entries())
    print(tag,len(group),'rectangles',total,'exact controls')
print('PASS',len(rows),'leaves')
