"""Certify a common nonzero error floor for every real local sharp cut."""
from bridge import write
from transport import F,cap,json
import three
from math import comb
terms={}
for row in json.load(open('data/thin.json')):
    if row["k"]==8:continue
    m=three.width=row['k']
    t=json.load(open('certificates/slice-%d.json'%m))
    c=sum(F(w)*three.cut(2*m,8,name,v) for w,(name,v) in zip(row['weights'],t))
    terms[m]=1/(3*sum(map(abs,c))*16)
tails={d['q']:F(d['values'][0]) for d in json.load(open('data/transport.json'))}
def test(m,s):
    # s <= 16 is allocation to first role, m/16 its weight.
    f=F(m,16);g=1-f
    l=cap(s,16)
    if m>=8:return f*tails[16],"half"
    if s>=15:return g*tails[17],"other"
    # s<=14. Error a,b conditional, total e=f a+g b
    # t<=k a and each slot pays at most t again in tensor volume.
    k=next(j for j in range(1,17) if cap(s,j)<=l)
    p=max(F(0),1-F(s*l,16*m))*f
    n=max(F(0),1-F((32-s)*l,16*(16-m)))*g
    if p or n:return (p+n)*f/(f+k),"volume"
    assert s==2*m and m in terms and l==8 and k<=16
    return f*terms[m]*F(16,1+k),"thin"
def floor(x):
    i=0
    while x<100000:x*=10;i+=1
    return f'{x.numerator//x.denominator}e-{i}'
a=[]
for m in range(1,16):
    for s in range(17):
        x,why=test(m,s)
        assert x>0
        a.append([m,s,why,str(x),floor(x)])
v=min(F(t[3])for t in a)
print('threshold',floor(v),'balanced',floor(tails[16]/2),'all',len(a))
write('decision',dict(thin={m:str(w) for m,w in terms.items()},cells=a,minimum=str(v),floor=floor(v),balanced=floor(tails[16]/2),
                      caps=[cap(q,16)for q in range(33)],ranks=[[r,max(r,18),2*max(18,r)-32]for r in range(8,26)]))
