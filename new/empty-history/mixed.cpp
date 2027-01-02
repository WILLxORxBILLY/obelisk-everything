// Rule out every third linear-profile comparison following two cube answers.
#include <algorithm>
#include <array>
#include <numeric>
#include <vector>
#include <iostream>
#include <random>
#include <cassert>
using namespace std;
using U=unsigned;
U move_mask(U x,const array<U,28> &p){
 U y=0;while(x){int i=__builtin_ctz(x);x&=x-1;y|=1u<<p[i];}return y;
}
int main(){
 U cube,tree;cin>>cube>>tree;
 int ix[8][8],n=0;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)ix[i][j]=ix[j][i]=n++;
 vector<array<U,28>> autos; vector<U> vals;int a[8];iota(a,a+8,0);
 do{
  array<U,28> v;
  for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)v[ix[i][j]]=ix[a[i]][a[j]];
  if(move_mask(cube,v)==cube)autos.push_back(v);
  vals.push_back(move_mask(tree,v)^cube);
  assert(__builtin_parity(vals.back()));
 }while(next_permutation(a,a+8));
 // Reorder rows for speed only. The rank test exhausts them unless full rank is reached.
 mt19937 rng(77);shuffle(vals.begin(),vals.end(),rng);
 vector<U> probes,first;
 for(int a=1;a<256;a++)for(int b=a+1;b<256;b++)if((a^b)>b){
  U y=0;
  for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)
   if((((a>>i)&(b>>j))^((a>>j)&(b>>i)))&1)y|=1u<<ix[i][j];
  probes.push_back(y);
  bool rep=true;for(auto&p:autos)if(move_mask(y,p)<y){rep=false;break;}
  if(rep)first.push_back(y);
 }
 assert(autos.size()==48&&probes.size()==10795&&first.size()==370);
 sort(probes.begin(),probes.end());
 assert(adjacent_find(probes.begin(),probes.end())==probes.end());
 int exceptional=0,count=0;
 for(U u:first){
  vector<U> filter;for(U v:vals)if(!__builtin_parity(u&v))filter.push_back(v);
  for(U w:probes)if(w>u){
   U base[28]={};int rank=0;
   for(U v:filter)if(!__builtin_parity(v&w)){
    while(v){
     int h=__builtin_ctz(v);
     if(!base[h]){base[h]=v;++rank;break;}
     v^=base[h];
    }
    if(rank==26)break;
   }
   ++count;
   if(rank<26){
    assert(rank==25);++exceptional;
    for(U q:probes){
     U h=q^((1u<<28)-1);bool separates=true;
     for(U x:base)if(__builtin_parity(x&h))separates=false;
     assert(!separates);
    }
    cout<<"rank 25, no separator: "<<u<<" "<<w<<"\n";
   }
  }
 }
 assert(count==3388313&&exceptional==16);
 cout<<"PASS "<<count<<" prefix pairs, "<<exceptional<<" exceptional\n";
}
