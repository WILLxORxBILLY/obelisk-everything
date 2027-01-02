#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using S=bitset<270>;
using H=bitset<256>;
using F=array<int,10>;
struct Chart {F v;int to[8];H reach[4];};
Chart chart[12096];
S hits[256],adj[270];
H support[270];
int row[8];
void setup(){
 for(int&i:row)cin>>i;
 F init;for(int&x:init)cin>>x;
 for(int i=0;i<270;i++)for(int j=0;j<15;j++){
    int x;cin>>x;hits[x].set(i);support[i].set(x);
 }
 assert(cin);
 for(int i=0;i<270;i++)for(int j=0;j<270;j++)if((support[i]&support[j]).count()==7)adj[i].set(j);
 map<F,int> ids;ids[init]=0;vector<F> q{init};
 for(int i=0;i<(int)q.size();i++){
   auto&f=chart[i];f.v=q[i];for(int x:f.v)f.reach[0].set(x);
   for(int a=0;a<8;a++){
     F g=f.v;
     for(int&x:g)x^=__builtin_parity(row[a]&x)<<a;
     sort(g.begin(),g.end());
     if(!ids.count(g)){ids[g]=q.size();q.push_back(g);}
     f.to[a]=ids.at(g);
   }
 }
 assert(q.size()==12096);
 for(int k=1;k<=3;k++)for(auto&f:chart){
   f.reach[k]=f.reach[k-1];for(int j:f.to)f.reach[k]|=chart[j].reach[k-1];
 }
}
#define FOR(i,s) for(size_t i=(s)._Find_first();i<(s).size();i=(s)._Find_next(i))
H grow(H h,int x){H b=h;FOR(y,h)b.set(y^x);return b;}
bool room(const S&s,const H&h,int f,int t){
 if(t>3)return true;
 const H&avail=chart[f].reach[t];
 FOR(i,s){
    H a=avail&support[i]&~h;
    if(a.count()<4-__builtin_ctz(h.count()))return false;
    H b=h;
    while(a.any()){b=grow(b,a._Find_first());a&=~b;}
    if(b.count()<16)return false;
 }
 return true;
}
bool safe(S m,const S&p){
 FOR(i,p){m&=~adj[i];if(m.none())return true;}
 return m.none();
}
struct Key {S s;H h;bool operator==(const Key&u)const{return s==u.s&&h==u.h;}};
struct Hash {size_t operator()(Key const&k)const{return hash<S>()(k.s)^(hash<H>()(k.h)*928331);}};
unordered_map<Key,unsigned,Hash> ids;
constexpr int bad=32000;
struct Answer{short z,a;};
unordered_map<U,Answer> memo;
long long visits[7],cuts[7],fresh[7];
