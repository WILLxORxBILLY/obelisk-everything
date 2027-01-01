// Exact search of all ordered live-turn programs and all common-cut probes.
#include <iostream>
#include <array>
#include <algorithm>
#include <string>
#include <bit>
#include <cassert>
using namespace std;
struct V{int a,b,c,d;};
int enc(V x){return x.a*27+x.b*9+x.c*3+x.d;}
V dec(int v){int c[4];for(int i=3;i>=0;--i){c[i]=(v+40)%3-1;v=(v-c[i])/3;}return {c[0],c[1],c[2],c[3]};}
V root(V x){return {-x.c-x.d,-x.c+x.d,x.a+x.b,x.a-x.b};}
int det(V x){return x.a*(x.c-x.d)-x.b*(x.c+x.d);}
using Mask=unsigned char;using Mat=array<array<Mask,8>,8>;
int s=enc({1,0,1,-1}),d=enc({1,0,0,1});
int vv[256],mate[41],mate2[41],nonreal[41],nextCS[41],next2CS[41];
int pairid[41][41],dep[41][41][41];
long long countat[9]={};
string prefix;
int maxlen=4;
char pathi[16];
int best[8]={};
void hit(int k,int n,int a,int b=0,int c=0){
 if(best[k]<=n)return;
 best[k]=n;cout<<prefix<<" "<<k<<" "<<n<<" ";
 for(int i=0;i<n;i++)cout<<int(pathi[i])/8<<int(pathi[i])%8<<".";
 cout<<" "<<a<<" "<<b<<" "<<c<<endl;
}
void test(const Mat&M,int n){
 int p[41]={},u[28],j=0;
 ++countat[n];
 for(int a=0;a<8;a++)for(int b=a+1;b<8;b++){
  int v=vv[M[a][b]],w=abs(v);
  if(v&&!p[w]){p[w]=(v>0?1:-1)*(10*a+b);u[j++]=w;}
 }
 if(best[6]>n||best[7]>n){
  for(int i=0;i<j;i++)for(int l=0;l<i;l++){
   int a=u[i],b=u[l];
   if(pairid[a][b])hit(6,n,p[a],p[b]);
   if(best[7]>n)for(int k=0;k<l;k++)
    if(dep[a][b][u[k]])hit(7,n,p[a],p[b],p[u[k]]);
  }
 }
 if(p[s]){
  hit(0,n,p[s]);
  if(best[1]>n)for(int i=0;i<j;i++){
   int a=u[i],b=nextCS[a],c=next2CS[a];
   if(b&&p[abs(b)])hit(1,n,p[s],p[a],b<0?-p[-b]:p[b]);
   if(c&&p[abs(c)])hit(1,n,p[s],-p[a],c<0?-p[-c]:p[c]);
  }
 }
 if(p[d]){
  hit(2,n,p[d]);
  if(p[abs(mate[d])])hit(3,n,p[d],mate[d]<0?-p[-mate[d]]:p[mate[d]]);
 }
 if(best[4]>n||best[5]>n)for(int i=0;i<j;i++){
  int a=u[i];
  if(nonreal[a]){
   hit(4,n,p[a]);
   int b=mate[a];if(b&&p[abs(b)])hit(5,n,p[a],b<0?-p[-b]:p[b]);
  }
 }
}
int acts[56],na=0;
void rec(const Mat&M,int n){
 if(n==maxlen){test(M,n);return;}
 for(int k=0;k<na;k++){
  int a=acts[k]/8,b=acts[k]%8;
  if(!M[a][b])continue;
  if(n>0&&pathi[n-1]==acts[k])continue;
  Mat N=M;for(int i=0;i<8;i++)if(i!=b)N[i][b]=N[b][i]=M[i][b]^(M[i][a]&M[a][b]);
  pathi[n]=acts[k];rec(N,n+1);
 }
}
int encsmall(V w){return max({abs(w.a),abs(w.b),abs(w.c),abs(w.d)})<=1?enc(w):0;}
int main(){
 for(int i=0;i<256;i++){
  auto x=[i](int k){return (i>>k&1)-(i>>(4+k)&1);};vv[i]=enc({x(0),x(1),x(2),x(3)});
 }
 for(int i=0;i<=40;i++){
  V x=dec(i); assert(enc(x)==i);
  mate[i]=encsmall(root(x));nonreal[i]=det(x);
  nextCS[i]=encsmall({-x.a,-2-x.b,1-x.c,1-x.d});
  next2CS[i]=encsmall({x.a,-2+x.b,1+x.c,1+x.d});
 }
 auto dot=[](V x,V y){return x.a*y.a+x.b*y.b+x.c*y.c+x.d*y.d;};
 auto beta=[](V x,V y){return (-2*x.a+x.b+2*x.c)*(2*y.a+y.b+2*y.d)-(2*x.a+x.b+2*x.d)*(-2*y.a+y.b+2*y.c);};
 for(int i=1;i<=40;i++)for(int j=1;j<=40;j++){
  V x=dec(i),y=dec(j);int xx=dot(x,x),yy=dot(y,y),xy=dot(x,y),ry=dot(root(x),y);
  pairid[i][j]=det(x)!=0 && i!=j && 2*xx*yy==2*xy*xy+ry*ry;
  for(int k=1;k<=40;k++){
   V z=dec(k);int zz=dot(z,z),xz=dot(x,z),yz=dot(y,z);
   int gram=xx*yy*zz+2*xy*yz*xz-zz*xy*xy-xx*yz*yz-yy*xz*xz;
   dep[i][j][k]=gram>0 && !beta(x,y) && !beta(x,z) && !beta(y,z);
  }
 }
 int R[]={22,41,73,134,97,146,148,104};
 auto B=[&](int x,int y){int z=0;for(int i=0;i<8;i++)if(x>>i&1)z^=popcount(unsigned(R[i]&y))&1;return z;};
 for(int mode:{0,1,2})for(int bank=0;bank<2;bank++){
  int h[8]={1,2,4,8,16,32,64,128};if(bank)for(int k=0;k<4;k++)h[k]^=15;
  int P[3]={h[0],h[1],h[0]^h[1]},x[4]={1,0,1,1},y[4]={0,1,1,2};
  Mat M={};
  for(int i=0;i<8;i++){
   int t=i<4?1:2;
   h[2]=P[t*x[i%4]%3]^h[1]^(bank?11:4);
   h[3]=P[t*y[i%4]%3]^h[0]^(bank?7:8);
   for(int a=0;a<8;a++)for(int b=0;b<8;b++)M[a][b]|=B(h[a],h[b])<<i;
  }
  na=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(i!=j&&(mode==0||((j==2||j==3)&&(mode==1||i<4))))acts[na++]=i*8+j;
  prefix=string(1,bank?'U':'E')+to_string(na);
  fill(best,best+8,100);
  for(int i=0;i<9;i++){
   countat[i]=0;maxlen=i;rec(M,0);
   cout<<prefix<<" n "<<i<<" "<<countat[i]<<endl;
   if(*max_element(best,best+8)<=i || (na==56 && i==4) || (na==14 && i==6))break;
  }
 }
}
