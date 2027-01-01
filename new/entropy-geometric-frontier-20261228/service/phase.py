"""Actual four taps and alternative route control at the same signs."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from pathlib import Path
import csv,json
assert __debug__
C=json.load(open('../gate/centre.json'));R=json.load(open('../gate/routes.json'))
data=list(csv.DictReader(open('../marked/packet.csv')))
assert len(data)==4382
t=C['phases'];w=C['words']
assert len(t)==512 and len(w)==16
word={x['w']:x for x in R['words']}
p=[x[2] for x in t]
s=lambda a:(-1)**a.bit_count()
k=lambda a:s(a%4)
v=lambda a:1-2*((a>>1)&1)
F0=[n for n in data if n['phase']=='']
assert len(F0)==286 and Counter((n['weight'],n['four_slide'])for n in F0)=={('512','1'):269,('512','-1'):17}
for i in range(286,294):
    E=[r for r in data if int(r['name'])==i]
    assert len(E)==512 and sorted(int(r['raw_rank']) for r in E)==list(range(512))
    for j,r in enumerate(E):
        h=sum((int(E[(j+l)%512]['raw_rank'])%2)<<b for b,l in enumerate((0,4,6,10)))
        assert [int(r['raw_rank']),int(r['X6']),h,int(r['original'])]==t[j] and int(r['phase'])==j
        assert int(r['four_slide'])==s(h)==(-1)**word[w[h]]['z'] and int(r['weight'])==1
assert all(a==128 for a in Counter((k(x),s(x))for x in p).values())
assert all(a==68 if u==1 else a==60 for (y,z,u),a in Counter((k(x),s(x),s(x)*v(x))for x in p).items())
def score(a,key):
    d=defaultdict(Counter)
    for i,(x,y) in enumerate(zip(p,a)):d[key(x,y,i)][s(y)]+=1
    return dict(cells=[[str(j),n[1],n[-1]] for j,n in sorted(d.items())],U=str(sum(F(q[1]*q[-1],128*sum(q.values()))for q in d.values())))
def check(a):
    assert len(a)==512 and all((x^y)in (0,3) and s(x)==s(y) for x,y in zip(p,a))
    assert Counter(y%4 for y in a)=={i:128 for i in range(4)}
    assert all((word[w[x]]['v'][4:]==word[w[y]]['v'][4:])for x,y in zip(p,a))
    r=score(a,lambda x,y,j:y%4);e=score(a,lambda x,y,j:(y%4,int(x!=y)))
    U=F(r['U'])*4/147;rho=U+F(36,49)
    return dict(routes=a,edits=sum(x!=y for x,y in zip(p,a)),row=r,receipt=e,
      old=score(a,lambda x,y,j:x%4),flag=score(a,lambda x,y,j:int(x!=y)),
      mask=score(a,lambda x,y,j:k(y)),sign=score(a,lambda x,y,j:s(y)),shell=str(3*rho**2-64*U))
def write(q,b,other=None):
    spent=Counter();a=[]
    for x in p:
        n,t=(q,b) if k(x)==1 or other is None else other
        cap=n+s(x)*v(x)*t;assert cap%2==0
        key=x%4,s(x)
        a.append(x^3 if spent[key]<cap//2 else x)
        spent[key]+=1
    return check(a)
out={'raw':check(p),'fair':write(4,4),'radius':write(60,-60,(4,4)),'few':write(41,-41),'best':write(59,-41)}
assert [out[a]['edits']for a in out]==[0,16,128,164,236]
assert out['best']['receipt']['U']==json.load(open('bounds.json'))['best']['U']
def control(laps):
    d=defaultdict(lambda:[0,0]);A=[];events=[]
    for i in range(laps*512):
        x=p[i%512];key=(k(x),s(x));n,b=d[key]
        b0=b;choice=1 if 2*b*b<(n+1)**2 else -1
        n+=1;b+=choice
        assert 2*(b+1)**2>n*n and (b<=1 or 2*(b-1)**2<n*n)
        d[key]=[n,b]
        y=x if s(x)*v(x)==choice else x^3
        if i<512:A.append(y);events.append([n,b0,choice,b])
        if (i+1)%512==0:
            assert len(set(tuple(v)for v in d.values()))==1
    return check(A),events
out['local'],events=control(90)
assert out['local']['row']==out['few']['row']==out['best']['row']
assert out['radius']['row']['U']=='1/2'
for name,a in out.items():
    print(name,a['edits'],a['row']['U'],a['receipt']['U'],a['flag']['U'],a['shell'])
    assert a['mask']['U']=='1' and a['sign']['U']=='0'
    assert (a['shell']=='0')==(name=='fair')
def larger(a,b): # a+b sqrt(2)>0
    if a>=0:return (a+b>0 if b>=0 else a*a>2*b*b)
    return b>0 and 2*b*b>a*a
def quota(z,n):
    u,v=(17,-9) if z==1 else (15,7)
    low,high=0,n+1
    while low+1<high:
        m=(low+high)//2
        if larger(u*(n-2*m+1),v*n):low=m
        else:high=m
    return low
assert (quota(1,68),quota(-1,60))==(9,50)
N=Counter();A=[]
for x in p:
    z=s(x)*v(x);k0=(x%4,z);N[k0]+=1;n=N[k0]
    A.append(x^3 if quota(z,n)>quota(z,n-1) else x)
out['feedback']=check(A)
assert out['feedback']['receipt']==out['best']['receipt']
runs=[]
for i in range(1,513):
    a,b=quota(1,68*i),quota(-1,60*i)
    q=a+b
    def t(m,z):return F(z*z,m*128*i) if m else 0
    V=t(q,a-b)+t(128*i-q,8*i+b-a)
    U=1-V;H=1-F(4*i+b-a,64*i)**2
    assert U<=H
    runs.append([i,a,b,str(U),str(H)])
print('paired controller',out['feedback']['edits'],'first receipt',out['feedback']['receipt']['U'],'last U',runs[-1][-2:])
Path('phase.json').write_text(json.dumps(dict(laws=out,events=events,runs=runs),separators=(',',':'))+'\n')
