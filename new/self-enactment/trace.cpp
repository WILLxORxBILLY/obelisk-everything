// Canonical words under adjacent swaps of commuting letters.
// Separately count all permutation outputs by a product DP.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int n=12,endmask=(1<<n)-1;
int A[n],B[n],ix[8][8],conflict[n],w[n],pos[n];
array<int,256> t[n];
U key[16],id;
U applymap(int a,U s){
 U z=0;
 for(int j=0;j<8;j++)z|=U(t[a][(s>>(8*j))&255])<<(8*j);
 return z;
}
int classify(U s){
 for(int i=0;i<16;i++)if(key[i]==s)return i;
 return 16;
}
vector<pair<int,int>> dep;
vector<array<int,n>> group;
map<pair<int,int>,long> histogram;
map<pair<int,int>,array<int,n>> example;
long countTraces=0;
void visit(int k,int mask,int barred,U p){
 if(k==n){
  int stabilizer=0;
  for(auto& perm:group){
   bool fixes=true;
   for(auto [i,j]:dep)if((pos[i]<pos[j])!=(pos[perm[i]]<pos[perm[j]])){fixes=false;break;}
   stabilizer+=fixes;
  }
  assert(stabilizer && 48%stabilizer==0);
  auto keypair=make_pair(classify(p),48/stabilizer);
  if(!histogram[keypair]++)copy_n(w,n,example[keypair].begin());
  ++countTraces;return;
 }
 for(int opts=mask&~barred;opts;opts&=opts-1){
  int a=countr_zero((unsigned)opts);pos[a]=k;w[k]=a;
  visit(k+1,mask^(1<<a),(barred|((1<<a)-1))&~conflict[a],applymap(a,p));
 }
}
int main(){
 for(int i=0;i<8;i++){id|=U(1)<<(9*i);for(int j=0;j<8;j++)ix[i][j]=-1;}
 for(int a=0;a<n;a++){
  cin>>A[a]>>B[a];ix[A[a]][B[a]]=ix[B[a]][A[a]]=a;
  for(int i=0;i<8;i++)cin>>t[a][1<<i];
  for(int x=1;x<256;x++)if(popcount((unsigned)x)>1)t[a][x]=t[a][x&(x-1)]^t[a][x&-x];
  assert(applymap(a,applymap(a,id))==id);
 }
 for(int k=0;k<16;k++)for(int j=0;j<8;j++)for(int i=0;i<8;i++)
  if(k>>popcount((unsigned)(i^j))&1)key[k]|=U(1)<<(i+8*j);
 for(int i=0;i<n;i++)for(int j=0;j<i;j++)
  if(applymap(i,applymap(j,id))!=applymap(j,applymap(i,id))){
   dep.push_back({i,j});conflict[i]|=1<<j;conflict[j]|=1<<i;
  }
 array<int,8> p{0,1,2,3,4,5,6,7};
 do{
  array<int,n> perm{};
  for(int i=0;i<n;i++)perm[i]=ix[p[A[i]]][p[B[i]]];
  if(*min_element(perm.begin(),perm.end())>=0)group.push_back(perm);
 }while(next_permutation(p.begin(),p.end()));
 assert(group.size()==48&&dep.size()==24);
 visit(0,endmask,0,id);
 cout<<"traces "<<countTraces<<"\n";
 for(auto [k,z]:histogram){
  cout<<"shell "<<k.first<<" orbit "<<k.second<<" classes "<<z<<" example";
  for(int i:example[k])cout<<" "<<i;
  cout<<"\n";
 }
 vector<unordered_map<U,int>> dp(1<<n);dp[0][id]=1;
 for(int mask=0;mask<endmask;mask++){
  for(auto [prod,ways]:dp[mask])for(int a=0;a<n;a++)if(!(mask>>a&1))
    dp[mask|(1<<a)][applymap(a,prod)]+=ways;
  dp[mask].clear();
 }
 long total=0;map<int,long> result;
 for(auto [prod,ways]:dp[endmask]){result[classify(prod)]+=ways;total+=ways;}
 assert(total==479001600);
 cout<<"products "<<dp[endmask].size()<<"\n";
 for(auto [k,c]:result)cout<<"shell "<<k<<" orders "<<c<<"\n";
}
