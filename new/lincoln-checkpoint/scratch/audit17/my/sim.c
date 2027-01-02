// Written from One.lean (stepK, code, dec, ent, wr, whoA, whoB, machine, act, tick), not from one.py.
// usage: sim TICKS [dump TICKS file] ; env START=<counter bits, first digit first> starts from the list "end-of-pass" state: X Y then symbols (counter copy, work copy, end) in mode red/inc by nx.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8; typedef unsigned int u32; typedef unsigned long long u64;
// meanings: pair of bits (first=x, second=y) coded as first*2+second ; xx=2, yy=1, zz=3
static int B2(int p,int q){return (((p>>1)&(q&1))^((p&1)&(q>>1)))&1;}
// things
#define MAXT 60000000
static u32 *U,*V; static u8 *Mn,*Dp; static u32 nt=2;
#define HS (1u<<27)
static u32 *H;
static u32 made(u32 u,u32 v){ u64 k=((u64)u<<32|v)*0x9E3779B97F4A7C15ull; u32 h=(k>>32)&(HS-1);
  while(H[h]){u32 t=H[h]; if(U[t]==u&&V[t]==v) return t; h=(h+1)&(HS-1);} 
  if(nt>=MAXT){fprintf(stderr,"too many things\n");exit(1);}
  H[h]=nt;U[nt]=u;V[nt]=v;Mn[nt]=Mn[u]^Mn[v];int d=Dp[u]>Dp[v]?Dp[u]:Dp[v];Dp[nt]=d<250?d+1:d;return nt++;}
// symbols K: type C,W,P,E with value
enum{KC,KW,KP,KE}; typedef struct{u8 t,v;}K;
enum{VD,VP}; typedef struct{u8 t,v;}Val;
static int ch(Val a){return a.t==VD?(a.v?1:2):a.v;} static int dg(Val a){return a.t==VD?a.v:0;}
enum{INC,RED}; enum{P0,P1,P2,P3};
typedef struct{u8 mode,carry,ph; Val a; u8 o; u8 n;}St; // n: 0 z,1 o,2 m
static int up(int n){return n==0?1:2;}
static void nx(St*s,int n){ if(n==2){s->mode=RED;s->ph=P0;} else {s->mode=INC;s->carry=1;} s->n=0;}
typedef struct{K out[3];int no;int has;Val ma,mb;int take;}Res;
static void join(St*s,Val b,Res*r){ Val a=s->a;int o=s->o; if(!o&&B2(ch(a),ch(b))){r->out[0]=(K){KP,ch(a)^ch(b)};r->no=1;r->has=1;r->ma=a;r->mb=b;} else {r->out[0]=(K){KW,dg(a)};r->no=1;} s->ph=P3;s->n=up(s->n);}
static void stepK(St*s,K k,Res*r){ memset(r,0,sizeof*r);
 if(s->mode==INC){
  if(k.t==KE){ if(s->carry){int n=up(s->n);nx(s,n);r->out[0]=(K){KC,0};r->out[1]=(K){KW,0};r->out[2]=(K){KE,0};r->no=3;} else {int n=s->n;nx(s,n);r->out[0]=(K){KE,0};r->no=1;} return;}
  if(k.t==KC){int d=k.v^s->carry; s->carry=k.v&&s->carry; s->n=up(s->n); r->out[0]=(K){KC,d}; r->out[1]=(K){KW,d}; r->no=2; return;}
  return; }
 if(k.t==KE){int n=s->n;nx(s,n);r->out[0]=(K){KE,0};r->no=1;return;}
 if(k.t==KC){r->out[0]=k;r->no=1;return;}
 switch(s->ph){
  case P0: s->ph=P1; if(k.t==KW) s->a=(Val){VD,k.v}; else {s->a=(Val){VP,k.v}; r->take=1;} return;
  case P1: s->ph=P2; s->o=k.t==KW?k.v:1; return;
  case P2: join(s,k.t==KW?(Val){VD,k.v}:(Val){VP,k.v},r); return;
  case P3: s->ph=P0; s->n=up(s->n); r->out[0]=(K){KW,k.t==KW?k.v:0}; r->no=1; return; } }
static void code(K k,int*a,int*b){ switch(k.t){case KC:*a=2;*b=k.v?1:2;return;case KW:*a=1;*b=k.v?1:2;return;case KE:*a=3;*b=2;return;
  default: if(k.v==2){*a=2;*b=3;} else if(k.v==1){*a=1;*b=3;} else if(k.v==3){*a=3;*b=3;} else {*a=3;*b=1;} } }
static K dec(int a,int b){ if(a==2&&b==2)return(K){KC,0}; if(a==2&&b==1)return(K){KC,1}; if(a==1&&b==2)return(K){KW,0}; if(a==1&&b==1)return(K){KW,1}; if(a==3&&b==2)return(K){KE,0}; if(a==2)return(K){KP,2}; if(a==1)return(K){KP,1}; if(a==3&&b==3)return(K){KP,3}; return(K){KP,0}; }
// list (a ring big enough; the part before the mark is dropped unless DUMP)
static u32*L; static u64 len=0,place=0; static u64 cap;
static u64 stopped=0, maxacts=0, acts, maxlag=0; static u64 *first; 
static u32 hand=0,here;
static u64 tnow;
static int deep_left; 
static void act(int wa,int wb){ // 0 x,1 y,2 held,3 here
  u32 t[4]={0,1,hand,here}; u32 u=t[wa],v=t[wb]; acts++;
  if(!B2(Mn[u],Mn[v])){stopped++;return;}
  u32 w=made(u,v); if(w<200000000&&first[w]==~0ull) first[w]=tnow; L[len%cap]=w; len++; if(len-place>=cap){fprintf(stderr,"ring full\n");exit(1);} }
