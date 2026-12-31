// Exact hitting-set search over the 35 two-planes. The first wedge may be fixed by transitivity.
#include <bit>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <set>
#include <cassert>
using namespace std;
using T=uint64_t;
int p(int x){return ((x&1)*(x>>5)^(x>>1&1)*(x>>4&1)^(x>>2&1)*(x>>3&1));}
int q[35],n,m,K;
T h[28],full=(1ull<<35)-1;
vector<T> edges;
vector<vector<T>> cert;
long long nodes;
bool need;
bool rec(T have,T pool,int k){
 nodes++;
 if(popcount(pool)<k)return false;
 T u=0;int small=99;
 for(T y:h)if(popcount(have&y)>K-4||popcount(have&~y)>K-4)return false;
 for(T e:edges)if(!(e&have)){
    int c=popcount(e&pool); if(c==0||k==0)return false;
    if(c<small){u=e&pool;small=c;}
 }
 if(!u){
    if(need)for(auto &C:cert){
       bool ok=false;
       for(T v:C)if(!(v&~have)){ok=true;break;}
       if(!ok){
          for(T v:C)if(!(v&~(have|pool))&&popcount(v&~have)<=k&&rec(have|v,pool&~v,k-popcount(v&~have)))return true;
          return false;
       }
    }
    printf("witness");
    for(int i=0;i<35;i++)if(have>>i&1)printf(" %d",q[i]);
    puts("");return true;
 }
 while(u){
    T a=u&-u;u^=a;pool^=a;
    if(rec(have|a,pool,k-1))return true;
 }
 return false;
}
int main(){
 for(int i=1;i<64;i++)if(!p(i))q[m++]=i;
 for(int i=0;i<64;i++)if(p(i)){
   for(int j=0;j<m;j++)h[n]|=T(popcount(T(q[j]&i))%2)<<j;
   n++;
 }
 set<T> E;
 for(int i=0;i<n;i++){
   for(int j=0;j<n;j++)if(j!=i)E.insert(h[i]&~h[j]);
   vector<T> C;
   for(T a=h[i];a;a=(a-1)&h[i])if(popcount(a)==4){
     bool x=true;for(int j=0;j<n;j++)if(j!=i&&!(a&~h[j]))x=false;
     if(x)C.push_back(a);
   }cert.push_back(C);
 }
 edges={E.begin(),E.end()};
 printf("queries=%d laws=%d ordered constraints=%zu certificates per target=%zu\n",m,n,edges.size(),cert[0].size());
 for(int r=0;r<=1;r++){
   need=r;
   for(K=r?12:11;K<20;K++){
      nodes=0;
      bool b=rec(1,full^1,K-1);printf("k=%i need4=%d ok=%d nodes=%lld\n",K,r,b,nodes);fflush(stdout);assert(b==(K==12));if(b)break;
   }
 }
}
