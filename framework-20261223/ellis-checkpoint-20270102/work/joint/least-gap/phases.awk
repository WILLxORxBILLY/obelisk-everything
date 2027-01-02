# The 512 starts of Dec 21 (phases.tsv: phase, four-slide sign, X6, X8; from packet.csv of the entropy lane). Two made things a, b with a + b = w, where w is the mark whose comparison is the old four-slide sign. Makers of both kinds: does any of the 512 tell them apart?
function and(x,y,  r,b){r=0;b=1; while(x>0&&y>0){if(x%2&&y%2)r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function xor(x,y,  r,b){r=0;b=1; while(x>0||y>0){if((x%2)!=(y%2))r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function par(n,  p){p=0; while(n>0){p+=n%2; n=int(n/2)} return p%2}
function B(R,x,y,  s,i,t){s=0;i=0;t=y; while(t>0){if(t%2)s=xor(s,col[R,i]); t=int(t/2); i++} return par(and(s,x))}
function turn(R,p,x){return B(R,p,x)?xor(x,p):x}
BEGIN{FS="\t"; n=split("36 20 11 4 2 1",c," "); for(i=1;i<=n;i++)col[6,i-1]=c[i]; n=split("22 41 73 134 97 146 148 104",c," "); for(i=1;i<=n;i++)col[8,i-1]=c[i]
# the four-mark charts of Correspondences 10: (1, 5, 13, 58) at rank 6, (39, 103, 20, 152) at rank 8. First pair kept; for the second thing b all makers r, r + b
P[6]=1;Q[6]=5;r1[6]=13;s1[6]=58; P[8]=39;Q[8]=103;r1[8]=20;s1[8]=152
for(R=6;R<=8;R+=2){a[R]=xor(P[R],Q[R]); b[R]=xor(r1[R],s1[R]); w[R]=xor(a[R],b[R]); for(r=1;r<2^R;r++)if(B(R,r,b[R])){s=xor(r,b[R]); m=B(R,P[R],r) B(R,P[R],s) B(R,Q[R],r) B(R,Q[R],s); k[R,m]++; if(m=="0000"&&!(R in r0)){r0[R]=r;s0[R]=s}}
printf "rank %d: made things %d and %d (B = %d), together %d; makers of the first %d,%d; of the second: %d all other (for example %d,%d), %d all silent (for example %d,%d)\n",R,a[R],b[R],B(R,a[R],b[R]),w[R],P[R],Q[R],k[R,"1111"],r1[R],s1[R],k[R,"0000"],r0[R],s0[R]}}
FNR>1{N++; sign=($2==1?0:1); for(R=6;R<=8;R+=2){X=(R==6?$3:$4); if(B(R,w[R],X)==sign)old[R]++
 A1=xor(P[R],Q[R]); B1=xor(r1[R],s1[R]); B0=xor(r0[R],s0[R]); x1=turn(R,A1,turn(R,B1,X)); x2=turn(R,B1,turn(R,A1,X)); y1=turn(R,A1,turn(R,B0,X)); y2=turn(R,B0,turn(R,A1,X)); if(x1==x2&&x2==y1&&y1==y2)same[R]++; minus[R]+=sign}}
END{for(R=6;R<=8;R+=2)printf "rank %d: %d starts; the mark gives the old sign on %d (%d of them minus); both orders and both kinds of makers leave the same on %d\n",R,N,old[R],minus[R],same[R]}
