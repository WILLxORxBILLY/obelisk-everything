// Collision at a fixed linear combination of starting guards.
// One byte per row of the map from initial guards to current hit masks.
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <cassert>
using namespace std;
using U=uint64_t;
using B=uint8_t;
U mask(int a) {
 U v=0;
 for(int i=0;i<8;i++) if(a>>i&1)v|=255ULL<<(i*8);
 return v;
}
B fold(U a){a^=a>>32;a^=a>>16;a^=a>>8;return B(a);}
U hash64(U x){
 x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;
 x^=x>>27;x*=0x94d049bb133111ebULL;
 return x^(x>>31);
}
struct Table {
 size_t m;
 vector<U> key;vector<B> val;
 Table(int bits):m((1ULL<<bits)-1),key(m+1),val(m+1){}
 size_t pos(U k){
  size_t i=hash64(k)&m;
  while(val[i]&&key[i]!=k)i=(i+1)&m;
  return i;
 }
};
int main(){
 int n,limit,bits; U radical;
 while(scanf("%d%d%d",&n,&limit,&bits)==3){
  int G[8],C[8];U M[8],R[8];B T[256][256];
  for(int i=0;i<n;i++){
   assert(scanf("%d",&G[i])==1);M[i]=mask(G[i]);R[i]=mask(G[i]&(~((2<<i)-1)));
  }
  for(int i=0;i<n;i++)assert(scanf("%d",&C[i])==1);
  for(int i=0;i<256;i++){
   int a=0;for(int j=0;j<n;j++)if(i>>j&1)a^=C[j];
   for(int j=0;j<256;j++)T[i][j]=__builtin_parity(a&j);
  }
  unsigned long long arg;
  assert(scanf("%llu",&arg)==1);
  radical=arg;
  auto canon=[&](U x){return min(x,x^radical);};
  Table D(bits);vector<U> now{0},next;
  D.val[0]=1;size_t cnt=1;
  auto step=[&](U x,int i){B h=fold(x&M[i])^(1<<i);return canon(x^(U(h)<<(i*8)));};
  auto path=[&](U x){
   vector<int> w;
   while(x){int j=(D.val[D.pos(x)]>>1)-1;assert(j>=0);w.push_back(j);x=step(x,j);}
   return w;
  };
  bool done=false;
  for(int d=0;d<limit&&!done;d++){
   next.clear();
   for(U x:now){
    B b=D.val[D.pos(x)];
    for(int i=0;i<n;i++){
     if((b>>1)==i+1)continue;
     B h=fold(x&M[i])^(1<<i);
     U y=canon(x^(U(h)<<(i*8)));
     B z=(b&1)^T[h][fold(x&R[i])];
     auto j=D.pos(y);
     if(!D.val[j]){
      assert(++cnt<D.m*9/10);
      D.val[j]=2*(i+1)+z;D.key[j]=y;next.push_back(y);
     }else if((D.val[j]&1)!=z){
      vector<int> a=path(x),c=path(y);reverse(a.begin(),a.end());a.push_back(i);a.insert(a.end(),c.begin(),c.end());
      for(int k:a)printf("%d",k);
      printf(" %zu\n",cnt);fflush(stdout);done=true;break;
     }
    }
    if(done)break;
   }
   if(bits>23)fprintf(stderr,"%d %zu\n",d+1,cnt);
   now.swap(next);
  }
  if(!done){printf("- %zu\n",cnt);fflush(stdout);}
 }
}
