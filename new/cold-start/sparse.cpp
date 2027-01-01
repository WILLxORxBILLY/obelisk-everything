// Build a read schedule on an unchanged word. At most six interior roles.
// Each bit of an unsigned 64-bit mask is one assignment to the right endpoint.
#include <iostream>
#include <vector>
#include <string>
#include <numeric>
#include <cstdint>
#include <algorithm>
#include <cassert>
using namespace std;
using U=uint64_t;
struct Row {unsigned M,a; U remain;};
int k,L,H;
string w;
U f[64];
int r[32768][6],reach[32768][64];
int pc(U b){return __builtin_popcountll(b);}
template<class F> void scan(Row c, F fn){
 unsigned h=c.a;U bits=0;
 for(int t=0;t<L;t++){
   int i=w[t]-'0';
   if(h>>i&1){h^=r[c.M][i];bits^=f[1<<i];}
   fn(t,bits);
 }
}
int main(int argc,char**argv){
 if(argc!=3)return 1;
 k=stoi(argv[1]);w=argv[2];L=w.size();H=1<<(k*(k-1)/2);
 assert(k>=1&&k<=6&&L>0);
 for(char c:w)assert(c>='0'&&c<'0'+k);
 for(int a=0;a<1<<k;a++)for(int b=0;b<1<<k;b++)if(pc(a&b)%2)f[a]|=U(1)<<b;
 vector<Row>D;long long all=0;
 for(int m=0;m<H;m++){
  for(int i=0,t=0;i<k;i++)for(int j=i+1;j<k;j++,t++)
    if(m>>t&1){r[m][i]|=1<<j;r[m][j]|=1<<i;}
  for(int a=1;a<1<<k;a++){
   int R=a;
   for(int t=0;t<k;t++)for(int i=0;i<k;i++)if(R>>i&1)R|=r[m][i];
   reach[m][a]=R;
   U y=0;for(int b=1;b<1<<k;b++)if(b&R)y|=U(1)<<b;
   D.push_back(Row{unsigned(m),unsigned(a),y});all+=pc(y);
  }
 }
 auto orig=D;
 vector<int> V;
 while(!D.empty()){
   vector<int> cnt(L);
   for(auto c:D)scan(c,[&](int t,U b){cnt[t]+=pc(b&c.remain);});
   int best=max_element(cnt.begin(),cnt.end())-cnt.begin();
   assert(cnt[best]>0);V.push_back(best);all-=cnt[best];
   for(auto&c:D)scan(c,[&](int t,U b){if(t==best)c.remain&=~b;});
   D.erase(remove_if(D.begin(),D.end(),[](Row c){return !c.remain;}),D.end());
 }
 assert(all==0);
 // Only retain inclusion-minimal queries. Evaluate uniqueness of each live bit.
 vector<int> loc(L,-1);
 for(int i=0;i<(int)V.size();i++)loc[V[i]]=i;
 vector<vector<U>> fragile;
 for(auto c:orig){
   U seen=0,twice=0,thrice=0;
   vector<U> u(V.size());
   scan(c,[&](int t,U b){if(loc[t]>=0){u[loc[t]]=b;thrice|=twice&b;twice|=seen&b;seen|=b;}});
   assert(seen==c.remain);
   if(thrice!=seen)fragile.push_back(move(u));
 }
 for(int i=V.size()-1;i>=0;i--){
   bool essential=false;
   for(auto&u:fragile){
      U lhs=u[i];
      for(int j=0;j<(int)V.size()&&lhs;j++)if(j!=i&&V[j]>=0)lhs&=~u[j];
      if(lhs){essential=true;break;}
   }
   if(!essential){
      for(auto c:orig){
         U seen=0;scan(c,[&](int t,U b){if(t!=V[i]&&loc[t]>=0)seen|=b;});
         if(seen!=c.remain){essential=true;break;}
      }
   }
   if(!essential){loc[V[i]]=-1;V[i]=-1;}
 }
 sort(V.begin(),V.end());for(auto i:V)if(i>=0)cout<<i+1<<" ";cout<<endl;
}
