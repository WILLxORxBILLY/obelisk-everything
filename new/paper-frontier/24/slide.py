from collections import defaultdict
s=defaultdict(list)
for l in open("cap23.txt"):
 i,x,_=l.split()[:3]
 if i!='total':s[int(i)].append(tuple(x[:-1].split('.')))
for tri in ((6,5,4),(8,7)):
 R=s[tri[0]]
 for i in tri[1:]:
  R=[x+y[-1:] for x in R for y in s[i] if x[-5:]==y[:5]]
 def rev(x,t):
  res=[]
  for a in x[::-1]:
   if '1' in a:
    res.append('6'*t+a.lstrip('6'))
    t=int(a.startswith('6'))
   else:res.append(a)
  return tuple(res)
 R2=[x for x in R if any(rev(x,t) in R for t in [0,1])]
 for groups in R2:
  for miss in ([1,2] if len(groups)==8 else [1]):
   if len(groups)==8:
    chains=['93']*6
    for i in range(4):
     if i==miss:continue
     chains[i]+='8'
   else:
    chains=['938']*4+['93','9']
   chains[5]='9'
   j=[i for i in range(4) if '8' in chains[i]][:-1]
   if len(groups)==7:j.remove(miss)
   for h,i in enumerate(j):chains[i]+='0'+('5' if h==0 else '')
   G=groups[2-miss:] if len(groups)==8 else groups
   print(''.join(a+b for a,b in zip(G,chains+[''])))
