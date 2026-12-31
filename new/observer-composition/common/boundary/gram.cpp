// Exhaust direct comparisons on the generated words, before quotienting by isometries.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
constexpr int C[6]={36,20,11,4,2,1};
int J[64], hit[64][64],sig[64];
using Frame=array<int,6>;
constexpr Frame E={1,2,4,8,16,32},U={14,13,11,7,16,32};
constexpr uint32_t N=1u<<27;
static uint8_t seen[N];
int positive[64];
map<int,Frame> first;
int countBySize[7], copies[2]; uint32_t target[2];
inline int Gram(const Frame& f){
  int w=0;
  for(int v:f)w^=sig[v];
  int a=w&63,c=(w>>6)&63,d=w>>12,h=0,t=0,y=0;
  for(int v:f){h^=hit[a][v];t^=hit[d][v];}
  for(int v:f)y^=hit[h][v]&hit[t][v];
  // Pair order agrees with Python itertools.combinations. The first pair is fixed.
  int r[8]={7,39,a,c,d,h,t,y};
  uint32_t code=0;
  for(int i=0;i<7;++i)for(int j=i+1;j<8;++j)
    code=(code<<1)^__builtin_parity(J[r[i]]&r[j]);
  return code&(N-1);
}
template<int s> void census(Frame& f,int k){
  int key=Gram(f);
  bool mark=s<=4, pos=true;
  for(int v:f){
    if(v==32)mark=true;
    if(v&&!positive[v])pos=false;
  }
  if(!seen[key])first[key]=f;
  int flags=1|(int(mark)<<1)|(int(pos)<<2)|(int(pos&&mark)<<3);
  seen[key]|=flags|(s%2==0?(flags<<4):0);
  for(int i=0;i<2;++i)if(key==(int)target[i]){assert(s==6);copies[i]++;}
  countBySize[s]++;
  if constexpr(s<6){
    for(int i=k;i<64;++i){f[s]=i;census<s+1>(f,i+1);}
    f[s]=0;
  }
}
int main(){
  for(int i=0;i<64;++i){
    for(int j=0;j<6;++j)if(i>>j&1)J[i]^=C[j];
    positive[i]=__builtin_parity(i);
    for(int j=0;j<6;++j)if(i>>j&1)positive[i]^=__builtin_parity(i&C[j]&((1<<j)-1));
    for(int v=0;v<64;v++)hit[i][v]=v*__builtin_parity(J[i]&v);
  }
  for(int v=1;v<64;v++)sig[v]=hit[7][v]^((hit[7][v]&hit[39][v])<<6)^(hit[39][v]<<12);
  target[0]=Gram(E);target[1]=Gram(U);
  Frame f={};census<0>(f,1);
  for(int i=0;i<2;i++)cout<<target[i]<<' '<<copies[i]<<'\n';
  for(int x:countBySize)cout<<x<<' ';
  cout<<'\n';
  for (auto& [k,w]:first){
    cout<<k<<' '<<(int)seen[k];
    for (int x:w) if(x) cout<<' '<<x;
    cout<<'\n';
  }
}
