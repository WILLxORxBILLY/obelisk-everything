// Connected, positive-closed subsets on the six installed bits. No symmetry pruning.
#include <array>
#include <bit>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <map>
#include <tuple>
#include <unordered_set>
#include <vector>
using M=uint64_t;
using namespace std;
M N[64],whole;
M bit(int i){ return M(1)<<i; }
int pull(M& a){int i=countr_zero(a);a&=a-1;return i;}
M close(M S,int i) {
    M q=bit(i);
    while(q){
        int a=pull(q);
        M b=S & N[a];
        S|=bit(a);
        while(b)q|=bit(a^pull(b));
        q&=~S;
        if((S|q)==whole)return whole;
    }
    return S;
}
void check(int n,int *B){
    whole=n==64?~M(1):bit(n)-2;
    for(auto &v:N)v=0;
    for(int i=1;i<n;++i){
        int mask=0;for(int j=0;(1<<j)<n;j++)if((i>>j)&1)mask^=B[j];
        for(int j=1;j<n;j++)if(popcount(unsigned(mask&j))%2)N[i]|=bit(j);
        assert(popcount(N[i])==n/2);
    }
    vector<M> todo;
    unordered_set<M> seen;
    auto add=[&](M A){if(seen.insert(A).second)todo.push_back(A);};
    for(int i=1;i<n;i++)add(bit(i));
    map<tuple<int,int,int>,int> types;
    int best=0; M witness=0;
    for(size_t k=0;k<todo.size();++k){
        M S=todo[k],ss=S,cand=0;
        if(S==whole)continue;
        int deg=popcount(N[countr_zero(S)]&S);
        while(ss){
            int j=pull(ss);cand|=N[j];assert(popcount(N[j]&S)==deg);
            M n=N[j]&S;
            while(n)assert(S&bit(j^pull(n)));
        }
        cand&=~S;
        int peak=0;
        while(cand){
            int a=pull(cand);
            peak=max(peak,popcount(N[a]&S));
            add(close(S,a));
        }
        ++types[{popcount(S),deg,peak}];
        assert(n==16 ? 3*peak>=2*deg : 4*peak>=3*deg);
        if(n==16 ? 2*deg==3*peak : 3*deg==4*peak){++best;witness=S;}
    }

    for(auto [t,count]:types){
        auto [s,d,w]=t;cout<<n<<','<<s<<','<<d<<','<<w<<','<<count<<'\n';
    }
    cerr<<n<<" states, "<<todo.size()<<" connected closures with singletons and whole. "<<best<<" sharp. Witness "<<witness<<'\n';
}
int main(){
    int B6[]={36,20,11,4,2,1},B4[]={2,1,8,4};
    cout<<"ambient,size,degree,maxOutside,number\n";
    check(4,B4);check(16,B4);check(64,B6);
}
