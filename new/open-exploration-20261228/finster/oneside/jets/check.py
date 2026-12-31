import csv, sympy as s
Q=s.Rational
if not __debug__:raise SystemExit(2)
rows=[]
for name,a,n,k,theta in [('W',Q(2),10,8,Q(17,40)),('D',Q(5,2),16,10,Q(67,150))]:
 l=a+1;q=a-1;g=(q/l)**2;gain=16*q*q*10**26/l**2/n**2
 assert Q(32,25)-2*theta>Q(1,5) and gain>10**23
 total=0
 for i,x,m in [('self',Q(1),1),('edge',q/l,k),('other',-Q(1,3 if n==10 else 7),n-k-1)]:
    c=[-4*x,4*x*x+2*g,-4*x*g,g*g]
    p=Q(7,50)*g+(x*x-g if i=='self' else 0)
    total+=l*l*m*p
    rows.append([name,i,m,x,x+1/(50*l),*c,p,gain])
 assert total==Q(47,50)*n
with open('nodes.csv','w') as f:
 w=csv.writer(f,lineterminator='\n');w.writerow('model kind count x h c1 c2 c3 c4 price gain'.split());w.writerows(rows)
nodes=[r[4] for r in rows]
assert min(abs(i-j) for i in nodes for j in nodes if i!=j)==Q(1,1050)
V=s.Matrix([[s.binomial(k,d)*x**(k-d) for k in range(24)] for x in nodes for d in range(4)])
B=s.eye(24)[:,::4]
H=V.inv()*B
assert V*H==B
with open('hermite.csv','w') as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['h']+list(range(24)))
 for h,p in zip(nodes,H.T.tolist()):w.writerow([h]+p)
assert (5*1050)**20*125*sum(s.binomial(19+k,k)*1050**k for k in range(4))<10**140
assert 10**26*5**4*(1+10**60*5**4)<10**120
assert (Q(1,10**24)/10**8)**12==Q(1,10**384)
assert 6*16*10**140*10**120 <10**265
print('Six exact pair nodes, 144 jet constraints, both row prices 47/50.')
print('Compact fourth trace gains',rows[0][-1],rows[3][-1])
