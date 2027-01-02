"""Rigorous scalar proof of the boost inequality, by rational bisection."""
from fractions import Fraction as F
import csv

r=F(7,54)
G0=5*(1-2*r)**2
def g(L,y):
    R=1+y*y/L
    return max(F(0),1-r*R)**2/R
assert g(F(7,200),F(17,100))+g(F(7,200),F(0))<F(57,100)*F(193,100)
assert g(F(7,200),F(1,2))==0

def scalar(kind,lo,hi,price,slope):
    L=1-lo/2
    stack=[(F(0), F(3 if kind else '1.5'),0)]
    leaves=depth=0
    while stack:
        a,b,d=stack.pop()
        if not kind:
            lower=max(1-b,a-1,F(0))
            ok=5*(g(L,lower)+g(L,1+a)-slope*a*a)+slope*hi+price<G0
        else:
            ok=a*a>=5*hi or 16*F(241,25)*hi**3*g(L,3-b)<=price*a**6
        if ok:
            leaves+=1
            depth=max(d,depth)
            continue
        if d==18:
            return None
        mid=(a+b)/2
        stack.extend(((a,mid,d+1),(mid,b,d+1)))
    return leaves,depth

segments=[
('1/36','.40','.35','.53','.61'),
('.40','.75','.35','.61','.70'),
('.75','1','.43','.70','.78'),
('1','1.40','.50','.78','.92'),
('1.40','1.75','.59','.92','.85'),
('1.75','1.93','.62','.85','.78'),
('1.93','2','.57','.78','.76')]
rows=[]
for data in segments:
    a,b,u,p,q=map(F,data)
    stack=[(a,b)]
    while stack:
        lo,hi=stack.pop()
        price=u*hi
        slope=p+(q-p)*((hi+lo)/2-a)/(b-a)
        word=scalar(0,lo,hi,price,slope)
        sign=(0,0) if lo>=F('1.93') else scalar(1,lo,hi,price,slope)
        if not word or not sign:
            if hi-lo<F(1,2**16): raise ValueError((data,lo,float(lo),word,sign))
            mid=(lo+hi)/2
            stack.extend(((mid,hi),(lo,mid)))
            continue
        rows.append((lo,hi,slope,price,*word,*sign))
rows.sort()
assert rows[0][0]==F(1,36) and rows[-1][1]==2
assert all(i[1]==j[0] for i,j in zip(rows,rows[1:]))
with open("slabs.csv","w",newline="") as h:
    w=csv.writer(h,lineterminator='\n')
    w.writerow(['u_lo','u_hi','slope','price','word_cells','word_depth','cube_cells','cube_depth'])
    w.writerows(rows)
print('radial slabs',len(rows),'word',sum(i[4] for i in rows),'cube',sum(i[6] for i in rows),'maximum depth',max(max(i[5],i[7]) for i in rows))
