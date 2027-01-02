from walk import *
pairs={
'E':('01 12 42 10 15 01 10 15 01 57 24 10','01 12 42 01 15 01 01 15 01 57 24 01','07'),
'U':('01 12 43 10 06 14 01 10 46 01 63 10','01 12 43 01 06 14 01 01 46 01 63 01','03'),
'V':('07 02 70 07 75 26 70 02 07 72 23 70','07 02 07 70 75 26 70 02 70 72 23 70','03')}
def verify():
 for n,(w,c,u)in pairs.items():
  a=opening(n)
  pair=set(parse(w)[0])
  assert [e if e[1]not in pair else None for e in parse(w)]==[e if e[1]not in pair else None for e in parse(c)]
  for s in (w,c):
   g=a;h=0;prior=[]
   for i,j in parse(s):
     assert B(g[i],g[j])
     prior.append(B(g[0],g[int(u[1])]))
     g,h=audit(g,h,i,j)
   assert all(g[i]==a[i]for i in pair) and len(prior)==12
   assert B(g[0],g[int(u[1])])==int(s==w)
   assert set(record(a,g,h))==(pair if s==w else set())
   if s==w:assert not any(prior)
   print(n,g,h,record(a,g,h),prior,B(g[0],g[int(u[1])]))
if __name__=='__main__':verify()
