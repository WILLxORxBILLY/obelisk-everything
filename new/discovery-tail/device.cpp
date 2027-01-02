#include "instrument.h"
int counts[90][26][90],actual[26][90];
int main(){
 auto raw=file("packed.bin");Controller c(raw.data());
 std::ifstream f("fixture.bin",std::ios::binary);f.read((char*)motion,sizeof motion);f.read((char*)chart,sizeof chart);assert(f);
 std::ifstream b("bank.bin",std::ios::binary);b.read((char*)bank,sizeof bank);assert(b);
 std::ifstream in("expected");int r,t,g,n,wrong=0,cases=0,checked=0,hits=0;
 while(in>>r>>t>>g>>n)counts[r][t][g]=n;
 std::mt19937 rng(819);
 for(r=0;r<90;r++)for(g=0;g<48;g++){
    std::memset(actual,0,sizeof actual);
    bool measured=false;
    for(int i=0;i<4320;i++){
       State s;s.r=r;s.g=g;std::shuffle(s.slot,s.slot+10,rng);
       for(U&x:s.slot)x|=rng()&16;
       Instrument d;d.init(s);d.hidden=i;
       State bad=s;for(U&x:bad.slot)x&=15;
       assert(c.run(s,d)==i);d.check(s);
       assert(s.r&&s.r<90&&d.t+d.b<=24+(r==0));
       wrong+=c.run(bad,d.tape)!=i;cases++;
       actual[d.t][s.r]++;measured|=counts[r][d.t][s.r]>0;
       if(r&&d.t==8)hits++;
    }
    if(measured){assert(!std::memcmp(actual,counts[r],sizeof actual));checked++;}
 }
 assert(checked==88*48&&wrong>0);
 std::cout<<cases<<" signed trials, "<<checked<<" recurrent presentations, "<<hits<<" eighth turns in unweighted warm sweep, "<<wrong<<" sign ablation failures\n";
}
