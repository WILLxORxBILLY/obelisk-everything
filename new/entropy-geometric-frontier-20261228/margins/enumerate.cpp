// All closed traversals using each six-bit context once, anchored at edge 0.
#include <iostream>
#include <cstdint>
#include <cassert>
using U=uint64_t;
U last[32],cost[64],total[33];
int path[64],best=-1;
void visit(int v,int depth,U used,U height,int matches) {
    if (depth==64){
        assert(v==0 && !height && used==~U(0));
        ++total[matches];
        if(matches>best){
            best=matches;
            std::cout << "best " << best << " ";
            for(int e:path) std::cout<<(e&1);
            std::cout<<std::endl;
        }
        return;
    }
    unsigned free=((~used>>v)&1) | (((~used>>(v+32))&1)<<1);
    if(!free)return;
    U tmp=last[v];
    if(free==3) last[v]=height;
    else matches+=height==last[v];
    if(free&1) {path[depth]=v;visit(v/2,depth+1,used|(U(1)<<v),height+cost[v],matches);}
    if(free&2) {path[depth]=v+32;visit(v/2+16,depth+1,used|(U(1)<<(v+32)),height+cost[v+32],matches);}
    last[v]=tmp;
}
int main(){
    for(int e=0;e<64;++e) {
        int s=1-2*__builtin_parity(e&45);
        int q=__builtin_parity(e&5)+2*(e>>5);
        int r=__builtin_parity(e&17)+2*__builtin_parity(e&34);
        // Counts at each digit lie in [-8,8]. Equality mod 2^64 is exact.
        cost[e]=s*((U(1)<<(8*q))+(U(1)<<(32+8*r)));
    }
    visit(0,1,1,cost[0],0);
    U n=0;
    for(int i=0;i<=best;++i){std::cout<<"inventory "<<i<<" "<<total[i]<<"\n";n+=total[i];}
    assert(n==(U(1)<<26));
    std::cout<<"all "<<n<<"\n";
}
