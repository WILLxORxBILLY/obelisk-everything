import itertools
B=lambda u,v:(u[0]*v[1]+u[1]*v[0])%2
W=list(itertools.product((0,1),repeat=2));T=lambda a,x:tuple((x[i]+B(x,a)*a[i])%2 for i in range(2))
print(all(B(T(a,w),k)==B(w,T(a,k)) for a in W for w in W for k in W), all(T(a,k)==k for a in W for k in W if B(a,k)==0))
