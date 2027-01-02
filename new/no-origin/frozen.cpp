// Exact two-chart tests against unknown stasis. C and B read from standard input.
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <numeric>
#include <array>
#include <vector>
using namespace std;
using U=unsigned long long;
int g[8],h[8],ix[8][8];
vector<array<U,28>> clash;
long long tried=0,failed=0;
bool fits(U x){
 for(auto &row:clash){
  U s=x>>28;
  while(s&&!(x&row[countr_zero(s)]))s&=s-1;
  if(!s)return true;
 }
 return false;
}
void search(U x,int k,int start){
 if(!k){
  ++tried;
  if(!fits(x)){if(failed<4)cout<<"counter "<<(x&((1ull<<28)-1))<<" "<<(x>>28)<<"\n";failed++;}
  return;
 }
 for(int j=start;j<56;j++)if(!(x>>j&1))search(x|(1ull<<j),k-1,j+1);
}
int main(){
 for(auto&x:g)cin>>x;for(auto&x:h)cin>>x;assert(cin);
 U within=0,extra=0;
 for(int i=0,k=0;i<8;i++)for(int j=i+1;j<8;++j,k++){
  ix[i][j]=ix[j][i]=k;
  if(i/4==j/4){within|=1ull<<k;assert(!(g[i]>>j&1));}
  if((g[i]^h[i])>>j&1){assert(i/4==j/4);extra|=1ull<<(28+k);}
 }
 assert(popcount(extra)==2);
 int p[8];iota(p,p+8,0);
 vector<U> pairs;
 do{
  array<U,28> row{};U a=0;
  for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)
   if(((g[p[i]]>>p[j])^(h[i]>>j))&1){
    row[ix[i][j]]=1ull<<ix[p[i]][p[j]];
    a|=row[ix[i][j]];
   }
  clash.push_back(row);
  if(popcount(a)==2)pairs.push_back(a);
 }while(next_permutation(p,p+8));
 sort(pairs.begin(),pairs.end());pairs.erase(unique(pairs.begin(),pairs.end()),pairs.end());
 assert(pairs.size()==24);
 // Any successful panel must hit all these pairs in its pre half.
 vector<U> minimal;
 for(U z=within;z;z=(z-1)&within){
  if(!all_of(pairs.begin(),pairs.end(),[&](U w){return z&w;}))continue;
  if(popcount(z)==8)minimal.push_back(z);
  assert(popcount(z)>=8);
 }
 assert(minimal.size()==9);
 for(U z=within;z;z=(z-1)&within)
  if(all_of(pairs.begin(),pairs.end(),[&](U w){return z&w;}))
   assert(any_of(minimal.begin(),minimal.end(),[&](U w){return (z&w)==w;}));
 // For each pre bit inside the parts there is a matching with either chosen
 // post addition as its partner, and only one other conflict.
 for(int i=0;i<28;i++)if(within>>i&1)
  for(int j=0;j<28;j++)if(extra>>(28+j)&1)
   assert(any_of(clash.begin(),clash.end(),[&](auto &r){
    return r[j]==(1ull<<i)&&count(r.begin(),r.end(),0ull)==26;}));
 // At most one post addition read implies all twelve pre bits required.
 search(within,2,0);
 for(U z:minimal)search(z|extra,4,0);
 U triangle;
 triangle=(1ull<<(28+ix[0][1]))|(1ull<<(28+ix[0][6]))|(1ull<<(28+ix[1][6]));
 assert(!fits(within|triangle));
 cout<<"candidate tests including duplicates "<<tried<<" incompatible "<<failed<<"\n";
 assert(failed==0);
}
