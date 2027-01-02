#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
/* law bits: 1 links turn others; 2 links turn also what goes along them; 4 act at a place (step 230) first; 8 order of rows turns round from beat to beat */
static const int WX[6]={1,1,0,-1,-1,0},WY[6]={0,1,1,0,-1,-1};
typedef struct{int x,y,i;}P;
static uint64_t R; static uint32_t rn(void){R^=R<<13;R^=R>>7;R^=R<<17;return R>>16;}
static int sq(int a,int b){return a*a-a*b+b*b;}
static int LAW,SG[3][6],T[3][6];
static void place(P*s,int n){ char d[64]={0};
  for(int a=0;a<n;a++){ if(d[a])continue; int m=0,g[8],k=0; for(int b=a;b<n;b++) if(s[b].x==s[a].x&&s[b].y==s[a].y){d[b]=1;g[k++]=b;m|=1<<s[b].i;}
    int o=-1,c=0,f=-1,fc=0; for(int i=0;i<3;i++){int z=((m>>i)&1)+((m>>(i+3))&1); if(z==1){o=i;c++;} if(z==2){f=i;fc++;}}
    if(c!=1||fc!=1)continue; int e=3-o-f; for(int q=0;q<k;q++) if(s[g[q]].i%3==f) s[g[q]].i=e+(s[g[q]].i>=3?3:0); }}
static void beat(P*s,int n,int t){
  if(LAW&4)place(s,n);
  int pm[3]={0,1,2}; if(LAW&16){for(int a=2;a>0;a--){int b=rn()%(a+1),q=pm[a];pm[a]=pm[b];pm[b]=q;}}
  for(int r=0;r<3;r++){int j=(LAW&8)?(r+t)%3:pm[r]; int fl=(LAW&16)?rn()&1:0; for(int pq=0;pq<2;pq++){ int par=pq^fl; int bx[64],by[64]; char d[64]={0};
    for(int a=0;a<n;a++){int c=j==2?s[a].y:s[a].x; if(((c%2)+2)%2==par){bx[a]=s[a].x;by[a]=s[a].y;}else{bx[a]=s[a].x-WX[j];by[a]=s[a].y-WY[j];}}
    for(int a=0;a<n;a++){ if(d[a])continue; int S=0,g[64],k=0; for(int b=a;b<n;b++) if(bx[b]==bx[a]&&by[b]==by[a]){d[b]=1;g[k++]=b;S+=SG[j][s[b].i];} if(S==0) for(int q=0;q<k;q++) s[g[q]].i=T[j][s[g[q]].i]; }}}
  for(int a=0;a<n;a++){s[a].x+=WX[s[a].i];s[a].y+=WY[s[a].i];}}
int main(int c,char**v){ LAW=atoi(v[1]); int n=atoi(v[2]),N=atoi(v[3]),B=atoi(v[4]),rad=atoi(v[6]); R=88172645463325252ull*(2*atoll(v[5])+1);
  for(int j=0;j<3;j++)for(int i=0;i<6;i++){int k=(i-j+6)%6; SG[j][i]=k==1||k==5?1:k==2||k==4?-1:0; int q=k==1?2:k==2?1:k==5?4:k==4?5:k; if((LAW&2)&&(k==0||k==3)){SG[j][i]=k==0?2:-2;q=k==0?3:0;} T[j][i]=(j+q)%6;}
  static long hist[65][2001]; 
  for(int h=0;h<N;h++){ P s[64]; int m=0; while(m<n){int x=(int)(rn()%(2*rad+1))-rad,y=(int)(rn()%(2*rad+1))-rad,i=rn()%6; if(sq(x,y)>rad*rad)continue; int ok=1; for(int a=0;a<m;a++) if(s[a].x==x&&s[a].y==y&&s[a].i==i)ok=0; if(ok){s[m].x=x;s[m].y=y;s[m].i=i;m++;}}
    P s0[64]; memcpy(s0,s,sizeof s); for(int t=0;t<B;t++)beat(s,n,t);
    int g[64]; for(int a=0;a<n;a++)g[a]=a; for(int a=0;a<n;a++)for(int b=0;b<a;b++) if(sq(s[a].x-s[b].x,s[a].y-s[b].y)<=9){int p=g[a],q=g[b]; if(p!=q)for(int z=0;z<n;z++)if(g[z]==p)g[z]=q;}
    for(int a=0;a<n;a++){ int k=0,X=0,Y=0,mix=0,f=-1; P q[64]; for(int b=0;b<n;b++)if(g[b]==a){q[k++]=s[b];X+=WX[s[b].i];Y+=WY[s[b].i]; if(f<0)f=s[b].i; else if(f!=s[b].i)mix=1;} if(k<2||!mix)continue;
      double sp=sqrt(sq(X,Y))/k; if(sp<0.8){ /* does it hold by itself? */ P z[64]; memcpy(z,q,sizeof(P)*k); int w=0; for(int t=B;t<B+600;t++)beat(z,k,t); for(int x=0;x<k;x++)for(int y=0;y<x;y++){int dd=sq(z[x].x-z[y].x,z[x].y-z[y].y); if(dd>w)w=dd;} if(w>100)continue; if(hist[k][(int)(sp*1000+.5)]==0){ printf("E %d %.3f",k,sp); for(int x=0;x<k;x++)printf(" %d,%d,%d",q[x].x-q[0].x,q[x].y-q[0].y,q[x].i); printf(" | parity %d %d t%d\n",((q[0].x%2)+2)%2,((q[0].y%2)+2)%2,B%3);} }
      hist[k][(int)(sp*1000+.5)]++; } }
  for(int k=2;k<=n;k++)for(int z=0;z<=2000;z++)if(hist[k][z])printf("H %d %.3f %ld\n",k,z/1000.,hist[k][z]); }
