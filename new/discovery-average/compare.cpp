// The identical physical device model and binary interface are included by compare.sh.
#include "instrument.h"
int main(int argc,char**argv){
    constexpr int n=500000;
    std::ifstream f("fixture.bin",std::ios::binary);f.read((char*)motion,sizeof motion);f.read((char*)chart,sizeof chart);assert(f);
    std::ifstream b("bank.bin",std::ios::binary);b.read((char*)bank,sizeof bank);assert(b);
    auto old=file(argv[1]),best=file("packed.bin");
    Controller c[2]={Controller(old.data()),Controller(best.data())};
    std::mt19937 rng(72391);std::vector<int> bankId;
    int64_t checksum=0;
    for(int i=0;i<n;i++){
        unsigned x;do{x=rng();}while(x>=UINT_MAX-(UINT_MAX%4320));
        bankId.push_back(x%4320);checksum+=bankId.back();
    }
    std::vector<Record> tapes[2];
    for(int j=0;j<2;j++){
        State s;Instrument d;d.init(s);int64_t turns=0,reads=0;
        for(int x:bankId){
            d.hidden=x;d.t=d.b=0;d.tape={};
            int y=c[j].run(s,d);assert(y==x);
            tapes[j].push_back(d.tape);
            turns+=d.t;reads+=d.b;
        }
        std::cout<<"sample "<<j<<" "<<n<<" "<<reads<<" "<<turns<<" "<<checksum<<"\n";
    }
    using clock=std::chrono::steady_clock;
    for(int k=-2;k<20;k++)for(int l=0;l<2;l++){
        int j=l^(k&1);State s;int64_t ans=0;
        auto t=clock::now();
        for(auto tape:tapes[j])ans+=c[j].run(s,tape);
        auto ns=std::chrono::duration<double,std::nano>(clock::now()-t).count()/n;
        assert(ans==checksum);
        if(k>=0)std::cout<<k<<" "<<j<<" "<<ns<<"\n";
    }
}
