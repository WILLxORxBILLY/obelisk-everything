"""Finite Walsh certificate for repair-loaded reader panels, using all original differences."""
from gate import U,B,save
from collections import Counter
M=set(U);V=range(1,256);H=set(V)-M
def score(x,d):return (1-2*B(x,d))*(1 if d in M else -1)
def run():
 assert len(H)==135
 Z={x:[score(x,d) for d in V] for x in V}
 for d in V:
  assert sum(Z[x][d-1] for x in U)==8
 for x in V:
  assert sum(Z[x])==(17 if x in M else -15)
  assert sum(Z[x][d-1] for d in U)==(8 if x in M else -8)
 sets=set()
 for w in H:
  neg=[d-1 for d in V if Z[w][d-1]<0]
  assert len(neg)==135
  assert all(sum(Z[x][j] for j in neg)==9 for x in U)
  hot=tuple(x for x in V if B(w,x))
  sets.add(tuple(x for x in hot if x in H))
  assert len(hot)==128 and len(set(hot)&H)==64
  sums=[sum(Z[x][d-1] for x in hot) for d in V]
  assert sums==[128*int(d==w) for d in V]
 assert len(sets)==135
 # Rational panels at density 1/4. Multiplicity per charged grade = 16,
 # 15 additional copies per hot point, versus 24 per charged and 960 singular.
 q=6;hot=[x for x in V if B(q,x)]
 panels=[]
 for p in [Counter({x:24 for x in M})+Counter({q:960}),Counter({x:16 for x in M})+Counter({x:15 for x in hot})]:
  assert sum(p.values())==3840 and sum(p[x] for x in H)==960
  v=[sum(Z[x][d-1]*n for x,n in p.items()) for d in V]
  panels.append([min(v),max(v),len(set(p)&H)])
 assert panels==[[-768,1152,1],[128,2048,64]]
 print('contrast duals',len(sets),'panels',panels)
 save('contrast.json',dict(panels=panels,hot=hot,singular=sorted(H),charged=U))
if __name__=='__main__':run()
