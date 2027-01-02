from hidden import *
def anf(values):
 h=list(values)
 for i in range(7):
  for x in range(128):
   if x>>i&1:h[x]^=h[x^(1<<i)]
 return [i for i,u in enumerate(h)if u]
def main():
 D,c,B=load();G=symmetry(D)
 odd=sorted({tuple(sorted({f[x]for f in G}))for x in X if B(c,x)})
 reps=[C[0] for C in odd]
 V=[i|(128 if i.bit_count()%2==0 else 0)for i in range(128)]
 assert all(B(c,x)for x in V)
 hist=Counter();table=[];best={}
 for j in range(256):
  f={g[x]:(j>>i&1)^shade(g)for i,x in enumerate(reps)for g in G}
  assert all(f[g[x]]==f[x]^shade(g) for x in V for g in G)
  L=options(D,c,B,G,odd,'shore',2,f)
  M=match(L)
  n=sum(len(L[x][z])for x,z in M.items())
  poly=anf([f[x]for x in V]);deg=max(x.bit_count()for x in poly)
  hist[deg,n]+=1;table.append([j,deg,n])
  if n not in best or (deg,len(poly))<best[n][0]:best[n]=((deg,len(poly)),j,poly,f)
 print('tag, odd inputs routed',dict(sorted(hist.items())))
 assert hist[1,128]==2 and sum(v for (d,n),v in hist.items() if d==1)==2
 save('tags',dict(reps=reps,table=table))
if __name__=='__main__':main()
