// Independent rebuild (C, hash-consed things). One pair unless said. Meanings: 1=x, 2=y, 3=x+y; B(a,b)=1 iff a!=b (both nonzero).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAXN 4000000
typedef struct {int a,b,m,dep,on;} Th;
static Th T[MAXN]; static int nT; static int *H; static int HS=1<<23;
static int L[MAXN]; static int nL; static int W; static int cnt[4];
static void reset(){nT=0; memset(H,-1,sizeof(int)*HS); T[nT++]=(Th){-1,-1,1,0,1}; T[nT++]=(Th){-1,-1,2,0,1}; nL=0; L[nL++]=0; L[nL++]=1; W=3; memset(cnt,0,sizeof cnt); cnt[1]=cnt[2]=1;}
static int mk(int a,int b){unsigned long h=((unsigned long)a*1000003ul+b)*11400714819323198485ul>>41; h&=HS-1; while(H[h]>=0){int t=H[h]; if(T[t].a==a&&T[t].b==b) return t; h=(h+1)&(HS-1);} H[h]=nT; int d=T[a].dep>T[b].dep?T[a].dep:T[b].dep; T[nT]=(Th){a,b,T[a].m^T[b].m,d+1,0}; return nT++;}
static int act(int a,int b){ if(T[a].m==T[b].m) return 0; int t=mk(a,b); if(T[t].on) return 0; T[t].on=1; L[nL++]=t; W^=T[t].m; cnt[T[t].m]++; return 1;}
static int upto(int d){int c=0; for(int i=0;i<nL;i++) c+=T[L[i]].dep<=d; return c;}
// ways to ask: 0 = as the note (told whether u means x); 1 = blind: both start things act, the law sorts out
// news p: 1,2,3 = B(p,whole); 4 = odd number of things; 5 = whole is zero; 0 = nothing
static int news(int p){ if(p==0) return 0; if(p<=3){ return W!=0 && W!=p; } if(p==4) return nL&1; return W==0; }
static void run(int ask,int p,long N,int sched,char*name){ reset(); int hand=0,pl=0,q=-1; long told=0; long next=0,gap=1;
  for(long n=0;n<N;n++){ if(pl>=nL){printf("%s: fell off the end at tick %ld\n",name,n);return;}
    if(sched){ if(n<next) continue; gap++; next=n+gap; }
    told++; int b=news(p),u=L[pl];
    if(q<0){ q=b; if(ask==0) act(T[u].m==1?1:0,u); else {act(0,u);act(1,u);} }
    else if(q==b){ q=-1; act(hand,u); act(u,hand); pl++; } else { q=-1; hand=u; pl=0; } }
  printf("%-58s ticks %8ld told %7ld list %7d depth<=2: %d/12 depth<=3: %d/92\n",name,N,told,nL,upto(2),upto(3)); }
int main(){ H=malloc(sizeof(int)*HS);
 run(0,1,2000,0,"note's machine, x with the whole"); run(0,0,2000,0,"note's machine, told nothing"); run(0,0,200000,0,"note's machine, told nothing");
 run(0,2,20000,0,"same machine, y with the whole (ask unchanged)"); run(0,3,20000,0,"same machine, x+y with the whole (ask unchanged)");
 run(1,1,2000,0,"BLIND, x with the whole"); run(1,1,20000,0,"BLIND, x with the whole"); run(1,2,20000,0,"BLIND, y with the whole"); run(1,3,20000,0,"BLIND, x+y with the whole");
 run(1,4,20000,0,"BLIND, odd or even number of things"); run(1,5,20000,0,"BLIND, is the whole zero?"); run(0,5,20000,0,"note's ask, is the whole zero?");
 run(1,0,20000,0,"BLIND, told nothing");
 run(1,1,3000000,1,"BLIND, x with the whole, told ever more rarely"); return 0; }
