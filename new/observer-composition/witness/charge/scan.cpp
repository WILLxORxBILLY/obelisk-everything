// Independent finite exclusion of a nonsingular anisotropic read kernel.
// Each quadratic is a 55-bit mask: 45 off-diagonal pairs, then 10 singles.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>

#ifdef NDEBUG
#error Assertions must run.
#endif

using Word=std::uint64_t;
using Counts=std::map<int,int>;
int high(Word a){return 63-__builtin_clzll(a);}
int par(Word a){return __builtin_parityll(a);}
int mul(int a,int b){
    int x=0;
    for(;b;b>>=1,a=(a<<1)^((a>>5)*67))
        if(b&1) x^=a;
    return x;
}

Word row(int site,int y){
    Word u=y|(mul(site,y)<<4);
    Word a=u<<45;
    int k=0;
    for(int i=0;i<10;i++)
        for(int j=i+1;j<10;j++,k++)
            a|=((u>>i)&(u>>j)&1)<<k;
    return a;
}

bool insert(Word t,Word p[]){
    while(t){
        int h=high(t);
        if(!p[h]){p[h]=t;return true;}
        t^=p[h];
    }
    return false;
}

int polarRank(Word u){
    Word b[10]={},p[10]={};
    int k=0,r=0;
    for(int i=0;i<10;i++)
        for(int j=i+1;j<10;j++,k++)
            if((u>>k)&1){b[i]|=1<<j;b[j]|=1<<i;}
    for(Word t:b)r+=insert(t,p);
    return r;
}

int main(){
    // A graph is a zero graph iff the four basis vectors and six pair
    // sums have charge zero, since the restriction is quadratic.
    int ys[10]={1,2,4,8,3,5,9,6,10,12};
    Word rows[64][10];
    for(int i=0;i<64;i++)
        for(int q=0;q<10;q++)rows[i][q]=row(i,ys[q]);

    Counts dims,ranks,zeros,full;
    int total=0;
    // Site labels 0 and 1 are two chosen zero graphs after normalization.
    for(int a=2;a<62;a++)for(int b=a+1;b<63;b++)for(int c=b+1;c<64;c++){
        Word p[55]={},basis[55]={};
        for(int j:{0,1,a,b,c})for(Word t:rows[j])insert(t,p);
        int d=0;
        for(int h=0;h<55;h++)if(!p[h]){
            Word t=Word(1)<<h;
            for(int i=h+1;i<55;i++)if(par(t&p[i]))t^=Word(1)<<i;
            for(Word v:p)assert(!par(t&v));
            basis[d++]=t;
        }
        assert(d>=5 && d<=8);
        ++dims[d];
        Word sol=0;
        // Reflected Gray traversal of all nonzero solutions.
        for(int s=1;s<(1<<d);s++){
            sol^=basis[__builtin_ctz(s)];
            total++;
            int r=polarRank(sol);
            ranks[r]++;
            if(r!=10)continue;
            int z=0;
            for(int j=0;j<64;j++){
                int q=0;
                while(q<10&&!par(sol&rows[j][q]))q++;
                z+=q==10;
            }
            assert(z>=5);
            zeros[z]++;
            if(z<9)continue;
            int good=0;
            for(int j=0;j<64;j++){
                int weight=0;
                for(int y=1;y<16;y++)weight+=par(sol&row(j,y));
                if(weight==0||weight==8||weight==12)good++;
            }
            full[good]++;
            assert(good<63);
        }
    }
    assert(total==1502020);
    assert((dims==Counts{{5,29960},{6,7240},{7,320},{8,300}}));
    assert(ranks[10]==178460);
    assert((zeros==Counts{{5,170860},{6,6480},{9,1120}}));
    assert((full==Counts{{36,1120}}));
    std::cout<<total<<" nonzero solutions with multiplicity\n";
    auto print=[](const char* name,const Counts& m){
        std::cout<<name;
        for(auto [k,v]:m)std::cout<<" "<<k<<"="<<v;
        std::cout<<"\n";
    };
    print("Nullity",dims);
    print("Polar rank",ranks);
    print("Zero graphs for nonsingular forms",zeros);
    print("Graphs passing weight test when >=9 are zero",full);
}
