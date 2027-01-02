#pragma once
#include <cstdint>
#include <cstring>
namespace actors {
using byte=uint8_t;
struct State {
    byte r=0,g=0,slot[10]={0,1,2,3,4,5,6,7,8,9};
};
template<class T> T load(const byte *p){T x;std::memcpy(&x,p,sizeof x);return x;}
// Compiled for little endian. Load only trusted, hash-checked images.
struct Controller {
    const byte *start,*nodes,*ends,*perm,*compose,*decode;
    explicit Controller(const byte *p){
        start=p+12;nodes=start+load<uint32_t>(p);ends=nodes+load<uint32_t>(p+4);
        perm=ends+load<uint32_t>(p+8);compose=perm+384;decode=compose+2304;
    }
    // move(actor) turns all physical readers. read(slot) returns 0,1,2.
    template<class Device> int run(State &s, Device &d) const{
        auto pc=nodes+4*load<uint32_t>(start+s.r*4);
        int signs=0,hits=0;
        for(;;){
            unsigned u=load<uint32_t>(pc),a=u&255;
            if(a==0){
                auto end=ends+44*(u>>8);
                unsigned local=load<uint16_t>(end+12+signs*2);
                int ans=load<uint16_t>(decode+2*(4320*s.g+local));
                State next;next.r=end[0];next.g=compose[48*s.g+end[1]];
                for(int i=0;i<10;i++){
                    int k=end[i+2];next.slot[i]=s.slot[k&15]^(k&16);
                }
                s=next;
                return ans;
            }
            if(a>=32){
                d.move(perm[s.g*8+a-32]);pc+=4;
            }else{
                byte k=s.slot[a-1];int y=d.read(k&15);
                if(y==1)pc+=4;
                else{
                    signs|=((y>>1)^(k>>4))<<hits++;
                    pc+=4*(u>>8);
                }
            }
        }
    }
};
}
