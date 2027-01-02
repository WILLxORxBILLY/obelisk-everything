// Reverse breadth-first search. Each input edge carries an alignment from
// the post-hit graph to its representative. Reverse it on both marked masks.
// We need only aperture sizes 0,1,2,3,8. Equality at 3 and 8 forces equality
// for the intermediate budgets by monotonicity.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <deque>
#include <iostream>
#include <vector>

using namespace std;
using Mask = uint8_t;
struct Step {
    int origin;
    Mask i,j;
    array<Mask,256> back;
};
int n;
vector<vector<Step>> incoming;
inline int addr(int chart, int support, int writable){
    return (chart << 16) + (support << 8) + writable;
}
int main(){
    ios::sync_with_stdio(false);
    cin >> n;
    assert(n == 1242);
    incoming.resize(n);
    for (int u=0; u<n; ++u){
        int m;cin>>m;
        for(int t=0;t<m;++t){
            int i,j,v;
            cin>>i>>j>>v;
            Step step;step.origin=u;step.i=1<<i;step.j=1<<j;
            array<int,8> inv{};
            for(int k=0;k<8;++k){int a;cin>>a;inv[a]=k;}
            step.back[0]=0;
            for(int a=1;a<256;++a)
                step.back[a]=step.back[a&(a-1)] | (1 << inv[__builtin_ctz(a)]);
            incoming[v].push_back(step);
        }
    }
    assert(cin);
    constexpr Mask infinity=255;
    vector<Mask> d(n<<16,infinity);
    deque<int> queue;
    for(int u=0;u<n;++u)for(int j=0;j<8;++j)for(int a=0;a<256;++a){
        if (__builtin_popcount(a)>3 && a!=255) continue;
        int x=addr(u,1<<j,a);d[x]=0;queue.push_back(x);
    }
    while(!queue.empty()){
        int x=queue.front();queue.pop_front();
        int u=x>>16,c=(x>>8)&255,a=x&255;
        assert(d[x]<254);
        for(const auto &step: incoming[u]){
            int b=step.back[a];
            if(!(b&step.j))continue;
            int h=step.back[c];
            if(h&step.j)h^=step.i;
            int y=addr(step.origin,h,b);
            if(d[y]==infinity){
                d[y]=d[x]+1;queue.push_back(y);
            }
        }
    }
    for(int u=0;u<n;++u)for(int c=1;c<256;++c){
        if(d[addr(u,c,255)]==infinity)continue;
        array<Mask,9> costs;
        costs.fill(infinity);
        for(int a=0;a<256;++a){
            int k=__builtin_popcount(a);
            costs[k]=min(costs[k],d[addr(u,c,a)]);
        }
        cout << u << ' ' << c;
        for(int k: {0,1,2,3,8})cout << ' ' << int(costs[k]);
        cout << '\n';
    }
}
