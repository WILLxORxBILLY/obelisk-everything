// Exhaustive membership-query prices for the 60 oriented matchings.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask = unsigned long long;
constexpr unsigned N=1u<<25;
array<vector<unsigned>,2> perms;
Mask yes[25];
int sizeOf(Mask x) {return __builtin_popcountll(x);}
struct Value {int worst,total;};
unordered_map<Mask,Value> memo;
Value price(Mask m){
 if(!(m&(m-1)))return {0,0};
 auto old=memo.find(m);
 if(old!=memo.end())return old->second;
 Value best{26,2000};
 for(auto col:yes){
  Mask t=m&col,f=m^t;
  if(!t||!f)continue;
  auto x=price(t),y=price(f);
  best.worst=min(best.worst,1+max(x.worst,y.worst));
  best.total=min(best.total,x.total+y.total+sizeOf(m));
 }
 memo.emplace(m,best);
 return best;
}
int main(){
 array<int,5> p{0,1,2,3,4};
 do {
   int inv=0;
   unsigned mask=0;
   for(int i=0;i<5;i++){
    mask |= 1u<<(5*i+p[i]);
    for(int j=0;j<i;j++)inv+=p[j]>p[i];
   }
   perms[inv%2].push_back(mask);
 } while(next_permutation(p.begin(),p.end()));
 vector<unsigned char> bad(N);
 for(int r=0;r<2;r++)for(auto a:perms[r])for(auto b:perms[r])
   if(a!=b)bad[a^b]|=1<<r;
 // Mark any unmeasured superset of a pair difference.
 for(unsigned d=1;d<N;d*=2)for(unsigned b=0;b<N;b+=2*d)
   for(unsigned i=b;i<b+d;i++)bad[i+d]|=bad[i];
 for(int watch:{1,2,3}){
  int least=26,count=0;
  unsigned example=0;
  for(unsigned m=0;m<N;m++)if(!(bad[m]&watch)){
   int weight=25-sizeOf(m);
   if(weight<least)least=weight,example=(N-1)^m,count=0;
   if(weight==least)++count;
  }
  cout<<"parity mask "<<watch<<" fixed "<<least<<" count "<<count<<" first "<<example<<endl;
 }
 assert(perms[0].size()==60 && perms[1].size()==60);
 for(unsigned j=0;j<60;j++)for(int k=0;k<25;k++)
  if(perms[0][j]>>k&1)yes[k]|=1ull<<j;
 auto v=price((1ull<<60)-1);
 cout<<"adaptive worst "<<v.worst<<" min total "<<v.total<<" /60, nontrivial states "<<memo.size()<<endl;
}
