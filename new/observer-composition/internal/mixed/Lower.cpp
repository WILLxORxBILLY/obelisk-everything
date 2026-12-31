// Independent minimax bound for rank four with an additional bit. Partial orbit reduction and
// no precomputed certificates. Charge only misses and role answers.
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
using Set=bitset<560>;
vector<Set> pol,role;
unordered_map<Set,int> known;
// An invertible change permutes admitted trials and both question families.
// Add equivalent cache entries only for the largest subproblems.
vector<array<unsigned short,560>> perm;
int lower(Set U,int cap) {
    if(U.count()<=1)return 0;
    if(U.count()==2)return 1;
    if(cap==1)return 1;
    auto s=known.find(U);
    if(s!=known.end() && s->second>=cap)return cap;
    if(cap>=4 && U.count()>=13) {
        // Canonicalize among permutations sending a chosen member to trial zero.
        // Even a partial orbit gives a sound representative.
        unsigned root=U._Find_first();
        vector<unsigned> ids;
        for(auto a=U._Find_first();a<U.size();a=U._Find_next(a))ids.push_back(a);
        auto orig=U;
        for(unsigned j=72*root;j<72*(root+1);j++){
            Set c;
            for(unsigned i:ids)c[perm[j][i]]=1;
            auto first=(c^U)._Find_first();
            if(first<c.size() && c[first])U=c;
        }
        auto t=known.find(U);
        if(t!=known.end() && t->second>=cap){known[orig]=cap;return cap;}
    }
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
    int h=0; Set m;
    vector<Set> D(256),Z(16);
    for(int p=0;p<64;p++){
        int c[16]={},k=0;
        for(int i=1;i<16;i*=2)for(int j=2*i;j<16;j*=2,k++)
            if((p>>k)&1)for(int u=1;u<16;u++)c[u]^=!!(u&i)&&!!(u&j);
        for(int v=0;v<16;v++){
            int y[16]={};int s=0;
            for(int u=1;u<16;u++)s+=y[u]=c[u]^(popcount(unsigned(u&v))&1);
            if(s!=6)continue;
            for(int r=0;r<2;r++){m[h]=r;
            for(int u=1;u<16;u++){
                Z[u][h]=y[u];
                for(int a=1;a<u;a++)D[u*16+a][h]=y[u]^y[a]^y[u^a];
            }
            h++;}
        }
    }
    assert(h==560);
    for(auto d:D)if(d.any()&&find(pol.begin(),pol.end(),d)==pol.end())pol.push_back(d);
    for(auto z:Z)if(z.any())role.push_back(z);
    assert(pol.size()==35&&role.size()==15);
    for(int i=0;i<16;i++) role.push_back(m^Z[i]);
    // Build GL(4,2) on the 560 truth tables.
    vector<int> inv(65536,-1),tab;
    for(int i=0;i<560;i++){
        int word=0;for(int u=1;u<16;u++)word|=int(Z[u][i])<<u;
        inv[word]=i&~1;tab.push_back(word);
    }
    vector<vector<array<unsigned short,560>>> grp(560);
    for(int enc=0;enc<65536;enc++){
        int y[16]={},check=0;
        for(int i=0;i<16;i++){
            for(int j=0;j<4;j++)if(i>>j&1)y[i]^=enc>>(4*j)&15;
            check|=1<<y[i];
        }
        if(check!=65535)continue;
        array<unsigned short,560> a; int z=-1;
        for(int i=0;i<560;i++){
            int word=0;
            for(int j=1;j<16;j++)word|=((tab[i]>>y[j])&1)<<j;
            assert(inv[word]>=0); a[i]=inv[word]+(i&1);if(!a[i])z=i;
        }
        assert(z>=0);grp[z].push_back(a);
        for(auto& i:a)i^=1;
        grp[z+1].push_back(a);
    }
    for(auto& v:grp){assert(v.size()==72);for(auto& a:v)perm.push_back(a);}
    Set all;all.set();
    int bound=lower(all,7);
    printf("Relaxed weighted lower bound %d on %zu trial sets\n",bound,known.size());
    assert(bound==7);
}
