/* shortest way back, by legal hits only (x_j becomes x_j times x_i, if i and j are other), from the end of a route to the bank it began with.
   reads lines: tag chi mode n g0..g(n-1) k then k hits i j. chi 1: each resident squares to -1. mode 0: every signed word back; mode 1: grades and all real signs back (names may differ). Prints one number a line. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 K; static const int J[8]={22,41,73,134,97,146,148,104}; static uint8_t B[256][256],C[256][256]; static int par(int x){return __builtin_popcount(x)&1;}
typedef struct{uint8_t g[10],s[10];}St; static int mode,n;
/* the sign of each set of held things that adds up to nothing, one for each place that depends on those before it */
static int fact(const St*a){int base[9][2]={{0}},out=0,f=0;for(int i=0;i<n;i++){int x=a->g[i],m=1<<i;while(x){int t=32-__builtin_clz(x);if(base[t][0]){x^=base[t][0];m^=base[t][1];}else{base[t][0]=x;base[t][1]=m;break;}}if(!x){int s=0,g=0;for(int k=0;k<n;k++)if(m>>k&1){s^=a->s[k]^C[g][a->g[k]];g^=a->g[k];}out|=s<<f++;}}return out;}
static K key(const St*a){K k=0;for(int i=0;i<n;i++)k=k<<8|a->g[i];if(mode==0)for(int i=0;i<n;i++)k=k<<1|a->s[i];else k=k<<2|fact(a);return k+1;}
typedef struct{K*t;uint64_t m,n;St*q;uint64_t cap;}Set;
static int put(Set*h,const St*a){K k=key(a);uint64_t i=((uint64_t)(k*((K)11400714819323198485ull))^(uint64_t)(k>>61))*0x9E3779B97F4A7C15ull>>20&h->m;while(h->t[i]){if(h->t[i]==k)return 0;i=(i+1)&h->m;}h->t[i]=k;h->q[h->n++]=*a;return 1;}
static int has(Set*h,const St*a){K k=key(a);uint64_t i=((uint64_t)(k*((K)11400714819323198485ull))^(uint64_t)(k>>61))*0x9E3779B97F4A7C15ull>>20&h->m;while(h->t[i]){if(h->t[i]==k)return 1;i=(i+1)&h->m;}return 0;}
static Set mk(int b){Set h;h.m=(1ull<<b)-1;h.t=calloc(1ull<<b,16);h.cap=(1ull<<b)*3/4;h.q=malloc(h.cap*sizeof(St));h.n=0;return h;}
static void clear(Set*h){for(uint64_t x=0;x<h->n;x++){K k=key(&h->q[x]);uint64_t i=((uint64_t)(k*((K)11400714819323198485ull))^(uint64_t)(k>>61))*0x9E3779B97F4A7C15ull>>20&h->m;while(h->t[i]&&h->t[i]!=k)i=(i+1)&h->m;h->t[i]=0;}memset(h->t,0,(h->m+1)*16);h->n=0;}
static void hit(St*a,int i,int j,int back){int s=a->s[i]^(back?C[a->g[i]][a->g[i]]:0);a->s[j]^=s^C[a->g[j]][a->g[i]];a->g[j]^=a->g[i];}
static void tables(int U,int chi){int R[8]={1,2,4,8,16,32,64,128},co[256];if(U){R[0]=14;R[1]=13;R[2]=11;R[3]=7;}for(int x=0;x<256;x++)for(int y=0;y<256;y++){int t=0;for(int i=0;i<8;i++)if(x>>i&1)t^=par(J[i]&y);B[x][y]=t;}
 for(int m=0;m<256;m++){int g=0;for(int i=0;i<8;i++)if(m>>i&1)g^=R[i];co[g]=m;}for(int x=0;x<256;x++)for(int y=0;y<256;y++){int t=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(co[x]>>i&1&&co[y]>>j&1)t^=i>j?B[R[i]][R[j]]:i==j?chi:0;C[x][y]=t;}}
int main(void){char tag[4];int chi,old=-1;Set F=mk(22),G=mk(22);while(scanf("%3s %d %d %d",tag,&chi,&mode,&n)==4){int h=(tag[0]=='U')*2+chi;if(h!=old){tables(tag[0]=='U',chi);old=h;}St g;memset(&g,0,sizeof g);for(int i=0;i<n;i++){int x;if(scanf("%d",&x)!=1)return 1;g.g[i]=x;}int k;if(scanf("%d",&k)!=1)return 1;St e=g;while(k--){int i,j;if(scanf("%d %d",&i,&j)!=2)return 1;if(!B[e.g[i]][e.g[j]]){printf("not legal\n");return 1;}hit(&e,i,j,0);}
 clear(&F);clear(&G);put(&F,&e);put(&G,&g);int ans=-1;if(has(&G,&e))ans=0;uint64_t f0=0,g0=0;
 for(int d=1;d<=8&&ans<0;d++){int fw=F.n-f0<=G.n-g0;Set*X=fw?&F:&G,*Y=fw?&G:&F;uint64_t lo=fw?f0:g0,hi=X->n;
  for(uint64_t q=lo;q<hi&&ans<0;q++)for(int i=0;i<n&&ans<0;i++)for(int j=0;j<n;j++)if(i!=j&&B[X->q[q].g[i]][X->q[q].g[j]]){St a=X->q[q];hit(&a,i,j,!fw);if(X->n>=X->cap){ans=-2;break;}if(put(X,&a)&&has(Y,&a)){ans=d;break;}}
  if(fw)f0=hi;else g0=hi;}
 printf("%d\n",ans);}return 0;}
