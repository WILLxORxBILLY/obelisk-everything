#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static const int WX[6]={1,1,0,-1,-1,0},WY[6]={0,1,1,0,-1,-1};
#define N 16
static int X[N],Y[N],nx[N],pv[N],h[N],T;
static inline int sq(int a,int b){return a*a-a*b+b*b;}
static inline int dt(int a,int b,int c,int d){return 2*(a*c+b*d)-(a*d+b*c);}
static int VAR;
static void swapnext(int i,int j){int a=nx[i],b=nx[j];nx[i]=b;nx[j]=a;pv[b]=i;pv[a]=j;}
static int turns(void){ int P[64][3],np=0,c[N]={0};
  for(int i=0;i<N;i++){ if(h[i]!=(T&1))continue; int alone=1; for(int k=0;k<N;k++) if(k!=i&&h[k]==h[i]&&X[k]==X[i]&&Y[k]==Y[i])alone=0; if(!alone)continue;
    for(int r=0;r<3;r++){ int j=-1,m=0; for(int k=0;k<N;k++) if(k!=i&&h[k]==h[i]&&X[k]==X[i]+WX[r]&&Y[k]==Y[i]+WY[r]){j=k;m++;} if(m!=1)continue;
      int a=dt(X[nx[i]]-X[i],Y[nx[i]]-Y[i],WX[r],WY[r]),b=dt(X[pv[i]]-X[i],Y[pv[i]]-Y[i],WX[r],WY[r]),e=dt(X[nx[j]]-X[j],Y[nx[j]]-Y[j],WX[r],WY[r]),f=dt(X[pv[j]]-X[j],Y[pv[j]]-Y[j],WX[r],WY[r]);
      if(a==b&&e==f&&a==-e&&(a==1||a==-1)&&np<64){P[np][0]=i;P[np][1]=j;P[np][2]=a==1?r:r+3;np++;c[i]++;c[j]++;} } }
  int d=0; for(int k=0;k<np;k++){int i=P[k][0],j=P[k][1],r=P[k][2]; if(c[i]!=1||c[j]!=1)continue; X[i]+=WX[r];Y[i]+=WY[r];X[j]-=WX[r];Y[j]-=WY[r]; d++; if(VAR==2)swapnext(i,j);} return d;}
static int relink(void){int d=0,done[N]={0};for(int i=0;i<N;i++){if(h[i]!=(T&1)||done[i])continue;int j=-1,m=0;for(int k=0;k<N;k++)if(k!=i&&h[k]==h[i]&&X[k]==X[i]&&Y[k]==Y[i]){j=k;m++;}if(m==1&&!done[j]){done[i]=done[j]=1;swapnext(i,j);d++;}}return d;}
static void beat(void){int x[N],y[N];memcpy(x,X,sizeof x);memcpy(y,Y,sizeof y);for(int i=0;i<N;i++)if(h[i]==(T&1)){x[i]=X[pv[i]]+X[nx[i]]-X[i];y[i]=Y[pv[i]]+Y[nx[i]]-Y[i];}memcpy(X,x,sizeof x);memcpy(Y,y,sizeof y);T++;}
static void put(int k,int m,const int*A,const int*B,int x,int y){for(int i=0;i<2*m;i++){X[k+i]=x;Y[k+i]=y;int w=i%2?B[i/2]:A[i/2];x+=WX[w];y+=WY[w];nx[k+i]=k+(i+1)%(2*m);pv[k+i]=k+(i+2*m-1)%(2*m);h[k+i]=i%2;}}
static int L6[64][3],n6,L10[256][5],n10,M10[256][5],m10;
int main(int c,char**v){VAR=atoi(v[1]);int part=atoi(v[2]),parts=atoi(v[3]);
  for(int k=0;k<216;k++){int d[3]={k%6,k/6%6,k/36};int x=0,y=0;for(int i=0;i<3;i++){x+=WX[d[i]];y+=WY[d[i]];}if(!x&&!y)memcpy(L6[n6++],d,sizeof d);}
  for(int k=0;k<7776;k++){int d[5],z=k,x=0,y=0;for(int i=0;i<5;i++){d[i]=z%6;z/=6;x+=WX[d[i]];y+=WY[d[i]];}if(x==4&&y==0)memcpy(L10[n10++],d,sizeof d);if(x==-4&&y==0)memcpy(M10[m10++],d,sizeof d);}
  long runs=0,hit=0,want=0,same=0,go=0,ex=0; int q=0;
  for(int a=0;a<n6;a++)for(int b=0;b<n6;b++)for(int e=0;e<m10;e++)for(int f=0;f<n10;f++){ if((q++)%parts!=part)continue;
    for(int sg=0;sg<2;sg++)for(int ox=-3;ox<=3;ox++)for(int oy=-3;oy<=3;oy++){ if(sq(ox,oy)>9)continue; T=0; put(0,3,L6[a],L6[b],0,0);
      /* the one that goes: moved by P in 10 beats; start it 20 beats before */ 
      if(sg==0)put(6,5,M10[e],L10[f],0,0);else put(6,5,L10[f],M10[e],0,0);
      int px=0,py=0;for(int i=6;i<16;i++)if(h[i]==0){px+=X[pv[i]]+X[nx[i]]-2*X[i];py+=Y[pv[i]]+Y[nx[i]]-2*Y[i];} for(int i=6;i<16;i++){X[i]+=ox-2*px;Y[i]+=oy-2*py;}
      int ac=0,tu=0; for(int t=0;t<56;t++){int u=turns();tu+=u;ac+=u;beat();if(VAR==1)ac+=relink();}
      runs++; if(!ac)continue; hit++; int seen[N]={0},w=0,s6=0,g6=0; for(int i=0;i<N;i++)if(!seen[i]){int l=0,x=0,y=0,k=i;while(!seen[k]){seen[k]=1;l++;if(h[k]==(T&1)){x+=X[pv[k]]+X[nx[k]]-2*X[k];y+=Y[pv[k]]+Y[nx[k]]-2*Y[k];}k=nx[k];}int p=sq(x,y);if(l*l-p==36){if(p==0)s6++;else{g6++; if(l==8)w++;}}}
      if(w==2)want++; if(s6)same++; if(g6-1>0||(g6==1&&!s6)){go++; if(ex++<1&&part==0)printf("e.g. still %d%d%d %d%d%d one that goes %d%d%d%d%d at %d %d: 8-links of M 6: %d\n",L6[a][0],L6[a][1],L6[a][2],L6[b][0],L6[b][1],L6[b][2],L10[f][0],L10[f][1],L10[f][2],L10[f][3],L10[f][4],ox,oy,w);} } }
  printf("%d %ld %ld %ld %ld %ld\n",VAR,runs,hit,want,same,go);}
