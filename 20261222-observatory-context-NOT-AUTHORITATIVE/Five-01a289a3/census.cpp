#include <iostream>
#include <array>
#include <algorithm>
#include <cassert>
#include <vector>
#include <unordered_map>
#include <fstream>
using namespace std;
using W=unsigned long long;
using Q=array<W,4>;
struct Hash{size_t operator()(const Q& x)const{ W v=0;for(auto t:x){t^=t>>30;t*=0xbf58476d1ce4e5b9ULL;t^=t>>27;t*=0x94d049bb133111ebULL;v=1000003*v+(t^(t>>31));}return v;}};
int main(){
 W L[16],R[180];for(auto&v:L)cin>>v;for(auto&v:R)cin>>v;
 array<int,4> p={0,1,2,3};vector<array<int,4>> P;
 do{P.push_back(p);}while(next_permutation(p.begin(),p.end())&&p[0]==0);
 auto cell=[&](int x,int y){W m=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)m|=1ULL<<(16*i+4*j+(P[x/4][i]^P[y/4][j]^(x%4)^(y%4)));return m;};
 vector<Q>S;for(int x=0;x<24;x+=4)for(int z=0;z<24;z++)for(int y=0;y<24;y++)for(int w=0;w<24;w++)S.push_back({cell(x,y),cell(x,w),cell(z,y),cell(z,w)});
 assert(S.size()==82944);ofstream f("edges.bin",ios::binary);
 int total=0;int n2=0,n3=0;
 for(int a=0;a<16;a++)for(int c=0;c<180;c++){
  unordered_map<Q,int,Hash> seen;seen.reserve(S.size());vector<Q>d;
  for(int i=0;i<S.size();i++){
   auto& s=S[i];auto r=seen.emplace(Q{s[0]&L[a],s[1]&3,s[2]&0x705a0,s[3]&R[c]},i);if(r.second)continue;
   int j=r.first->second;assert(j>=0);r.first->second=-1;total++;
   int edge[]={a,c,j,i};f.write((char*)edge,sizeof edge);
   auto&v=S[j];auto color=[](W x){return 2*!!(x&3)+!!(x&160);};assert(color(v[0])!=color(s[0]));
   d.push_back({v[0]^s[0],v[1]^s[1],v[2]^s[2],v[3]^s[3]});
  }
  assert(!d.empty());auto repair=[&](auto&&self,int k,const vector<Q>&diff)->bool{
   if(diff.empty())return true;if(k==0)return false;
   if(k==1){Q m=diff[0];for(auto&z:diff)for(int j=0;j<4;j++)m[j]&=z[j];return m[0]||m[1]||m[2]||m[3];}
   for(int j=0;j<4;j++)for(W v=diff[0][j];v;v&=v-1){W t=v&-v;vector<Q>left;for(auto&z:diff)if(!(t&z[j]))left.push_back(z);if(self(self,k-1,left))return true;}
   return false;
  };
  assert(!repair(repair,1,d));if(repair(repair,2,d))n2++;else{assert(repair(repair,3,d));n3++;}
 }
 cout<<total<<" pairs "<<n2<<" need two, "<<n3<<" need three\n";
}
