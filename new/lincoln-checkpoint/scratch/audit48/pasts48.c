/* pasts48.c -- own check of agr/pub/pasts.py, coded apart, with lists instead of tables so that larger nets fit.
   mode 0: rounds, any two that are other may meet. 1: rounds, home places next to each other as well. 3: rounds, any two others, but of these one with most start things in common with it. 2: one meeting at a time, each pair of others alike (step 410's rule).
   4: rounds, any two others, of these one whose MEANING shares most places. 5, 6: rounds, decided by the pair alone: others that share at least th of the smaller meaning (5), at least th places (6); partner by lot.
   8: rounds, any two others, of these one that is other to the most of the same lines (read off the table of comparisons among the lines: no places, no start things).
   usage: pasts48 mode L rounds seed [th] */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef struct {int n; int *a;} S;
static int L,N; static unsigned long long x0;
static unsigned long long rnd(void){x0^=x0<<13;x0^=x0>>7;x0^=x0<<17;return x0*2685821657736338717ULL;}
static int rn(int n){return (int)((rnd()>>11)%(unsigned long long)n);}
static int id(int x,int y,int z){return ((x+L)%L)*L*L+((y+L)%L)*L+(z+L)%L;}
static void nb(int p,int *o){int x=p/(L*L),y=p/L%L,z=p%L;o[0]=id(x+1,y,z);o[1]=id(x-1,y,z);o[2]=id(x,y+1,z);o[3]=id(x,y-1,z);o[4]=id(x,y,z+1);o[5]=id(x,y,z-1);}
static S mix(S a,S b,int sym){S c;c.a=malloc(sizeof(int)*(a.n+b.n+1));c.n=0;int i=0,j=0;while(i<a.n||j<b.n){if(j>=b.n||(i<a.n&&a.a[i]<b.a[j]))c.a[c.n++]=a.a[i++];else if(i>=a.n||b.a[j]<a.a[i])c.a[c.n++]=b.a[j++];else{if(!sym)c.a[c.n++]=a.a[i];i++;j++;}}c.a=realloc(c.a,sizeof(int)*(c.n+1));return c;}
static S *M,*P,*inv; static int *cap; static unsigned char *par,*odd; static int *tou,*I;
static void iadd(int p,int u){if(inv[p].n==cap[p]){cap[p]=cap[p]*2+4;inv[p].a=realloc(inv[p].a,sizeof(int)*cap[p]);}inv[p].a[inv[p].n++]=u;}
static void idel(int p,int u){int i;for(i=0;inv[p].a[i]!=u;i++);inv[p].a[i]=inv[p].a[--inv[p].n];}
/* all lines other to u, into out; free: only those still free (or 0) */
static int others(int u,int *out,char *fr,int near){int k=0,m=0,o[6],i,j;
  for(i=0;i<M[u].n;i++){nb(M[u].a[i],o);for(j=0;j<6;j++){if(!odd[o[j]]){odd[o[j]]=2;I[k++]=o[j];}odd[o[j]]^=1;}}
  int t=0;for(i=0;i<k;i++){int p=I[i];if(odd[p]&1)for(j=0;j<inv[p].n;j++){int v=inv[p].a[j];if(!par[v]){par[v]=2;tou[t++]=v;}par[v]^=1;}odd[p]=0;}
  if(near)nb(u,o);
  for(i=0;i<t;i++){int v=tou[i];if((par[v]&1)&&v!=u&&(!fr||fr[v])){int ok=!near;if(near)for(j=0;j<6;j++)ok|=o[j]==v;if(ok)out[m++]=v;}par[v]=0;}
  return m;}
