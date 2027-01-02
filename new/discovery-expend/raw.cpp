// No support model or hit rank. One row per distinct physical signed state.
#include <bits/stdc++.h>
using namespace std;
using Set=vector<uint16_t>;
using Frame=array<int,10>;
int permu[8][256],V[4320][256];
struct Chart{Frame f;array<int,8> next;};
vector<Chart> frames;
struct Cost{
 int z=0;
 array<uint16_t,7> lo{},hi{};
 void add(const Cost&b){
    z+=b.z;
    for(int i=0;i<7;i++){lo[i]+=b.lo[i];hi[i]+=b.hi[i];}
 }
 void offer(const Cost&b){
    if(b.z<z)*this=b;
    else if(b.z==z)for(int i=0;i<7;i++){
        lo[i]=min(lo[i],b.lo[i]);hi[i]=max(hi[i],b.hi[i]);
    }
 }
};
struct Hash{size_t operator()(const Set&v)const{size_t z=7;for(auto x:v)z=z*100003+x;return z;}};
unordered_map<Set,Cost,Hash> cache;
long long nodes[8];
Cost eval(const Set&s,int f,int d){
 ++nodes[d];
 Set key;
 if(d>1){
    key=s;key.push_back(f);key.push_back(d);
    auto it=cache.find(key);if(it!=cache.end())return it->second;
 }
 vector<pair<int,uint16_t>> a;a.reserve(s.size());
 for(int i:s){
    int k=0;for(int x:frames[f].f)k=3*k+V[i][x];
    a.emplace_back(k,i);
 }
 sort(a.begin(),a.end());
 Cost z;
 for(int lo=0,hi;lo<(int)a.size();lo=hi){
    hi=lo+1;while(hi<(int)a.size()&&a[hi].first==a[lo].first)hi++;
    if(hi-lo==1)continue;
    z.z+=hi-lo;z.lo[d-1]+=hi-lo;z.hi[d-1]+=hi-lo;
    if(d==1)continue;
    Set group;group.reserve(hi-lo);
    for(int j=lo;j<hi;j++)group.push_back(a[j].second);
    Cost best;best.z=INT_MAX;
    for(int g:frames[f].next){
        best.offer(eval(group,g,d-1));
        if(!best.z)break; // all counts zero
    }
    z.add(best);
 }
 if(d>1)cache.emplace(move(key),z);
 return z;
}
int main(){
 Frame root;for(int&x:root)cin>>x;
 for(auto&r:permu)for(int&x:r)cin>>x;
 for(auto&r:V)for(int&x:r)cin>>x;assert(cin);
 map<Frame,int> id;id[root]=0;vector<Frame> q{root};
 for(int i=0;i<(int)q.size();i++){
    Chart c;c.f=q[i];int j=0;
    for(auto&p:permu){
        Frame g=c.f;for(int&x:g)x=p[x];sort(g.begin(),g.end());
        if(!id.count(g)){id[g]=q.size();q.push_back(g);}
        c.next[j++]=id.at(g);
    }
    frames.push_back(c);
 }
 Set s(4320);iota(s.begin(),s.end(),0);
 for(int d=1;d<=7;d++){
    Cost z=eval(s,0,d);
    cout<<d<<" "<<z.z<<" "<<cache.size();
    for(int i=d-1;i>=0;i--)cout<<" "<<z.lo[i]<<"-"<<z.hi[i];
    cout<<endl;
 }
 return 0;
}
