"""Compile both quotient maps from the raw binary truth columns."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cut import C,U,P,kernel,vv,Span
X=P+[(P[2]^P[9])&P[10],U[0]]
S3=Span([a&b&c for a in X for b in X for c in X])
V=Span(X)
for h in kernel(S3.cols+C.cols):V.add(vv(C.cols,h>>len(S3)))
X=[V.cols[0]]+V.cols[-3:]+V.cols[1:11]
S2=Span([a&b for a in X for b in X])
S3=Span([a&b for a in S2.cols for b in X])
S4=Span([a&b for a in S3.cols for b in X])
T=Span(S3.cols)
for g in kernel(S4.cols+C.cols):
 T.add(vv(C.cols,g>>len(S4)))
assert [len(a)for a in (X,S2,S3,S4,T)]==[14,63,144,206,163]
assert len(Span(S3.cols+C.cols))==len(S3)+len(C)-len(V)
assert len(V)==14
for g in S4.cols:T.add(g)
assert len(T)==206
# Multiplication by X[3] annihilates the top quotient.
Y=[X[0]]+X[1:3]+X[4:]
assert all(S3.reduce(X[3]&r)[0]==0 for r in S3.cols)
if __name__=='__main__':
 for a in Y[1:]:
  for b in Y[1:]:
   for c in Y[1:]:
    for d in Y[1:]:
     v=T.get(a&b&c&d)>>144
     print(v>>19,v&((1<<19)-1))
Q=Span(S2.cols+C.cols)
L=len(Q)
assert L==107
for r in S4.cols:Q.add(r)
assert len(Q)==231
if __name__=='__main__':
 for a in Y[1:]+[X[3]]:
  for b in Y[1:]+[X[3]]:
   for c in Y[1:]+[X[3]]:
    for d in Y+[X[3]]:
      v=Q.get(a&b&c&d)>>L
      print(v>>64,v&((1<<64)-1))
