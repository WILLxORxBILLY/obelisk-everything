"""Exact outward-rounded integer enclosures, with a complete leaf-word ledger."""
from math import isqrt
import csv, sys
if not __debug__:raise SystemExit('assertions required')
L=10**12
def hi(x):return isqrt(x)+1
def check(row):
    A,B,C,D,P,Q=[k*(L//10000) for k in row]
    V=hi((471*L**2+130*B**2)//8)-8*L-B
    root=((471000*L**2)//(70000*A)+1)
    tail=V+((102*L*L//100-C*C+max(P*(root-A),-P*B))//Q)+2
    assert tail>0
    leaves=[]
    def visit(l,r,u,v,path):
        # l,r bound determinant root g. u,v bound a-3-g+1/200.
        w=102*L**2//100-C*C+max(P*(r-A),P*(l-B))+Q*(V-u)
        if w<0:
            leaves.append(path+'s')
            return
        z=471*L**2//10-7*A*l
        if z<=0:
            leaves.append(path+'z')
            return
        alo=l+u+3*L;ahi=r+v+3*L
        m=v*L if v<=2*L else (v+2*L)**2//8+1
        h=28*L-32*L//400+12*alo-4*hi(m*(v+2*r)//L)
        t=h*L-20*D*hi(r**3//L)
        e=4*ahi**2+104*ahi*L+2*r*r-8*h*L+164*L**2
        k=48*(L+ahi)+29*hi(e)
        if t>0 and 5*t*t*L>k*z*w:
            leaves.append(path+'+')
            return
        if len(path)>48:raise ValueError('unclosed',row,l/L,r/L,u/L,v/L)
        if r-l>v-u:
            m=(r+l)//2
            visit(l,m,u,v,path+'0'); visit(m,r,u,v,path+'1')
        else:
            m=(v+u)//2
            visit(l,r,u,m,path+'0'); visit(l,r,m,v,path+'1')
    visit(0,root,0,tail,'')
    return leaves
if __name__=='__main__':
    rows=[tuple(map(int,r)) for r in csv.reader(open('dual.csv'))]
    area=0
    logs=[]
    for i,r in enumerate(rows):
        a,b,c,d,p,q=r
        assert 13000<=a<b<=26000 and 0<=c<d<=10000 and abs(p)<=4000 and 0<q<=3500
        for x,y,z,w,_,_ in rows[:i]:assert y<=a or x>=b or w<=c or z>=d
        area+=(b-a)*(d-c)
        leaves=check(r)
        logs.append(','.join(leaves)+'\n')
    assert area==13000*10000
    if sys.argv[1:]==['--write']:open('ledger.csv','w').writelines(logs)
    else:assert sys.argv[1:]==[] and logs==open('ledger.csv').readlines()
    print('PASS full dual cover',len(rows),'boxes',sum(s.count(',')+1 for s in logs),'leaves, zero open')
