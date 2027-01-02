#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#define N 48
static int WX[6]={1,1,0,-1,-1,0},WY[6]={0,1,1,0,-1,-1}; static unsigned char m[N][N];
static uint64_t R=88172645463325252ull; static uint32_t rn(void){R^=R<<13;R^=R>>7;R^=R<<17;return R>>20;}
#define M(x,y) m[((x)%N+N)%N][((y)%N+N)%N]
static int oth(int a,int b){return a&&b&&a!=b;}
static int count(void){int c=0;for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int i=0;i<3;i++)c+=oth(m[x][y],M(x+WX[i],y+WY[i]));return c;}
static int step(int fr){int x=rn()%N,y=rn()%N,j=rn()%3,p=x+WX[j],q=y+WY[j],a=m[x][y],b=M(p,q);if(a==b)return 0;int d=0;
 if(!fr){for(int i=0;i<6;i++){if(i!=j){int z=M(x+WX[i],y+WY[i]);d+=oth(b,z)-oth(a,z);} if(i!=j+3){int z=M(p+WX[i],q+WY[i]);d+=oth(a,z)-oth(b,z);}} if(d)return 0;}
 m[x][y]=b;M(p,q)=a;return 1;}
static int big(int*ng,int*n2){static int st[N*N][2];static char s[N][N];memset(s,0,sizeof s);int B=0;*ng=0;*n2=0;for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(m[x][y]&&!s[x][y]){int k=0,n=0;st[k][0]=x;st[k++][1]=y;s[x][y]=1;while(k){k--;int a=st[k][0],b=st[k][1];n++;for(int i=0;i<6;i++){int p=((a+WX[i])%N+N)%N,q=((b+WY[i])%N+N)%N;if(m[p][q]&&!s[p][q]){s[p][q]=1;st[k][0]=p;st[k++][1]=q;}}}(*ng)++;if(n>B){*n2=B;B=n;}else if(n>*n2)*n2=n;}return B;}
static int sq(int a,int b){return a*a-a*b+b*b;}
int main(int c,char**v){int mode=atoi(v[1]);double g=atof(v[2]);int fr=atoi(v[3]);R+=atoi(v[4])*7919ull;for(int i=0;i<100;i++)rn();memset(m,0,sizeof m);int n=0;
 if(mode==0){for(int x=-7;x<8;x++)for(int y=-7;y<8;y++)if(sq(x,y)<=36)M(24+x,24+y)=1+((x+y)%3+3)%3;}
 if(mode==1){for(int x=0;x<N;x+=4)for(int y=0;y<N;y+=4){m[x][y]=1;m[x+1][y]=2;m[x+1][y+1]=3;}}
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(!m[x][y]&&(rn()%1000000)<g*1e6)m[x][y]=1+rn()%3;
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)n+=m[x][y]>0; int c0=count();printf("mode %d gas %.2f free %d: things %d count %d ",mode,g,fr,n,c0);
 for(int t=0;t<=5;t++){int a,b,B=big(&a,&b);printf("| %d (%d) %d groups ",B,b,a);if(t<5){long T=(long)N*N*3*(t==0?100:t==1?900:t==2?9000:20000);for(long k=0;k<T;k++)step(fr);}} printf("| count %d\n",count());}
