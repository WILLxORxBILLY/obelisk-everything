// Independent signed traversal on the 63 reachable masks.
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <unordered_map>
#include <cassert>
using namespace std;
using U=uint64_t;
using A=array<unsigned char,63>;
const int G[]={16,28,98,2,3,68,36};
int main(){
 vector<int> Q{0};int ix[128]={};ix[0]=1;
 for(size_t i=0;i<Q.size();i++){
  int x=Q[i];
  for(int j=0;j<7;j++)if(__builtin_parity(x&G[j])^(j==0)){
   int y=x^(1<<j);
   if(!ix[y]){Q.push_back(y);ix[y]=Q.size();}
  }
 }
 assert(Q.size()==63);
 // Affine span needs eight points. Select them directly over the mask bits.
 vector<int> rows;int b[8]={};
 for(int i=0;i<63;i++){
  int y=128|Q[i];
  for(int l=7;l>=0;l--)if(y>>l&1){
   if(b[l])y^=b[l];else{rows.push_back(i);b[l]=y;break;}
  }
 }
 assert(rows.size()==8);
 auto key=[&](const A& a){U z=0;for(int i:rows)z=z*64+a[i];return z;};
 struct Item {A q;U s;int d,p,j;};
 vector<Item> W;W.reserve(1600000);
 A go[7],sgn[7],unit;
 for(int i=0;i<63;i++){
  int x=Q[i];unit[i]=i;
  for(int j=0;j<7;j++){
   int h=__builtin_parity(x&G[j])^(j==0);
   go[j][i]=ix[x^(h<<j)]-1;
   sgn[j][i]=h&__builtin_parity(x&G[j]&~((2<<j)-1));
  }
 }
 unordered_map<U,int> tab;tab.reserve(1600000);
 tab[key(unit)]=0;W.push_back({unit,0,0,-1,-1});
 auto word=[&](int i){string w;while(i){w.push_back('0'+W[i].j);i=W[i].p;}return w;};
 U B[64]={};
 for(int d=0,lo=0;lo<(int)W.size();d++){
  int hi=W.size();
  // Edges to the same level, then the next level, in nondecreasing total price.
  struct Edge {int i,j,k;U z;};
  vector<Edge> evens;
  auto process=[&](Edge e){
   U z=e.z;while(z){int k=__builtin_ctzll(z);
    if(B[k])z^=B[k];else{
     B[k]=z;string s=word(e.i);
     cout<<string(s.rbegin(),s.rend())<<e.j<<word(e.k)<<" "<<e.z<<"\n";break;
    }
   }
  };
  for(int i=lo;i<hi;i++)for(int j=0;j<7;j++){
   A a;U z=W[i].s;
   for(int t=0;t<63;t++){int p=W[i].q[t];a[t]=go[j][p];z^=U(sgn[j][p])<<t;}
   auto [it,fresh]=tab.emplace(key(a),W.size());
   if(fresh)W.push_back({a,z,d+1,i,j});
   else{
    int k=it->second;assert(a==W[k].q);
    z^=W[k].s;
    if(z&&W[k].d>=d){
     Edge e{i,j,k,z};if(W[k].d==d)process(e);else evens.push_back(e);
    }
   }
  }
  for(auto e:evens)process(e);
  lo=hi;
 }
 assert(W.size()==1451520);
}
