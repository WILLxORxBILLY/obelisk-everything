from find import *
s='0000011111';t='0001111100'
def best():
 a=[(u,table(u,t)) for z,u in possible(10) if z==s and u[0][1][0]==1 and all(len(set(h))<10 for w,h in u) and table(u,t)]
 b=[(u,table(u,s)) for z,u in possible(10) if z==t and u[0][1][0]==2 and all(len(set(h))<10 for w,h in u) and table(u,s)]
 ans={}
 for u,r in a:
  for v,l in b:
   if all(l.get(i,j)==j for i,j in r.items()):
    m={**l,**r}
    width=sum((x,0) in m and (x,1) in m and m[x,0]!=m[x,1] for x in range(64))
    ans.setdefault((width,len(set(i for i,p in m)),len(m)),(u,v,m))
 print(len(a),len(b),len(ans),min(ans))
 return ans[min(ans)]
if __name__=='__main__':
 u,v,m=best()
 print(s,u,t,v)
 for x in sorted(set(x for x,y in m)):
    print(x,name(x),*(m.get((x,i),'-') for i in range(2)))
