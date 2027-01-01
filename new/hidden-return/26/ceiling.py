"""Outward arithmetic and exact finite checks for Report 26. No floating point tests."""
import csv,json
from fractions import Fraction as Q
from itertools import product
from math import isqrt
from pathlib import Path
def floor(n):
    return (3*n-isqrt(5*n*n)-1)//2 if n else 0
def sub(s,n):
    for _ in range(n):s=''.join('AB' if c=='A' else 'A' for c in s)
    return s
def bounds(q,n=38):
    a=10**n
    return [str(Q((q*a).__floor__(),a)),str(Q((q*a).__ceil__(),a))]
def dump(path,rows):
    with open('data/'+path+'.csv','w') as g:
        o=csv.DictWriter(g,rows[0],lineterminator=chr(10));o.writeheader();o.writerows(rows)
def weight(n,k):return k*(k+1)*(2*k+1)//6-3*n*k*(k+1)//2+n*n*k
def depth(v):return next((i for i,(c,d) in enumerate(zip(v,L)) if c!=d),len(v))
def path(v):
    x,y=1,0
    for c in v:
        if c=='A':x+=y
        else:y+=x
    return x,y
def score(v):
    k=0;res=Q(0)
    for i,c in enumerate(v,1):
        k+=c=='B'
        res+=weight(i,k)*delta**i
    return res
def xform(x,t):return 'A'+sub(x[1:],t)
def phase(w):
    # Direct sum of a coherent two-level sector and a leaking flag.
    x,y,t=Q(1,2),Q(0),Q(1,2)
    a,b,c,d=Q(1),Q(0),Q(0),Q(1);g=1
    for ch in w:
        if ch=='A':
            x,y=(3*x-4*y)/5,(4*x+3*y)/5
            a,b,c,d=(3*a-4*c)/5,(3*b-4*d)/5,(4*a+3*c)/5,(4*b+3*d)/5
        else:
            y=-y;c,d=-c,-d;g=-g
        t/=2
    assert a*d-b*c==g and x==a/2 and y==c/2
    # On the traceless plane, Z, total mass, leakage the eigenvalues
    # are those of the 2x2 block and g,1,2^-n.
    e=[Q(1),a+d,Q(g)]
    for z in (g,1,t*2):e=[i+z*j for i,j in zip(e+[0],[0]+e)]
    def P(z):return e[4]*sum((-1)**(j-1)*e[4-j]*z**j for j in range(1,5))
    v,u=Q(1,2),Q(0);xx,yy=Q(0),Q(0)
    for j in range(1,5):
        v,u=a*v+b*u,c*v+d*u
        xx+=(-1)**(j-1)*e[4-j]*v*e[4]
        yy+=(-1)**(j-1)*e[4-j]*u*e[4]
    err=max(abs(xx-Q(1,2)),abs(yy),abs(P(2*t)),abs(P(1)-1),abs(P(g)-1))
    assert err<=80*t
    return dict(word=w,n=len(w),x=x,y=y,flag=t,poly_x=xx,poly_y=yy,poly_flag=P(2*t)/2,err=err)
J=json.load(open('../25/data/results.json'))['values']
(u,U),(b,B),(m,M),(c,C),(e,E)=[tuple(map(Q,J[k]))for k in ['u','b','mid','C','error']]
L=''.join('AB'[floor(n)-floor(n-1)]for n in range(1,8193))
H='B'+L[1:]
delta=Q(1,2**32)
assert sub('A',20).startswith(L[1:]) and len(sub('B',12))==233
assert xform(L,4).startswith(L)
binary=Q(int(L[:180].translate(str.maketrans('AB','01')),2),2**180)
ctrl=Q(1,2)+binary/8
assert ctrl+Q(1,2**183)<m
data=dict(values={i:J[i] for i in ['u','b','C','error','mid']},L=L[:512],control=[str(ctrl),str(ctrl+Q(1,2**183))])
out=[];best=Q(1)
for d in range(1,4097):
    p=(d*m+Q(1,2)).__floor__()
    assert p==(d*M+Q(1,2)).__floor__()
    a=Q(p,d);lo,hi=sorted([abs(a-m),abs(a-M)])
    assert a<m or a>M
    if hi<best:
        best=lo
        out.append(dict(D=d,p=p,q=d,gap_lo=lo,gap_hi=hi,worst=max(a-Q(1,2),Q(1,2)+C/8-a)))
    else: assert lo>best or a==Q(out[-1]['p'],out[-1]['q'])
dump('calibration',out);data['records']=out
rows=[];a,d=1,0
for n in range(1,161):
    if L[n-1]=='A':d+=a
    else:a+=d
    t=Q(d,a)
    # Independent enclosure of T from the inverted tail via the complementary word.
    j,k=path(''.join('AB'[s=='A'] for s in L[1:420][::-1]))
    j2,k2=path('B'+''.join('AB'[s=='A'] for s in L[1:420][::-1]))
    # The full infinity endpoint is computed using the second column.
    x,y=0,1
    for s in L[1:420][::-1]:
        if s=='B':x+=y
        else:y+=x
    T0,T1=Q(k,j),Q(y,x)
    assert T0<=Q(k2,j2)<=T1 and T1-T0<Q(1,10**125)
    assert (t-T1 if L[n]=='B' else T0-t)>=Q(1,50*4**n)
    p=floor(n);assert max(range(n+1),key=lambda i:weight(n,i))==p
    rows.append(dict(n=n,expected=L[n],B=p,W=weight(n,p),t=t,sep=min(abs(t-T0),abs(t-T1)),bound=Q(1,50*4**n)))
dump('slope',rows);data.update(T=[str(T0),str(T1)],slopes=rows[:48])
rows=[];signals=[];tests=0
for n in range(1,15):
    for v in product("AB",repeat=n):
        w=''.join(v);k=depth(w[::-1])
        x,y=path(w);z=w.count('B')
        upper=x*U**(n-z)*B**z
        assert c>upper
        if k<n:assert c-upper>=Q(1,65536*8**k)
        if n<=8:
            # Tail chosen to make a known mismatch. Error for either V tail
            # is <= 2(8 delta)^(h+1) at truncation h.
            r=w[::-1]+('B' if L[n]=='A' else 'A')+'AAAA'
            g=score(xform(r,4)[:len(r)])-score(r)
            eps=4*(8*delta)**(len(r)+1)
            assert g-eps>=delta**(k+1)/2 and g+eps<=2*(8*delta)**(k+1)
            tests+=1
        if n<=6 or w in (L[:n][::-1],H[:n]):
            signals.append(dict(w=w,k=k,gain=x,upper=upper,gap=c-upper))
dump('words',signals)
rows=[]
for n in range(1,49):
    for w in dict.fromkeys(['A'*n,H[:n],'B'*n]):
        rows.append(phase(w))
dump('phase',rows);data['phase']=[r for r in rows if r['word']=='A'*r['n']]
rows=[]
for n in range(1,21):
    p=Q(1,2**n)
    for s in [1,-1]:
        r=s+p*(1+s)
        rows.append(dict(n=n,s=s,t=p,raw=s,e2=r,poly1=r*(s+p),poly2=r*s*(1+p),poly3=r*p*(1+s)))
dump('sign',rows)
Path('data/results.json').write_text(json.dumps(data,default=str,indent=1)+'\n')
print('32766 all-word margin checks,',tests,'interval penalties, 160 separating slopes')
print(len(data['records']),'strict denominator records through 4096. Last',out[-1]['p'],out[-1]['q'])
print('Flag leakage and signed determinant controls checked.')
