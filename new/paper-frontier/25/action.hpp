#pragma once
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
constexpr int cap=4096;
inline int weight(int x){return __builtin_popcount(x);}
inline int low(int x){assert(x);return __builtin_ctz(x);}
inline int parity(int x){return __builtin_parity(x);}
inline int rev(int x){return 31-__builtin_clz(x);}
struct Action{
 int n,M,g[12],rad[12],k;
 explicit Action(const string& s){
  n=s[0]-63;assert(2<=n&&n<=12);M=1<<n;fill(g,g+n,0);
  for(int i=0,l=0;i<n;i++)for(int j=0;j<i;j++,l++)
   if(((s[1+l/6]-63)>>(5-l%6))&1){g[i]|=1<<j;g[j]|=1<<i;}
  int B[12]={},cols[12]={};k=0;
  for(int i=0;i<n;i++){
   int x=g[i],v=1<<i;
   while(x&&B[low(x)]){v^=cols[low(x)];x^=B[low(x)];}
   if(x){B[low(x)]=x;cols[low(x)]=v;}else rad[k++]=v;
  }
 }
 int mul(int x)const{int z=0;for(;x;x&=x-1)z^=g[low(x)];return z;}
 int q(int x)const{int v=0;while(x){int i=low(x);x&=x-1;v^=x&g[i];}return parity(v);}
 int Q(int x)const{return q(x)^parity(x);}
 int root[cap],B[cap],dist[cap],prev[cap],cnt;
 void roots(){
  fill(dist,dist+M,999);cnt=0;
  for(int i=0;i<n;i++){int x=1<<i;root[cnt++]=x;dist[x]=1;prev[x]=-1;}
  for(int i=0;i<cnt;i++){
   int x=root[i];B[x]=mul(x);
   for(int h=B[x];h;h&=h-1){
    int y=x^(h&-h);
    if(dist[y]==999){root[cnt++]=y;dist[y]=dist[x]+2;prev[y]=x;}
   }
  }
 }
 string lift(int x)const{
  assert(dist[x]<999);
  if(prev[x]<0)return string(1,'0'+low(x));
  char c='0'+low(x^prev[x]);return c+lift(prev[x])+c;
 }
 // Cost threshold for a plane whose seven roots give the radical residual.
 int plane(int r,int bound,string& out)const{
  assert(Q(r)&&!mul(r));int best=999;
  for(int i=0;i<cnt;i++){
   int x=root[i];if(7*dist[x]>=best)break;
   for(int j=i+1;j<cnt;j++){
    int y=root[j];if(dist[x]+6*dist[y]>=best)break;
    if(parity(B[x]&y))continue;
    int a=x^y^r;if(dist[a]<dist[y]||dist[a]==999)continue;
    int v=dist[x]+dist[y]+dist[a];
    for(int l=j+1;l<cnt;l++){
     int z=root[l];if(v+4*dist[z]>=best)break;
     if(z==a||parity(B[x]&z)||parity(B[y]&z))continue;
     int b=x^z^r,c=y^z^r,d=x^y^z;
     int t=v+dist[z]+dist[b]+dist[c]+dist[d];
     if(t<best){
      best=t;out=lift(x)+lift(y)+lift(a)+lift(z)+lift(b)+lift(c)+lift(d);
      if(best<=bound)return best;
     }
    }
   }
  }
  return best;
 }
};
