// Exact small covering certificate. Bit (actor, spectator) is DELETED.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using A=array<unsigned,64>;
using V=vector<int>;
int idx(int a,int b){return 8*min(a,b)+max(a,b);}
int count1(unsigned x){return __builtin_popcount(x);}
int sizeOf(const A&s){int z=0;for(auto t:s)z+=count1(t);return z;}
bool hits(int n,const A&s){
 for(int a=0;a<n;a++)for(int b=0;b<a;b++)for(int c=0;c<n;c++)for(int d=0;d<c;d++)
 if(a!=c&&a!=d&&b!=c&&b!=d&&!(s[idx(a,b)]&((1<<c)|(1<<d)))&&!(s[idx(c,d)]&((1<<a)|(1<<b))))return false;
 return true;
}
set<A> reps[9];
long long found[9];
void save(int n,A s){
 ++found[n];
 if(n==8){cerr<<"unexpected cover\n";exit(1);}
 // Sort vertex degrees first. Only permutations within ties can improve the key.
 int deg[8]={};
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int k=0;k<n;k++)if(s[idx(i,j)]>>k&1)
    ++deg[i],++deg[j],++deg[k];
 V perm(n);iota(perm.begin(),perm.end(),0);A key=s;bool initial=true;
 do{
  bool ok=true;
  for(int a=1;a<n;a++)if(deg[perm[a]]<deg[perm[a-1]]){ok=false;break;}
  if(!ok)continue;
  A x{};
  for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int k=0;k<n;k++)
   x[idx(i,j)]|=((s[idx(perm[i],perm[j])]>>perm[k])&1)<<k;
  if(initial||x<key){initial=false;key=x;}
 }while(next_permutation(perm.begin(),perm.end()));
 reps[n].insert(key);
}
void grow(int n,int budget,A s){
 int size=sizeOf(s);
 V edges;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)edges.push_back(idx(i,j));
 unsigned M=1u<<edges.size();
 vector<vector<int>> need(n,vector<int>(M));
 vector<vector<pair<int,unsigned>>> candidates(n);
 for(int i=0;i<n;i++){
  for(int q=0;q<(1<<n);q++)if(!(q>>i&1)){
    unsigned req=0;
    for(unsigned j=0;j<edges.size();j++){
     int e=edges[j],a=e/8,b=e%8;
     if(a!=i&&b!=i&&!(s[e]>>i&1)&&!(q>>a&1)&&!(q>>b&1))req|=1u<<j;
    }
    candidates[i].push_back({q,req});
  }
  for(unsigned t=0;t<M;t++){
    int low=n;
    for(auto [q,r]:candidates[i])if(!(r&~t))low=min(low,count1(q));
    need[i][t]=low;
  }
 }
 for(unsigned t=0;t<M;t++){
   int left=budget-size-count1(t);for(auto&d:need)left-=d[t];
   if(left<0)continue;
   A u=s;
   for(unsigned j=0;j<edges.size();j++)if(t>>j&1)u[edges[j]]|=1u<<n;
   auto rec=[&](auto&&self,int i,int slack)->void{
     if(i==n){assert(hits(n+1,u)&&sizeOf(u)<=budget);save(n+1,u);return;}
     for(auto [q,r]:candidates[i])if(!(r&~t)&&count1(q)<=need[i][t]+slack){
       u[idx(i,n)]=q;self(self,i+1,slack-count1(q)+need[i][t]);
     }
   };
   rec(rec,0,left);
 }
}
int main(){
 A s{};
 V a,b;
 for(int i=0;i<5;i++)for(int j=0;j<i;j++)for(int k=0;k<5;k++)if(i!=k&&j!=k)
     a.push_back(idx(i,j)),b.push_back(k);
 auto choose=[&](auto&&f,int start,int left)->void{
   if(!left){if(hits(5,s))save(5,s);return;}
   for(int i=start;i<=30-left;i++){s[a[i]]^=1<<b[i];f(f,i+1,left-1);s[a[i]]^=1<<b[i];}
 };
 choose(choose,0,8);
 int cap[]={0,0,0,0,0,8,17,30,49};
 for(int n=5;n<=8;n++){
   cout<<n<<" cap "<<cap[n]<<" found "<<found[n]<<" classes "<<reps[n].size()<<endl;
   if(n<8)for(auto&v:reps[n])grow(n,cap[n+1],v);
 }
}
