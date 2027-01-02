#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
struct Node{U g;uint32_t parent;uint8_t j,depth;};
int main(){
 for(auto [name,R]:vector<pair<string,array<int,8>>>{{"E",{22,41,73,134,97,146,148,104}},{"U",{230,217,185,118,110,157,155,103}}}){
  auto charge=[&](int a){int q=__builtin_parity(unsigned(a));for(int i=0;i<8;i++)if(a>>i&1)for(int j=i+1;j<8;j++)if(a>>j&1)q^=R[i]>>j&1;return q;};
  vector<int> neutral=name=="E"?vector<int>{6,15,24,25,30,31,60,105,107,111,126,127,255}:vector<int>{6,15,25,26,27,31,60,102,111,127,255};for(int a:neutral)if(charge(a))abort();
  U id=0;for(int i=0;i<8;i++)id|=U(1<<i)<<(8*i);
  for(int lim=9;lim<=9;lim++){
   uint64_t total=0;vector<pair<int,vector<int>>> hits;
   for(int a0:neutral){
    vector<int> axes={1,2,4,8,16,32,64,128,a0};vector<U> mask;
    for(int a:axes){int row=0;for(int i=0;i<8;i++)if(a>>i&1)row^=R[i];U m=0;for(int i=0;i<8;i++)if(row>>i&1)m|=1ULL<<(8*i);mask.push_back(m);}
    auto move=[&](U g,int j){unsigned x=0;int a=axes[j];for(int i=0;i<8;i++)if(a>>i&1)x^=unsigned(g>>(8*i))&255;return g^(mask[j]*x);};
    vector<Node> nodes;unordered_map<U,uint32_t> seen;nodes.push_back({id,0,255,0});seen[id]=0;
    bool done=false;uint32_t low=0,high=1;
    for(int d=0;d<=lim&&!done;d++){
     // Only the appropriate layer is needed for a lower-bound decision, but detect earlier witness as a consistency check.
     for(uint32_t i=low;i<high&&!done;i++)for(int j=0;j<9;j++){
      U g=move(nodes[i].g,j);auto it=seen.find(g);if(it==seen.end()||nodes[it->second].depth!=d)continue;
      auto path=[&](uint32_t l){vector<int> w;while(l){w.push_back(axes[nodes[l].j]);l=nodes[l].parent;}reverse(w.begin(),w.end());return w;};
      auto w=path(i),v=path(it->second);w.push_back(axes[j]);reverse(v.begin(),v.end());w.insert(w.end(),v.begin(),v.end());U check=id;for(int a:w)check=move(check,find(axes.begin(),axes.end(),a)-axes.begin());if(check!=id||w.size()%2!=1)abort();
      hits.push_back({a0,w});done=true;break;
     }
     if(done||d==lim)break;
     for(uint32_t i=low;i<high;i++)for(int j=0;j<9;j++){U g=move(nodes[i].g,j);if(seen.find(g)!=seen.end())continue;seen[g]=nodes.size();nodes.push_back({g,i,uint8_t(j),uint8_t(d+1)});}
     low=high;high=nodes.size();
    }
    total+=nodes.size();
   }
   cout<<name<<" bound depth "<<lim<<" choices "<<neutral.size()<<" total balls "<<total<<" hits "<<hits.size()<<"\n"<<flush;
   if(!hits.empty()){for(auto [a,w]:hits){cout<<" candidate "<<a<<" length "<<w.size()<<" word ";for(int x:w)cout<<x<<",";cout<<"\n";}cout<<flush;break;}
  }
 }
}
