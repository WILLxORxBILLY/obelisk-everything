#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
int J[6]={36,20,11,4,2,1};
int B(int x,int y){int w=0;for(int i=0;i<6;i++)if(x>>i&1)w^=J[i];return __builtin_parity(w&y);}
vector<int> V;
using Map=array<int,64>;
vector<Map> G;
using Set=array<uint64_t,12>;
using Mask=array<uint64_t,4>;
struct Row{int a,b;Set keep{};} rows[225];
Mask hits[720];
int picks[12];long long cost;
bool findPanel(Set s,Mask avail,int r) {
  cost++;
  int alt=-1;
  for(int j=0;j<12;j++)if(s[j]){alt=j*64+__builtin_ctzll(s[j]);break;}
  if(alt==-1)return true;
  if(r==1){
    auto t=avail;
    for(int j=0;j<12;j++)for(auto y=s[j];y;y&=y-1){
      int q=j*64+__builtin_ctzll(y);uint64_t any=0;
      for(int i=0;i<4;i++)any|=(t[i]&=hits[q][i]);
      if(!any)return false;
    }
    for(int i=0;i<4;i++)if(t[i]){picks[1]=i*64+__builtin_ctzll(t[i]);return true;}
  }
  for(int i=0;i<4;i++)for(auto y=avail[i]&hits[alt][i];y;y&=y-1){
    int k=i*64+__builtin_ctzll(y);avail[i]^=y&-y;
    Set t;
    for(int j=0;j<12;j++)t[j]=s[j]&rows[k].keep[j];
    picks[r]=k;
    if(findPanel(t,avail,r-1))return true;
  }
  return false;
}
int main(){
  for(int x=1;x<64;x++)if(!B(x,7)&&!B(x,32))V.push_back(x);
  assert(V.size()==15&&B(7,32));
  Map id{};for(int v:V)id[v]=v;G.push_back(id);
  for(int a:V)for(int b:V)if(B(a,b))for(int c:V)if(!B(a,c)&&!B(b,c))
  for(int d:V)if(!B(a,d)&&!B(b,d)&&B(c,d)){
    static const int p[]={a,b,c,d};int q[]={a,b,c,d};Map m{};
    for(int i=1;i<16;i++){
      int x=0,y=0;for(int j=0;j<4;j++)if(i>>j&1)x^=p[j],y^=q[j];m[x]=y;
    }
    if(id!=m)G.push_back(m);
  }
  assert(G.size()==720);
  int n=0;Mask valid{};Set all{};int rep[]={-1,-1,-1};
  for(int x:V)for(int y:V){
    int orbit=x==y?2:B(x,y);
    rep[orbit]=n;
    Row &w=rows[n];w.a=x;w.b=y;
    valid[n/64]|=1ull<<(n%64);
    for(int i=1;i<720;i++){
      all[i/64]|=1ull<<(i%64);
      if(B(x,G[i][y]^y))hits[i][n/64]|=1ull<<(n%64);
      else w.keep[i/64]|=1ull<<(i%64);
    }
    n++;
  }
  for(int k=4;k<=10;k++){
    cost=0;
    for(int i:rep){
      Set t=all;auto a=valid;
      a[i/64]^=1ull<<(i%64);picks[k]=i;
      for(int j=0;j<12;j++)t[j]&=rows[i].keep[j];
      if(findPanel(t,a,k-1)){
        cout<<"panel "<<k;
        for(int j=k;j;j--)cout<<" "<<rows[picks[j]].a<<","<<rows[picks[j]].b;
        cout<<endl;return 0;}
    }
    cout<<"excluded "<<k<<" nodes "<<cost<<endl;
  }
}
