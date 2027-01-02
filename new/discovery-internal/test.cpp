#include "dispatch.h"
#include <bits/stdc++.h>
using actors::State;
using actors::Controller;
using U=uint8_t;
std::vector<U> file(std::string filename){
    std::ifstream f(filename,std::ios::binary);assert(f);
    return {std::istreambuf_iterator<char>(f),{}};
}
struct Slot{U x,z;};
Slot motion[8][256],chart[16][48][10];
U bank[256][4320];
// 19 ternary reads require 38 bits.
struct Record {
    uint64_t bits=0;
    void move(int){}
    int read(int){int a=bits&3;bits>>=2;return a;}
};
struct Instrument{
    Slot slot[10];int hidden,t=0,b=0;Record tape;
    void init(State s){
        for(int i=0;i<10;i++){
            Slot q=chart[s.r][s.g][i];q.z^=s.slot[i]>>4;
            slot[s.slot[i]&15]=q;
        }
    }
    void check(State s){
        Instrument other;other.init(s);
        assert(!memcmp(slot,other.slot,sizeof slot));
    }
    void move(int a){
        ++t;assert(a<8&&t<=6);
        for(auto& v:slot){
            Slot w=motion[a][v.x];v={w.x,U(w.z^v.z)};
        }
    }
    int read(int k){
        assert(k<10&&b<19);auto [x,z]=slot[k];
        int y=bank[x][hidden];if(z)y=2-y;
        tape.bits|=uint64_t(y)<<(2*b++);return y;
    }
};
int main(int argc,char**argv){
    auto raw=file("packed.bin");Controller c(raw.data());
    std::ifstream f("fixture.bin",std::ios::binary);f.read((char*)motion,sizeof motion);f.read((char*)chart,sizeof chart);assert(f);
    std::ifstream("bank.bin",std::ios::binary).read((char*)bank,sizeof bank);
    std::mt19937 rng(431);
    if(argc==1){
        int fails=0;
        for(int r=0;r<16;r++)for(int g=0;g<48;g++){
            int peak=0,reads=0;
            for(int i=0;i<4320;i++){
                State s;s.r=r;s.g=g;
                std::shuffle(s.slot,s.slot+10,rng);
                for(U &x:s.slot)x|=rng()&16;
                Instrument d;d.init(s);d.hidden=i;
                State wrong=s;for(U &x:wrong.slot)x&=15;
                int y=c.run(s,d);assert(y==i);d.check(s);
                assert(s.r&&d.t<=5+(r==0));
                peak+=(d.t+d.b==24+(r==0));reads+=d.b;
                fails+=c.run(wrong,d.tape)!=i;
            }
            assert(peak==16&&reads==49680);
        }
        assert(fails);
        std::cout<<"3317760 physical identifications verified, ignoring incoming sign fails "<<fails<<"\n";
    }
    int n=200000;std::vector<Record> tape[2];int64_t sum=0;
    State s;Instrument d;d.init(s);
    for(int i=0;i<n;i++){
        int x=rng()%4320;sum+=x;
        for(int j=0;j<2;j++){
            State cold;Instrument fresh;
            if(!j)fresh.init(cold);
            Instrument &m=j?d:fresh;State &z=j?s:cold;
            m.hidden=x;m.t=m.b=0;m.tape={};
            int y=c.run(z,m);assert(x==y);m.check(z);
            tape[j].push_back(m.tape);
        }
    }
    std::cout<<"stream "<<n<<" checksum "<<sum<<" carry "<<sizeof(State)<<"\n";
    if(argc>1){
        using clock=std::chrono::steady_clock;
        for(int k=0;k<12;k++)for(int l=0;l<2;l++){
            int j=l^(k&1);int64_t answer=0;State a;
            auto t=clock::now();
            for(auto q:tape[j]){
                if(!j)a=State{};
                answer+=c.run(a,q);
            }
            double ns=std::chrono::duration<double,std::nano>(clock::now()-t).count()/n;
            assert(answer==sum);
            std::cout<<k<<" "<<j<<" "<<ns<<"\n";
        }
    }
}