static int has(S a,int p){int l=0,h=a.n;while(l<h){int m=(l+h)/2;if(a.a[m]<p)l=m+1;else h=m;}return l<a.n&&a.a[l]==p;}
static int six(int u,int *out,char *fr){int o[6],q[6],i,j,k,m=0;nb(u,o);for(j=0;j<6;j++){int v=o[j];if(!fr[v])continue;int c=0;for(i=0;i<M[u].n;i++){nb(M[u].a[i],q);for(k=0;k<6;k++)c^=has(M[v],q[k]);}if(c)out[m++]=v;}return m;}
static int common(S a,S b){int i=0,j=0,c=0;while(i<a.n&&j<b.n){if(a.a[i]<b.a[j])i++;else if(a.a[i]>b.a[j])j++;else{c++;i++;j++;}}return c;}
static void meet(int u,int v){S s=mix(M[u],M[v],1),p=mix(P[u],P[v],0);int i;
  for(i=0;i<M[u].n;i++)idel(M[u].a[i],u);for(i=0;i<M[v].n;i++)idel(M[v].a[i],v);free(M[u].a);free(M[v].a);free(P[u].a);free(P[v].a);
  M[u]=s;M[v].n=s.n;M[v].a=malloc(sizeof(int)*(s.n+1));memcpy(M[v].a,s.a,sizeof(int)*s.n);P[u]=p;P[v].n=p.n;P[v].a=malloc(sizeof(int)*(p.n+1));memcpy(P[v].a,p.a,sizeof(int)*p.n);
  for(i=0;i<s.n;i++){iadd(s.a[i],u);iadd(s.a[i],v);}}
static int dd(int a){a%=L;if(a<0)a+=L;return a>L/2?a-L:a;}
static double lc,ls,lg;
static void show(int r,int met,int last){double c=0,s=0,g=0,mm=0;double *R=calloc(L,sizeof(double));int u,i;
  for(u=0;u<N;u++){double q=0,c0=0,c1=0,c2=0;int ux=u/(L*L),uy=u/L%L,uz=u%L;for(i=0;i<P[u].n;i++){int p=P[u].a[i],x=dd(p/(L*L)-ux),y=dd(p/L%L-uy),z=dd(p%L-uz);double d=x*x+y*y+z*z;q+=d;c0+=x;c1+=y;c2+=z;int k=(int)ceil(sqrt(d));if(k<L)R[k]++;}
    double n=P[u].n;c+=n;s+=sqrt(q/n);g+=sqrt(fmax(0,q/n-(c0*c0+c1*c1+c2*c2)/n/n));mm+=M[u].n;}
  c/=N;s/=N;g/=N;mm/=N;printf("%3d | met %6d | start things %8.1f | size from own place %6.2f, from own middle %6.2f | meaning %7.1f |",r,met,c,s,g,mm);
  if(r>1)printf(" D %5.2f , %5.2f",log(c/lc)/log(s/ls),log(c/lc)/log(g/lg));printf("\n");lc=c;ls=s;lg=g;
  if(last){double t=0;printf("    start things within k steps of the own place, and how that goes with k:");double o=0;for(i=0;i<L/2;i++){t+=R[i]/N;if(i&&(i==1||i==2||i==3||i==4||i==6||i==8||i==12||i==16||i==20)){static int b=0;printf(" %d: %.1f",i,t);if(b)printf(" (%.2f)",log(t/o)/log((double)i/b));b=i;o=t;}}printf("\n");}
  fflush(stdout);free(R);}
