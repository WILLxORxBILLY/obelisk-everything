from lat import *
import math
n=12; beta=2
wl=lambda i: (1-F(i+1,n))**beta  # link i->i+1 at radius (i+1)/n
K=rates(n,n,wlink=wl)
# balance against count
ok=all(count(x,n)*K[x][y]==count(y,n)*K[y].get(x,0) for x in K for y in K[x])
print("A1 detailed balance vs count:",ok)
# c sign on full cells j in middle
j=n//2
for i in range(j+1,n):
    x=(i,j); c=sum(r*(d(y,n)-d(x,n)) for y,r in K[x].items())
    r=(i+0.5)/n; w=(1-r)**beta; wp=-beta*(1-r)**(beta-1)
    print(i, round(r,3), float(c)*n*n, (w/r+wp), "switch r*=",1/(1+beta))
# A2
wp_=lambda x: (1-(x[0]+F(1,2))/n)**beta
K2=rates(n,n,wplace=wp_)
ok2=all(count(x,n)/wp_(x)*K2[x][y]==count(y,n)/wp_(y)*K2[y].get(x,0) for x in K2 for y in K2[x])
print("A2 balance vs count/w:",ok2)
