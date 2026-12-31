"""Optional numerical search. Only the rational feasibility checks in bound.py enter the proof."""
import mpmath as mp
mp.mp.dps=50
q=mp.mpf(1)/5
def equations(f,d,t,h,a,b):
    w=(1-f-d)/2
    U=[];eq=[];y=0;n=0
    for l,s in [(f,t),(d,h)]:
        v=l*s/w
        z=(a-b+(a+b/2)*s)/(1+s*v)
        eq.append(z*v*(1+s*v)-(a+b/2+(a-b/4)*s))
        U.append((z,z*v,z*v*v))
        x=l/(1+s*v)
        y+=x*(1+s)**2;n+=x*(1-s/2)**2
    z=(U[0][2]+U[1][2])/2
    return *eq,y-1+q,n-q,U[0][0]+1-z,U[1][0]-z
r=mp.findroot(equations,(.759,.018,.447,4.36,.738,.794))
print([mp.nstr(x,18) for x in r])
# The two active simultaneous patterns are one row and a row/column union.
def sums(z,a,b):
    A=[(0,0)]+[(2,2)]*3+[(3,3)]*2
    B=[(0,2)]*2+[(2,4)]*4
    out=[]
    for T in [A,B]:
        w=[1/(z+a*i/3+b*j/6) for i,j in T]
        den=sum(u*u for u in w)
        out.append((sum(w),sum(u*u*i/3 for (i,j),u in zip(T,w))/den,
                    sum(u*u*j/6 for (i,j),u in zip(T,w))/den))
    return out
print([mp.nstr(x,18) for x in mp.findroot(lambda z,a:(sums(z,a,0)[0][0]-6,sums(z,a,0)[0][1]-q),(.39,1.38))])
def mix(z,a,b,m):
    u,v=sums(z,a,b)
    return u[0]-6,v[0]-6,m*u[1]+(1-m)*v[1]-q,m*u[2]+(1-m)*v[2]-q
print([mp.nstr(x,18) for x in mp.findroot(mix,(.4,1.02,.61,.7))])

# Rank-five charts. Homogeneous stationarity and two binding bias constraints.
def objective(a,b,c,d,t,l,h,z):
    x=(1-t*t)/(1+t*t);y=2*t/(1+t*t)
    return a*a-z*(a*a+b*b+c*c+d*d-1)+l*(2*(-a*c*x+(a*d+b*c)*y+b*d*x)-3*q)+h*(2*(a*c*x+(a*d+b*c)*y/2-b*d*x/4+3*b*d/4)-3*q)
r=mp.findroot(lambda *v:tuple(mp.diff(objective,v,tuple(int(i==j) for i in range(8))) for j in range(8)),(.875,.2135,.207,.38,.638,.16,.6068,1.2276))
print([mp.nstr(x,20) for x in r])
def chart(z,a,b):
    out=[]
    for T in [[(0,0),(1,2),(1,1),(1,1),(0,1),(0,1)],[(1,0),(0,2)]*3]:
        w=[1/(z+a*i+b*j/2) for i,j in T]
        den=sum(u*u for u in w)
        out.append((sum(w),sum(u*u*i for (i,j),u in zip(T,w))/den,
                    sum(u*u*j/2 for (i,j),u in zip(T,w))/den))
    return out
print([mp.nstr(x,20) for x in mp.findroot(lambda z,b:(chart(z,0,b)[0][0]-6,chart(z,0,b)[0][2]-q),(.448,1.55))])
def cmix(z,a,b,m):
    u,v=chart(z,a,b)
    return u[0]-6,v[0]-6,m*u[1]+(1-m)*v[1]-q,m*u[2]+(1-m)*v[2]-q
print([mp.nstr(x,20) for x in mp.findroot(cmix,(.45,.247,1.316,.9))])
