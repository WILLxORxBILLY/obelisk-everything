// Complete subset lattice of observations from the eight resident slots.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int main(){
 constexpr int N=28; constexpr unsigned L=1u<<N;
 vector<uint8_t> score(L,255);
 unsigned cube,graph,depth;cin>>cube;
 vector<pair<unsigned,int>> census;
 while(cin>>graph>>depth)census.push_back({graph,depth});
 assert(census.size()==1242);
 int num[8][8],k=0;
 for(int i=0;i<8;++i)for(int j=i+1;j<8;++j)num[i][j]=num[j][i]=k++;
 array<int,8> p; iota(p.begin(),p.end(),0);
 unsigned seen=0;
 do{
   unsigned img[N],tab[4][128]={};
   for(int i=0;i<8;++i)for(int j=i+1;j<8;++j)img[num[i][j]]=1u<<num[p[i]][p[j]];
   for(int j=0;j<4;++j)for(int i=1;i<128;++i)
    tab[j][i]=tab[j][i&(i-1)]|img[j*7+__builtin_ctz(i)];
   for(auto [x,d]:census){
    unsigned z=cube^tab[0][x&127]^tab[1][x>>7&127]^tab[2][x>>14&127]^tab[3][x>>21];
    if(score[z]==255){score[z]=d;++seen;}else assert(score[z]==d);
   }
 }while(next_permutation(p.begin(),p.end()));
 assert(seen==31671671&&score[0]==9);
 for(unsigned b=1;b<L;b*=2)
  for(unsigned i=0;i<L;i+=b*2){
   auto *lo=score.data()+i,*hi=lo+b;
   for(unsigned j=0;j<b;++j)hi[j]=min(hi[j],lo[j]);
  }
 // For every read size, retain maximum certified distance, multiplicity and witness.
 int val[29]={};unsigned ex[29]={},cnt[29]={};
 for(unsigned i=0;i<L;++i){
   unsigned r=N-__builtin_popcount(i);
   if(score[i]>val[r]){val[r]=score[i];ex[r]=L-1-i;cnt[r]=0;}
   if(score[i]==val[r])++cnt[r];
 }
 for(int i=0;i<=N;++i)cout<<i<<" "<<val[i]<<" "<<cnt[i]<<" "<<ex[i]<<"\n";
}
