// Search for a residual policy, with four actual extendible successes.
// Both Q(z) and Q(z) XOR Q(1) cost one through the measured pivot.
#include <array>
#include <bit>
#include <bitset>
#include <vector>
#include <cassert>
#include <cstdio>
#include <unordered_map>
#include <utility>
#include <algorithm>
using namespace std;
#ifdef MINUS
constexpr int K=6;
#else
constexpr int K=10;
#endif
using Set=bitset<28*K>;
vector<Set> pol,role;
unordered_map<Set,int> known;
int lower(Set U,int cap) {
    if(U.count()<=1)return 0;
    if(cap==1)return 1;
    auto s=known.find(U);
    if(s!=known.end() && s->second>=cap)return cap;
    int r=100;
    vector<pair<Set,Set>> splits;
    for(auto g:pol) {
        Set a=U&g;
        if(a.any() && a!=U){splits.emplace_back(U^a,a);}
    }
    if(splits.empty()) { // all polar answers fixed, even if roles unseen
        r=bit_width(U.count()-1);
    } else {
        // The lower envelope can grant arbitrary binary tests at fixed B.
        // Otherwise every actual first nonconstant request is considered.
        // Truncate at level 7 since that is all the final bound requires.
        r=cap;
        for(auto &p:splits) {
            if(r<2)break;
            int t=lower(p.first,r-1)+1;
            if(t<r)r=min(r,max(t,lower(p.second,r)));
        }
        for(auto q:role) {
            if(r<2)break;
            Set a=q&U;
            if(a.none() || a==U)continue;
            int t=lower(U^a,r-1)+1;
            if(t<r)r=min(r,max(t,1+lower(a,r-1)));
        }
    }
    known[U]=r;
    return min(r,cap);
}

using M=unsigned long long;
using R=array<int,4>;
vector<R> nodes;
vector<vector<M>> cert(28);
vector<pair<int,int>> probes;
vector<Set> bits;
int go(Set U,int r,M S){
    int p=popcount(S),free=r+p-4;
    if(free<0||U.count()>(1u<<r))return -3;
    if(lower(U,free+1)>free)return -3;
    for(unsigned i=U._Find_first();i<28*K;){
       int j=i/K;
       if(none_of(cert[j].begin(),cert[j].end(),[&](auto v){return (v&S)==S;}))return -3;
       i=U._Find_next((j+1)*K-1);
    }
    if(U.count()==1&&p==4)return -1;
    int base=nodes.size();nodes.push_back({});
    for(unsigned i=0;i<bits.size();i++){
        auto H=U&bits[i];
        bool B=i<35;
        if(H.none()||(H==U&&(!B||U.count()!=1))||(B&&((S>>i&1)||p==4)))continue;
        int left=H==U?-2:go(U^H,r-1,S);
        if(left==-3)continue;
        int right=go(H,r-1,B?S|(1ULL<<i):S);
        if(right==-3){nodes.resize(base+1);continue;}
        nodes[base]={probes[i].first,probes[i].second,left,right};
        return base;
    }
    nodes.resize(base);return -3;
}
int main(){
    int h=0;
    vector<Set> D(256),Z(16);
    for(int p=0;p<64;p++){
        int c[16]={},k=0;
        for(int i=1;i<16;i*=2)for(int j=2*i;j<16;j*=2,k++)
            if((p>>k)&1)for(int u=1;u<16;u++)c[u]^=!!(u&i)&&!!(u&j);
        for(int v=0;v<16;v++){
            int y[16]={};int s=0;
            for(int u=1;u<16;u++)s+=y[u]=c[u]^(popcount(unsigned(u&v))&1);
            if(s!=16-K)continue;
            for(int u=1;u<16;u++){
                Z[u][h]=y[u];
                for(int a=1;a<u;a++)D[u*16+a][h]=y[u]^y[a]^y[u^a];
            }
            h++;
        }
    }
    assert(h==28*K);
    for(auto d:D)if(d.any()&&find(pol.begin(),pol.end(),d)==pol.end())pol.push_back(d);
    for(auto z:Z)if(z.any())role.push_back(z);
    assert(pol.size()==35&&role.size()==15);
    for(int i=2;i<16;i++)role.push_back(Z[1]^Z[i]);
    Set all;all.set();

    bits=pol;
    bits.insert(bits.end(),role.begin(),role.end());
    for(auto v:pol){int j=find(D.begin(),D.end(),v)-D.begin();probes.push_back({j%16,j/16});}
    for(int i=1;i<16;i++)probes.push_back({i,0});
    for(int i=2;i<16;i++)probes.push_back({i,-1});
    assert(bits.size()==probes.size());
    for(int a=0;a<35;a++)for(int b=0;b<a;b++)for(int c=0;c<b;c++)for(int d=0;d<c;d++){
        auto v=bits[a]&bits[b]&bits[c]&bits[d];
        if(v.count()==K)cert[v._Find_first()/K].push_back((1ULL<<a)|(1ULL<<b)|(1ULL<<c)|(1ULL<<d));
    }
    for(auto& v:cert)assert(v.size()==90);
    int code=go(all,10,0);
    fprintf(stderr,"code %d plans %zu sets %zu\n",code,nodes.size(),known.size());
    assert(code==0);printf("[");bool comma=false;
    for(auto t:nodes){printf("%s[%d,%d,%d,%d]",comma?",":"",t[0],t[1],t[2],t[3]);comma=true;}
    puts("]");
}
