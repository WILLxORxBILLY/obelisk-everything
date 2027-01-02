#include <cstdio>
#include <numeric>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <vector>
#include <array>
#include <algorithm>
using namespace std;
constexpr int N=62;
using Row=array<int,N>;
int actor[2520],tw[2520],step[11950][4],seq[2317][2],seeds[62];
Row X[2520],W[62];
Row calc(int j){
 Row a{};int t=0;
 for(int u:step[j]){
   int i=abs(u)-1;
   if(u<0)t^=tw[i];
   int s=(u<0?-1:1)*(1-2*t);
   for(int k=0;k<N;k++)a[k]+=s*X[i][k];
   if(u>0)t^=tw[i];
 }
 assert(!t);return a;
}
int check(uint64_t d){
 for(int i=0;i<2520;++i)tw[i]=(d>>actor[i])&1;
 for(auto &z:seq){
   int j=z[0],i=z[1];
   X[i]={};
   auto a=calc(j);int t=0;
   for(int u:step[j]){
     int k=abs(u)-1;
     if(u<0)t^=tw[k];
     if(k==i){ for(int l=0;l<N;l++)X[i][l]=(u<0?1:-1)*(1-2*t)*a[l];break;}
     if(u>0)t^=tw[k];
   }
 }
 int rank0=0;
 uint64_t G[N]={};
 vector<Row> p;
 vector<int> piv;
 vector<Row> raw;
 for(int j=0;j<11950;j++){
    auto a=calc(j);uint64_t bits=0;
    for(int l=0;l<N;l++){
       assert(!(a[l]%2));a[l]/=2;
       bits|=uint64_t(a[l]&1)<<l;
    }
    raw.push_back(a);
    while(bits){
       int k=__builtin_ctzll(bits);
       if(!G[k]){G[k]=bits;rank0++;p.push_back(a);break;}
       bits^=G[k];
    }
 }
 for(int i=0;i<rank0;i++){
    int h=-1,k=-1,score=N+1;
    for(int j=i;j<rank0;j++){
        int cnt=0,l0=-1;
        for(int l=0;l<N;l++)if(p[j][l]){cnt++;if(abs(p[j][l])==1)l0=l;}
        if(l0>=0&&cnt<score)score=cnt,h=j,k=l0;
    }
    if(h<0) {
        for(int j=i;j<rank0;j++)for(int l=0;l<N;l++)if(p[j][l]%2&&(h<0||abs(p[j][l])<abs(p[h][k])))h=j,k=l;
        assert(h>=0);
    }
    swap(p[h],p[i]);if(p[i][k]<0)for(int &x:p[i])x=-x;
    piv.push_back(k);
    for(int j=0;j<rank0;j++)if(j!=i){
        int x=p[j][k];if(!x)continue;
        int q0=0;
        for(int l=0;l<N;l++){
           long long v=1LL*p[i][k]*p[j][l]-1LL*x*p[i][l];
           if(abs(v)>10000000)return -1;
           p[j][l]=int(v);q0=gcd(q0,int(v));
        }
        assert(q0>0);
        if(q0>1)for(int &v:p[j])v/=q0;
    }
 }
 for(int k=0;k<N;k++)if(find(piv.begin(),piv.end(),k)==piv.end()){
   Row z{};z[k]=1;
   for(int j=0;j<rank0;j++){
        long long u=1LL*z[k]*p[j][piv[j]]/gcd(z[k],p[j][piv[j]]);
        if(u>10000000)return -1;
        z[k]=int(u);
   }
   for(int j=0;j<rank0;j++){
      long long v=-1LL*p[j][k]*(z[k]/p[j][piv[j]]);
      if(abs(v)>10000000)return -1;
      z[piv[j]]=int(v);
   }
   for(auto &a:raw){
       long long u=0;for(int l=0;l<N;l++)u+=1LL*a[l]*z[l];
       if(u)return -3;
   }
 }
 return rank0;
}
int main(){
 for(auto &a:actor)assert(scanf("%d",&a)==1);
 for(auto &a:step)for(auto &x:a)assert(scanf("%d",&x)==1);
 for(auto &a:seq)for(auto &x:a)assert(scanf("%d",&x)==1);
 for(int i=0;i<N;i++){assert(scanf("%d",&seeds[i])==1);X[seeds[i]][i]=1;}
 unsigned long long d;
 while(scanf("%llu",&d)==1)printf("%llu %d\n",d,check(d));
}