static void ent(int m){ if(m==2)act(1,3); else if(m==1)act(0,3); else act(0,1);}
static void wr(K k){int a,b;code(k,&a,&b);ent(a);ent(b);act(0,1);}
static int whoA(Val v){return v.t==VD?(v.v?1:0):2;} static int whoB(Val v){return v.t==VD?(v.v?1:0):3;}
static char*nm(u32 t,char*p){ if(t<2){*p++=t?'y':'x';*p=0;return p;} *p++='[';p=nm(U[t],p);*p++=',';p=nm(V[t],p);*p++=']';*p=0;return p;}
int main(int c,char**v){ u64 N=strtoull(v[1],0,10); FILE*df=c>3?fopen(v[3],"w"):0; u64 DN=c>3?strtoull(v[2],0,10):0;
 U=malloc(MAXT*4ull);V=malloc(MAXT*4ull);Mn=malloc(MAXT);Dp=malloc(MAXT);H=calloc(HS,4);first=malloc(MAXT*8ull);memset(first,255,MAXT*8ull);
 cap=1u<<22; L=malloc(cap*4);
 Mn[0]=2;Mn[1]=1;Dp[0]=Dp[1]=0;U[0]=V[0]=U[1]=V[1]=~0u; first[0]=first[1]=0; L[0]=0;L[1]=1;len=2;
 int ctl=0; St st; memset(&st,0,sizeof st); int m1=0; K k2={0,0}; Res r; int has=0,take=0; Val ma={0,0},mb={0,0};
 char*s=getenv("START"); int want=getenv("WANT")?atoi(getenv("WANT")):3; int skip=0;
 if(s){ // spelled by hand: counter copy c d, work w d, end e, with the meanings of `code`; mode by nx of the number of work digits
   here=made(0,1); skip=1; int n=strlen(s); for(int i=0;i<n;i++)wr((K){KC,s[i]=='1'}); for(int i=0;i<n;i++)wr((K){KW,s[i]=='1'}); wr((K){KE,0}); place=2; ctl=3; nx(&st,n>=2?2:n); }
 // what is wanted: all allowed things of depth <= want (counted by first[])
 u64 seen=0;(void)seen;(void)skip;
 u64 t; u64 dcount[8]={0}; u64 need=0; if(want==3)need=92; if(want==4)need=0; u32 checked=0; u64 total=0;
 for(t=0;t<N;t++){ if(df&&t==DN){char*b=malloc(1<<16); for(u64 i=0;i<len;i++){nm(L[i],b);fprintf(df,"%s\n",b);} fclose(df);df=0; printf("dump at %llu: place %llu list %llu\n",(unsigned long long)t,(unsigned long long)place,(unsigned long long)len);}
  if(place>=len){printf("STUCK at tick %llu\n",(unsigned long long)t);break;}
  here=L[place%cap]; int m=Mn[here]; tnow=t; acts=0; int tk=0;
  switch(ctl){ case 0: act(0,1);ctl=1;break; case 1: ctl=2;break; case 2: st.mode=INC;st.carry=1;st.n=0; wr((K){KE,0}); ctl=3;break;
   case 3: m1=m;ctl=4;break; case 4: k2=dec(m1,m);ctl=5;break;
   case 5: stepK(&st,k2,&r); for(int i=0;i<r.no;i++)wr(r.out[i]); if(k2.t==KP){has=r.has;ma=r.ma;mb=r.mb;take=r.take;ctl=6;} else { if(r.has)act(whoA(r.ma),whoB(r.mb)); ctl=3;} break;
   case 6: if(has)act(whoA(ma),whoB(mb)); tk=take; ctl=3; break; }
  if(tk)hand=here; place++; if(acts>maxacts)maxacts=acts; if(len-place>maxlag)maxlag=len-place;
  while(checked<nt){ if(Dp[checked]<8){dcount[Dp[checked]]++; if(Dp[checked]<=want){total++; if(need&&total==need){printf("all %llu things of depth <= %d made; last at tick %llu\n",(unsigned long long)need,want,(unsigned long long)t); if(getenv("STOP")){t++;goto end;}}}} checked++; }
 }
 end: printf("ticks %llu place %llu list %llu different things %u | acts stopped by the law %llu | most acts in a tick %llu | greatest distance mark to end %llu\n",(unsigned long long)t,(unsigned long long)place,(unsigned long long)len,nt,(unsigned long long)stopped,(unsigned long long)maxacts,(unsigned long long)maxlag);
 for(int d=0;d<8;d++)printf("depth %d: %llu different things made\n",d,(unsigned long long)dcount[d]);
 char*w=getenv("LOOK"); if(w){char*b=malloc(1<<20); for(u32 i=0;i<nt;i++){ if(Dp[i]>12)continue; nm(i,b); if(!strcmp(b,w))printf("%s first at tick %llu\n",w,(unsigned long long)first[i]);}}
 return 0;}
