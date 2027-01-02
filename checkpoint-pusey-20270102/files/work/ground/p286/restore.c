/* shortest way back, by legal hits only (x_j becomes x_j times x_i, if i and j are other), from the end of a route to the installed bank.
   args: tag chi mode g0..g8 (installed grades), then hits as pairs i j. mode 0: every signed word back; mode 1: grades back and the one fact back */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 K; static const int J[8]={22,41,73,134,97,146,148,104}; static uint8_t B[256][256],C[256][256]; static int par(int x){return __builtin_popcount(x)&1;}
typedef struct{uint8_t g[9],s[9];}St; static int mode;
static int fact(const St*a){int base[9][2]={{0}},rel=0;for(int i=0;i<9&&!rel;i++){int x=a->g[i],m=1<<i;while(x){int t=32-__builtin_clz(x);if(base[t][0]){x^=base[t][0];m^=base[t][1];}else{base[t][0]=x;base[t][1]=m;break;}}if(!x)rel=m;}int s=0,g=0;for(int i=0;i<9;i++)if(rel>>i&1){s^=a->s[i]^C[g][a->g[i]];g^=a->g[i];}return s;}
static K key(const St*a){K k=0;for(int i=0;i<9;i++)k=k<<8|a->g[i];if(mode==0)for(int i=0;i<9;i++)k=k<<1|a->s[i];else k=k<<1|fact(a);return k+1;}
typedef struct{K*t;uint64_t m,n;St*q;uint64_t cap;}Set;
static int put(Set*h,const St*a){K k=key(a);uint64_t i=((uint64_t)(k*((K)11400714819323198485ull))^(uint64_t)(k>>61))*0x9E3779B97F4A7C15ull>>20&h->m;while(h->t[i]){if(h->t[i]==k)return 0;i=(i+1)&h->m;}h->t[i]=k;h->q[h->n++]=*a;return 1;}
static int has(Set*h,const St*a){K k=key(a);uint64_t i=((uint64_t)(k*((K)11400714819323198485ull))^(uint64_t)(k>>61))*0x9E3779B97F4A7C15ull>>20&h->m;while(h->t[i]){if(h->t[i]==k)return 1;i=(i+1)&h->m;}return 0;}
static Set mk(int b){Set h;h.m=(1ull<<b)-1;h.t=calloc(1ull<<b,16);h.cap=(1ull<<b)*3/4;h.q=malloc(h.cap*sizeof(St));h.n=0;return h;}
static void hit(St*a,int i,int j,int back){int s=a->s[i]^(back?C[a->g[i]][a->g[i]]:0);a->s[j]^=s^C[a->g[j]][a->g[i]];a->g[j]^=a->g[i];}
int main(int c,char**v){int U=v[1][0]=='U',chi=atoi(v[2]);mode=atoi(v[3]);for(int x=0;x<256;x++)for(int y=0;y<256;y++){int t=0;for(int i=0;i<8;i++)if(x>>i&1)t^=par(J[i]&y);B[x][y]=t;}
 int R[8]={1,2,4,8,16,32,64,128};if(U){R[0]=14;R[1]=13;R[2]=11;R[3]=7;}int co[256];for(int m=0;m<256;m++){int g=0;for(int i=0;i<8;i++)if(m>>i&1)g^=R[i];co[g]=m;}
 for(int x=0;x<256;x++)for(int y=0;y<256;y++){int t=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(co[x]>>i&1&&co[y]>>j&1)t^=i>j?B[R[i]][R[j]]:i==j?chi:0;C[x][y]=t;}
 St g;for(int i=0;i<9;i++){g.g[i]=atoi(v[4+i]);g.s[i]=0;}St e=g;for(int a=13;a+1<c;a+=2)hit(&e,atoi(v[a]),atoi(v[a+1]),0);
 Set F=mk(24),G=mk(24);put(&F,&e);put(&G,&g);if(has(&G,&e)){printf("0\n");return 0;}uint64_t f0=0,g0=0;
 for(int d=1;d<=9;d++){int fw=F.n-f0<=G.n-g0;Set*X=fw?&F:&G,*Y=fw?&G:&F;uint64_t lo=fw?f0:g0,hi=X->n;int found=0;
  for(uint64_t q=lo;q<hi&&!found;q++)for(int i=0;i<9&&!found;i++)for(int j=0;j<9;j++)if(i!=j&&B[X->q[q].g[i]][X->q[q].g[j]]){St a=X->q[q];hit(&a,i,j,!fw);if(X->n>=X->cap){printf("full at %d\n",d);return 1;}if(put(X,&a)&&has(Y,&a)){found=1;break;}}
  if(found){printf("%d\n",d);return 0;}if(fw)f0=hi;else g0=hi;}
 printf("more than 9\n");}
