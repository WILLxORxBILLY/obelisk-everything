/* which states of a small ring net can acts reach from one another? links that turn (step 258), one at a time, and all going one link; or the act at a place of step 230 and going */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
static const int WX[6]={1,1,0,-1,-1,0},WY[6]={0,1,1,0,-1,-1};
static int L,M,n; static uint64_t C[130][12]; static uint32_t *up;
static uint32_t find(uint32_t a){while(up[a]!=a){up[a]=up[up[a]];a=up[a];}return a;}
static void join(uint32_t a,uint32_t b){a=find(a);b=find(b);if(a!=b){if(a<b)up[b]=a;else up[a]=b;}}
static uint32_t rankof(int*s){for(int i=1;i<n;i++){int v=s[i],j=i;while(j&&s[j-1]>v){s[j]=s[j-1];j--;}s[j]=v;}uint64_t r=0;for(int i=0;i<n;i++)r+=C[s[i]][i+1];return r;}
static void unrank(uint64_t r,int*s){for(int i=n;i>0;i--){int v=i-1;while(C[v+1][i]<=r)v++;s[i-1]=v;r-=C[v][i];}}
static int sg(int i,int j){int k=(i-j+6)%6;return k==1||k==5?1:k==2||k==4?-1:0;}
static int T(int j,int i){int k=(i-j+6)%6;static const int t[6]={0,2,1,3,5,4};return (j+t[k])%6;}
int main(int c,char**v){L=atoi(v[1]);n=atoi(v[2]);int law=atoi(v[3]);M=6*L*L;for(int a=0;a<=M;a++)for(int b=0;b<12;b++)C[a][b]=b==0?1:a==0?0:C[a-1][b-1]+C[a-1][b];uint64_t tot=C[M][n];up=malloc(tot*4);for(uint64_t i=0;i<tot;i++)up[i]=i;
 for(uint64_t r=0;r<tot;r++){int s[12],t[12];unrank(r,s);
  for(int i=0;i<n;i++){int x=s[i]/6/L,y=s[i]/6%L,w=s[i]%6;t[i]=((x+WX[w]+L)%L*L+(y+WY[w]+L)%L)*6+w;} join(r,rankof(t));
  if(law&1)for(int j=0;j<3;j++)for(int p=0;p<L*L;p++){int q=((p/L+WX[j])%L)*L+(p%L+WY[j])%L,S=0,any=0;for(int i=0;i<n;i++)if(s[i]/6==p||s[i]/6==q){int g=sg(s[i]%6,j);S+=g;any|=g;}if(!any||S)continue;for(int i=0;i<n;i++)t[i]=(s[i]/6==p||s[i]/6==q)?s[i]/6*6+T(j,s[i]%6):s[i];join(r,rankof(t));}
  if(law&2)for(int p=0;p<L*L;p++){int m=0;for(int i=0;i<n;i++)if(s[i]/6==p)m|=1<<s[i]%6;int o=-1,c1=0,f=-1,fc=0;for(int i=0;i<3;i++){int z=((m>>i)&1)+((m>>(i+3))&1);if(z==1){o=i;c1++;}if(z==2){f=i;fc++;}}if(c1!=1||fc!=1)continue;int e=3-o-f;for(int i=0;i<n;i++)t[i]=(s[i]/6==p&&s[i]%6%3==f)?p*6+e+(s[i]%6>=3?3:0):s[i];join(r,rankof(t));}
 }
 /* kinds: number, sum of ways, the fourth; then on the ring also, by remainders of L: the turning, and the sum of the places as far as going leaves it */
 uint32_t *cnt=calloc(tot,4); for(uint64_t r=0;r<tot;r++)cnt[find(r)]++;
 uint64_t orb=0; for(uint64_t r=0;r<tot;r++)orb+=up[r]==r;
 for(int lev=0;lev<3;lev++){ enum{H=1<<24}; static uint64_t *sz,*key; static uint32_t *bg; sz=calloc(H,8);key=calloc(H,8);bg=calloc(H,4);
  for(uint64_t r=0;r<tot;r++){int s[12];unrank(r,s);int x=0,y=0,f=0,A=0,X=0,Y=0;for(int i=0;i<n;i++){int w=s[i]%6,p=s[i]/6/L,q=s[i]/6%L;x+=WX[w];y+=WY[w];f+=w%2?-1:1;A+=p*WY[w]-q*WX[w];X+=p;Y+=q;}
   uint64_t k=(x+30)*64+(y+30);k=k*32+f+12; if(lev>0)k=k*8+((A%L)+L)%L; if(lev>1){int a=((x%L)+L)%L,b=((y%L)+L)%L,bx=99,by=99;for(int t=0;t<L;t++){int u=(X+t*a)%L,v=(Y+t*b)%L;if(u*8+v<bx*8+by){bx=u;by=v;}}k=k*64+bx*8+by;}
   k++; uint64_t h=(k*11400714819323198485ull)>>40; while(key[h]&&key[h]!=k)h=(h+1)&(H-1); key[h]=k;sz[h]++; uint32_t z=cnt[find(r)]; if(z>bg[h])bg[h]=z;}
  uint64_t kinds=0,in=0;for(int h=0;h<H;h++)if(key[h]){kinds++;in+=bg[h];}
  if(!lev)printf("ring %d by %d, %d things, %s: states %lu, reaches %lu; ",L,L,n,law==1?"links turn, all go":law==2?"act at a place, all go":"both, all go",tot,orb);
  printf("%s %lu kinds, the largest reach of each holds %.3f of all; ",lev==0?"by number, sum, fourth:":lev==1?"and turning:":"and places:",kinds,(double)in/tot); free(sz);free(key);free(bg);}
 printf("\n");}
