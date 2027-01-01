// Complete rank sweep, GF(2). Bit i in a column is the response at signed class i.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using V = __uint128_t;
using std::array;
constexpr int N = 85;
constexpr V one = (V(1) << N) - 1;
struct Basis {
    V p[N] = {};
    int count = 0;
    static int top(V x) {
        auto high = uint64_t(x>>64);
        return high ? 127-__builtin_clzll(high) : 63-__builtin_clzll(uint64_t(x));
    }
    void add(V x) {
        while(x) {
            int k = top(x);
            if (!p[k]) { p[k]=x; ++count; return; }
            x ^= p[k];
        }
    }
    V reduce(V x) const {
        for (int i=N-1;i>=0;i--) if ((x>>i)&1) x ^= p[i];
        return x;
    }
};
struct Slice {
    V now;
    V q[10]; // z, o_i z, and successor z at the five fixed offers
    V d[4];  // differences from E
};
int main() {
    int o[N],z[N],done[N],sign[N],dst[N][5],free_at[5];
    for (int &k:free_at) std::cin >> k;
    for (int i=0;i<N;i++) {
        std::cin>>o[i]>>z[i]>>done[i]>>sign[i];
        for(int& t:dst[i]) std::cin>>t;
    }
    assert(std::cin);
    V grades[4]={}, out[5][13]={};
    for(int i=0;i<N;i++) {
        for(int b=0;b<4;b++) if(o[i]>>b&1) grades[b]|=V(1)<<i;
        for(int a=0;a<5;a++) {
            int k=dst[i][a];
            int y=o[k]+256*(k!=i)+512*done[i]+1024*sign[i]+2048*done[k]+4096*sign[k];
            for(int b=0;b<13;b++) if(y>>b&1) out[a][b]|=V(1)<<i;
        }
    }
    Basis Q,D;
    Q.add(one); D.add(one);
    for(V x:grades) for(V y:grades) Q.add(x&y);
    for(int a=0;a<5;a++) for(int b=0;b<13;b++) {
        Q.add(out[a][b]);
        if(a!=4) D.add(out[a][b]^out[4][b]);
    }
    Slice T[4][32];
    V pair[4][4][32][32];
    for(int b=0;b<4;b++) for(int m=0;m<32;m++) {
        auto& t=T[b][m];
        V next[5]={};
        int bit[N];
        t.now=0;
        for(int i=0;i<N;i++) {
            bit[i]=z[i]>>b&1;
            for(int r=0;r<5;r++) if(o[i]==free_at[r]) bit[i]^=(m>>r)&1;
            t.now |= V(bit[i])<<i;
        }
        for(int i=0;i<N;i++) for(int a=0;a<5;a++) next[a]|=V(bit[dst[i][a]])<<i;
        t.q[0]=Q.reduce(t.now);
        for(int j=0;j<4;j++) t.q[1+j]=Q.reduce(t.now&grades[j]);
        for(int a=0;a<5;a++) t.q[5+a]=Q.reduce(next[a]);
        for(int a=0;a<4;a++) t.d[a]=D.reduce(next[a]^next[4]);
        for(int j=0;j<b;j++) for(int h=0;h<32;h++)
            pair[b][j][m][h]=Q.reduce(t.now&T[j][h].now);
    }
    std::vector<unsigned char> results;
    results.reserve(2<<20);
    int selection[4]={};
    auto visit=[&](auto&& self,int b,Basis q,Basis d)->void {
        auto q0=q, d0=d;
        for(int m=0;m<32;m++) {
            q=q0; d=d0;
            selection[b]=m;
            for(auto x:T[b][m].q) q.add(x);
            for(auto x:T[b][m].d) d.add(x);
            for(int j=0;j<b;j++) q.add(pair[b][j][m][selection[j]]);
            if(b!=3) self(self,b+1,q,d);
            else {
                results.push_back(q.count-9);
                results.push_back(d.count-1);
            }
        }
    };
    visit(visit,0,Q,D);
    assert(results.size()==(2<<20));
    std::cout.write(reinterpret_cast<const char*>(results.data()),results.size());
}
