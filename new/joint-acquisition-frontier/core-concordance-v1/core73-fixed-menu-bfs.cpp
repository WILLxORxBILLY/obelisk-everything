#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Node{U g;uint32_t parent;uint8_t j,depth;};
int main(){
 for(auto [name,R]:vector<pair<string,array<int,8>>>{{"E",{22,41,73,134,97,146,148,104}},{"U",{230,217,185,118,110,157,155,103}}}){
  vector<int> axes={1,2,4,8,16,32,64,128,6};
  vector<U> mask;
  for(int a:axes){int row=0;for(int i=0;i<8;i++)if(a>>i&1)row^=R[i];U m=0;for(int i=0;i<8;i++)if(row>>i&1)m|=1ULL<<(8*i);mask.push_back(m);}
  U id=0;for(int i=0;i<8;i++)id|=U(1<<i)<<(8*i);
  auto move=[&](U g,int j){unsigned x=0;int a=axes[j];for(int i=0;i<8;i++)if(a>>i&1)x^=unsigned(g>>(8*i))&255;return g^(mask[j]*x);};
  vector<Node> nodes;nodes.reserve(24000000);unordered_map<U,uint32_t> seen;seen.reserve(24000000);nodes.push_back({id,0,255,0});seen[id]=0;
  vector<uint64_t> bydepth={1};bool done=false;int prev=-1;
  uint32_t low=0,high=1;
  for(int d=0;!done;d++){
   cerr<<name<<" depth "<<d<<" size "<<nodes.size()<<" frontier "<<high-low<<"\n";
   for(uint32_t i=low;i<high&&!done;i++)for(int j=0;j<9;j++){
    U g=move(nodes[i].g,j);auto it=seen.find(g);
    if(it==seen.end() || nodes[it->second].depth!=d)continue;
    auto path=[&](uint32_t l){vector<int> w;while(l){w.push_back(axes[nodes[l].j]);l=nodes[l].parent;}reverse(w.begin(),w.end());return w;};
    auto w=path(i),v=path(it->second);w.push_back(axes[j]);reverse(v.begin(),v.end());w.insert(w.end(),v.begin(),v.end());
    U check=id;for(int a:w)check=move(check,find(axes.begin(),axes.end(),a)-axes.begin());if(check!=id||w.size()%2!=1)abort();
    cout<<name<<" odd minimum "<<w.size()<<" scanned final "<<i-low+1<<" seen "<<nodes.size()<<" paths ";for(int a:w)cout<<a<<",";cout<<" levels ";for(int k=0;k<=d;k++)cout<<bydepth[k]<<",";cout<<"\n";done=true;break;
   }
   if(done)break;
   for(uint32_t i=low;i<high;i++)for(int j=0;j<9;j++){
    U g=move(nodes[i].g,j);
    if(seen.find(g)!=seen.end())continue;
    if(nodes.size()>=24000000){cerr<<"limit\n";return 1;}
    seen[g]=nodes.size();nodes.push_back({g,i,uint8_t(j),uint8_t(d+1)});
   }
   low=high;high=nodes.size();bydepth.push_back(high-low);
  }

 }
}
