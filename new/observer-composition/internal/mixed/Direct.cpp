// Independent minimax bound for rank four. No symmetry reduction and
// no precomputed certificates. Charge only misses and role answers.
#include <bit>
#include <bitset>
#include <vector>
#include <cassert>
#include <cstdio>
#include <unordered_map>
#include <utility>
#include <algorithm>
using namespace std;
using Set=bitset<280>;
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
        if(a.any() && a!=U){splits.emplace_back(U^a,a);splits.emplace_back(a,U^a);}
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
            if(s!=6)continue;
            for(int u=1;u<16;u++){
                Z[u][h]=y[u];
                for(int a=1;a<u;a++)D[u*16+a][h]=y[u]^y[a]^y[u^a];
            }
            h++;
        }
    }
    assert(h==280);
    for(auto d:D)if(d.any()&&find(pol.begin(),pol.end(),d)==pol.end())pol.push_back(d);
    for(auto z:Z)if(z.any())role.push_back(z);
    assert(pol.size()==35&&role.size()==15);
    Set all;all.set();
    int bound=lower(all,7);
    printf("Relaxed weighted lower bound %d on %zu trial sets\n",bound,known.size());
    assert(bound==7);
}
