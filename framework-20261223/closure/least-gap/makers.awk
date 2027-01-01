# real comparison forms of the two ranks (columns from Correspondences 10 = Origin = PairFold 12). For two silent made actors a, b: which makers give which cross table?
function par(n,  p){p=0; while(n>0){p+=n%2; n=int(n/2)} return p%2}
function and(x,y,  r,b){r=0;b=1; while(x>0&&y>0){if(x%2&&y%2)r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function xor(x,y,  r,b){r=0;b=1; while(x>0||y>0){if((x%2)!=(y%2))r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function Bx(x,y,  s,i,t){s=0;i=0;t=y; while(t>0){if(t%2)s=xor(s,col[i]); t=int(t/2); i++} return par(and(s,x))}
BEGIN{split(R==8?"22 41 73 134 97 146 148 104":"36 20 11 4 2 1",c," "); for(i=1;i<=R;i++)col[i-1]=c[i]; N=2^R
for(x=0;x<N;x++)for(y=0;y<N;y++)B[x,y]=Bx(x,y)
bad=0; for(x=0;x<N;x++){if(B[x,x])bad++; for(y=0;y<N;y++)if(B[x,y]!=B[y,x])bad++}; print "rank",R,"form faults",bad
n=split(ACT,A," "); a=A[1]; b=A[2]; print "actors",a,b,"B",B[a,b]
for(p=1;p<N;p++)if(B[p,a])for(r=1;r<N;r++)if(B[r,b]){q=xor(p,a); s=xor(r,b); m=B[p,r] B[p,s] B[q,r] B[q,s]; cnt[m]++; ind=(r!=p&&r!=q&&s!=p&&s!=q); if(ind){ci[m]++; if(!(m in ex)||(p==P&&!(m in exP))){ex[m]=p","q" "r","s; if(p==P)exP[m]=1}}}
for(m in cnt)print m,cnt[m],"with four different makers:",ci[m]+0,ex[m]
# all pairs of distinct actors: how many makers of each kind, silent and other
for(a=1;a<N;a+=(R==8?37:1))for(b=1;b<N;b+=(R==8?11:1))if(a!=b){k1=0;k0=0; for(p=1;p<N;p++)if(B[p,a])for(r=1;r<N;r++)if(B[r,b]){q=xor(p,a);s=xor(r,b); t=B[p,r]+B[p,s]+B[q,r]+B[q,s]; if(t==4)k1++; if(t==0)k0++} T[B[a,b]" ones "k1" zeros "k0]++}
for(t in T)print "over actor pairs: B(a,b) =",t,":",T[t],"pairs"}
