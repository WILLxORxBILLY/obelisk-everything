// Independent isomorphism audit. No stored permutation table or learned bit table.
#include <algorithm>
#include <array>
#include <cassert>
#include <bit>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <vector>
using namespace std;
using Row=array<unsigned,8>;
int n;
struct Iso {
 Row x,y,allowed{},order{},image{};
 int count(int k,unsigned unused,bool full){
  if(k==n)return 1;
  int i=order[k],z=0;
  for(unsigned cand=allowed[i]&unused;cand;cand&=cand-1){
   unsigned a=countr_zero(cand);
   int h=0;
   while(h<k && ((x[i]>>order[h]^y[a]>>image[order[h]])&1)==0)++h;
   if(h<k)continue;
   image[i]=a;z+=count(k+1,unused^(1u<<a),full);
   if(z&&!full)return z;
  }
  return z;
 }
 int run(bool full=false){
  iota(order.begin(),order.end(),0);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)
   if(popcount(x[i])==popcount(y[j]))allowed[i]|=1u<<j;
  sort(order.begin(),order.begin()+n,[&](int i,int j){return popcount(allowed[i])<popcount(allowed[j]);});
  return count(0,(1u<<n)-1,full);
 }
};
int main(){
 vector<Row> table[9];vector<vector<int>> dest[9];vector<long> mass[9];string line;
 while(getline(cin,line)){
  istringstream in(line);int g,z,t;in>>n>>g>>z;
  Row x{};
  for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(g>>(i*(i-1)/2+j)&1){x[i]|=1<<j;x[j]|=1<<i;}
  table[n].push_back(x);mass[n].push_back(z);dest[n].emplace_back();
  while(in>>t)dest[n].back().push_back(t);
 }
 for(n=1;n<=8;n++){
  map<Row,vector<Row>> seen;
  int fac=1;for(int i=1;i<=n;i++)fac*=i;
  long total=0,hits=0;
  for(int i=0;i<(int)table[n].size();i++){
   Row x=table[n][i],key{};
   for(int j=0;j<n;j++){
    key[j]=popcount(x[j])*100;
    for(int k=0;k<n;k++)if(x[j]>>k&1)key[j]+=popcount(x[k]);
   }
   sort(key.begin(),key.end());
   for(auto y:seen[key])assert((!Iso{x,y}.run()));
   seen[key].push_back(x);
   assert((Iso{x,x}.run(true)*mass[n][i]==fac));total+=mass[n][i];
   int p=0;
   for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(x[a]>>b&1){
    Row y=x;
    for(int j=0;j<n;j++)if(y[j]>>a&1)y[j]^=1<<b;
    y[b]^=y[a]; // simultaneous row and column congruence
    auto v=table[n].at(dest[n][i].at(p++));
    assert((Iso{y,v}.run()));++hits;
   }
   assert(p==(int)dest[n][i].size());
  }
  assert(total==1L<<(n*(n-1)/2));cout<<n<<" verified "<<table[n].size()<<" shapes "<<hits<<" hits "<<total<<" labelled\n";
 }
}
