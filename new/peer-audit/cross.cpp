// Independent audit. No dependency on the old truth-table or search modules.
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <cstdint>
using namespace std;
int productBit(unsigned a,unsigned b) {
  return popcount(a & (((b&5)<<1)|((b&10)>>1))) & 1;
}
struct Triple {
  unsigned value[8]{};
  uint8_t profile[8]{};
  unsigned all{};
  Triple()=default;
  explicit Triple(unsigned code) {
    for(int i=1;i<8;i++){
      int j=countr_zero(unsigned(i));
      value[i]=value[i&(i-1)]^((code>>(4*j))&15);
    }
    for(int i=0;i<8;i++){
      all|=1u<<value[i];
      for(int j=0;j<8;j++) profile[i]|=productBit(value[i],value[j])<<j;
    }
  }
};
int main(){
  static Triple tables[4096];
  for(unsigned i=0;i<4096;i++)tables[i]=Triple(i);
  uint64_t equal=0, changed=0, even=0, agreement=0;
  for(const auto &a:tables)for(const auto &b:tables){
    unsigned values=0,profiles=0,diff=0;
    unsigned paired[16]={};
    bool unique=true, containment=true;
    for(unsigned u=0;u<8;u++){
      unsigned x=a.value[u],y=b.value[u];
      values+=(x!=y);profiles+=a.profile[u]!=b.profile[u];
      diff|=1u<<(x^y);
      paired[x]|=1u<<y;
      unique&=has_single_bit(paired[x]);containment&=x||!y;
    }
    assert(unique==containment);
    assert(popcount(diff)*(8-values)==8);
    assert(values==0||values>=4);
    if(!profiles){
      ++equal;
      // All first turns stay in the common span. No subsequent one can add an output.
      for(unsigned i=0;i<8;i++)for(unsigned j=0;j<8;j++){
        unsigned x=a.value[i],y=b.value[i];
        unsigned m=a.value[j]^(productBit(x,a.value[j])?x:0);
        unsigned n=b.value[j]^(productBit(y,b.value[j])?y:0);
        assert(paired[m]&(1u<<n));
      }
    }else{
      assert(profiles==6);++changed;
      // Enumerate selectors from changed rows and their pairwise sums.
      unsigned masks=0;
      for(unsigned i=0;i<8;i++)if(a.profile[i]!=b.profile[i]) masks|=1u<<i;
      unsigned both=1;
      for(unsigned i=0;i<8;i++)if(masks>>i&1){
        both|=1u<<i;
        for(unsigned j=0;j<8;j++)if(masks>>j&1)both|=1u<<(i^j);
      }
      assert(both==255);
      for(unsigned j=0;j<8;j++){
        unsigned choices=0;
        for(unsigned i=0;i<8;i++)if(both>>i&1)choices|=1u<<b.value[j^i];
        assert(choices==b.all);
      }
      even+=values==4;
    }
    agreement+=(b.all==1) || (!profiles&&unique);
  }
  assert(equal+changed==16777216);
  cout<<"Rank-four ordered triple pairs "<<equal+changed<<", same table "<<equal<<", changed "<<changed
      <<", changed table and four moving masks "<<even<<", old grade equality sufficient "<<agreement<<'\n';
}