static unsigned long long *OB=0;static int *shc,*sl;static int sn;
static void share(int u){int i,j;sn=0;for(i=0;i<M[u].n;i++){int p=M[u].a[i];for(j=0;j<inv[p].n;j++){int w=inv[p].a[j];if(!shc[w])sl[sn++]=w;shc[w]++;}}}
static void unshare(void){int i;for(i=0;i<sn;i++)shc[sl[i]]=0;}
int main(int c,char**v){int mode=atoi(v[1]);L=atoi(v[2]);int R=atoi(v[3]);double th=c>5?atof(v[5]):0;x0=88172645463325252ULL+1000003ULL*atoi(v[4]);N=L*L*L;int i,r;
  M=calloc(N,sizeof(S));P=calloc(N,sizeof(S));inv=calloc(N,sizeof(S));cap=calloc(N,sizeof(int));par=calloc(N,1);odd=calloc(N,1);shc=calloc(N,4);sl=malloc(4*N);tou=malloc(4*N);I=malloc(4*N);int *out=malloc(4*N),*perm=malloc(4*N);char *fr=malloc(N);
  for(i=0;i<20;i++)rnd();
  for(i=0;i<N;i++){M[i].n=P[i].n=1;M[i].a=malloc(8);P[i].a=malloc(8);M[i].a[0]=P[i].a[0]=i;iadd(i,i);}
  printf("mode %d (%g), net %d^3, seed %s, whole net's size %.2f\n",mode,th,L,v[4],sqrt(3.0*(L*L+2)/12));
  if(mode!=2)for(r=1;r<=R;r++){int met=0;for(i=0;i<N;i++){perm[i]=i;fr[i]=1;}for(i=N-1;i>0;i--){int j=rn(i+1),t=perm[i];perm[i]=perm[j];perm[j]=t;}
      if(mode==8){int W=(N+63)/64;if(!OB)OB=malloc(8UL*W*N);memset(OB,0,8UL*W*N);for(i=0;i<N;i++){int m=others(i,out,0,0);for(int q=0;q<m;q++)OB[(size_t)i*W+out[q]/64]|=1ULL<<(out[q]%64);}}
      int *pu=malloc(4*N);for(i=0;i<N;i++){int u=perm[i];if(!fr[u])continue;int m=mode==1?six(u,out,fr):others(u,out,fr,0);
      if(mode==8&&m){int W=(N+63)/64,k2=0,b=-1;unsigned long long *x=OB+(size_t)u*W;for(int q=0;q<m;q++){unsigned long long *y=OB+(size_t)out[q]*W;int c2=0;for(int w=0;w<W;w++)c2+=__builtin_popcountll(x[w]&y[w]);if(c2>b){b=c2;k2=0;}if(c2==b)out[k2++]=out[q];}m=k2;}
      if(mode>=4&&mode<8&&m){share(u);int k2=0,b=-1;for(int q=0;q<m;q++){int w=out[q],s=shc[w],a=M[u].n<M[w].n?M[u].n:M[w].n;
          if(mode==4){if(s>b){b=s;k2=0;}if(s==b)out[k2++]=w;}
          if(mode==5&&(s>=th*a||a<=2))out[k2++]=w;                       /* the pair alone: at least this part of the smaller one is shared */
          if(mode==6&&(s>=th||a<=2*th))out[k2++]=w;}                     /* the pair alone: at least so many places are shared, or one of them is still small */
        m=k2;unshare();}if(mode==3&&m){int b=-1,k2=0;for(int q=0;q<m;q++){int cc=common(P[u],P[out[q]]);if(cc>b){b=cc;k2=0;}if(cc==b)out[k2++]=out[q];}m=k2;}if(m){int w=out[rn(m)];fr[u]=fr[w]=0;pu[met++]=u;pu[met++]=w;}}
      for(i=0;i<met;i+=2)meet(pu[i],pu[i+1]);free(pu);show(r,met,r==R);}
  else{int top=6;for(r=1;r<=R;r++){int k=0;while(k<N/2){int u=rn(N),m=others(u,out,0,0);if(m>top)top=m;if(rn(top)<m){meet(u,out[rn(m)]);k++;}}show(r,2*k,r==R);}
    /* by count, line by line */
    double a[32]={0},b[32]={0},n[32]={0};for(i=0;i<N;i++){double q=0;int j;for(j=0;j<P[i].n;j++){int p=P[i].a[j],x=dd(p/(L*L)-i/(L*L)),y=dd(p/L%L-i/L%L),z=dd(p%L-i%L);q+=x*x+y*y+z*z;}int w=(int)floor(log2(P[i].n));a[w]+=log(P[i].n);b[w]+=0.5*log(fmax(q/P[i].n,1e-9));n[w]++;}
    printf("    lines by count: how the count goes with the size\n");for(i=1;i<20;i++)if(n[i]>30&&n[i-1]>30&&i>1)printf("      count %6.1f, size %5.2f, lines %6.0f, D %5.2f\n",exp(a[i]/n[i]),exp(b[i]/n[i]),n[i],(a[i]/n[i]-a[i-1]/n[i-1])/(b[i]/n[i]-b[i-1]/n[i-1]));}
  return 0;}
