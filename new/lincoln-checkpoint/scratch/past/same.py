import subprocess,sys
m={'x':1,'y':2}; L=['x','y']; a=b=0
for _ in range(60):
    if a==b: a=0; b+=1
    else:
        for p,q in ((a,b),(b,a)):
            u,v=L[p],L[q]
            if m[u]!=m[v]: t='['+u+','+v+']'; m[t]=m[u]^m[v]; L.append(t)
        a+=1
r=open('lean.out').read().split(); print('same list as the Lean run:',r==L,'| length',len(L),len(r))
