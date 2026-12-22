import math
for beta in (1,1.5,2,3):
  row=[]
  for n in (6,12,24,100,1000,10000,100000):
    wt=[(i+0.5)**2/((n-i-0.5)/n)**beta for i in range(n)]
    row.append((n,round(wt[-1]/sum(wt),4)))
  print(beta,row)
print("8/pi^2=",8/math.pi**2)
# mean departure of A2 rest, beta=2, closed core
for n in (6,24,200):
  num=den=0
  for i in range(n):
    w=((n-i-0.5)/n)**2
    for j in range(i+1):
      a=0.5 if i==j else 1
      wt=a*(i+0.5)/w; num+=wt*(i-j)/n; den+=wt
  print(n,num/den)
