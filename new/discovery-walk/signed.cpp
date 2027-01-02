#include "graph.h"
using Key=__uint128_t;
struct Path{
    U lo,hi,last;
    U label;
    unsigned word;
    unsigned tail;
    S bank()const{return {lo,hi,last};}
    bool operator<(const Path&b)const{
        if(label!=b.label)return label<b.label;
        if(tail!=b.tail)return tail<b.tail;
        if(lo!=b.lo)return lo<b.lo;
        if(hi!=b.hi)return hi<b.hi;
        if(last!=b.last)return last<b.last;
        return word<b.word;
    }
};
using F=array<unsigned short,10>;
unsigned short change[8][2][512];
vector<Path> lists[2];
void grow(int sign,int n,unsigned w,const F&f,S a){
    if(!n){
        Key k=0;for(int x:f)k=k*512+x;
        lists[sign].push_back({a[0],a[1],a[2],U(k),w,unsigned(k>>64)});return;
    }
    for(int i=0;i<8;i++){
        F g;S b=a;
        for(int j=0;j<10;j++){
            g[j]=change[i][sign][f[j]];
            b=join(b,bitof[g[j]&255]);
        }
        grow(sign,n-1,(w<<3)|i,g,b);
    }
}
void make(int h,int s){
    F f;copy(init.begin(),init.end(),f.begin());
    vector<Path>&r=lists[s];r.clear();r.reserve(1ULL<<(3*h));
    grow(s,h,0,f,nodes[0].covered);
    sort(r.begin(),r.end());
    r.erase(unique(r.begin(),r.end(),[](const Path&a,const Path&b){
        return a.label==b.label&&a.tail==b.tail&&a.bank()==b.bank();
    }),r.end());
}
int main(int argc,char**argv){
    build();ifstream signs(argv[1]);
    for(auto&r:change)for(auto&z:r)for(auto&v:z)signs>>v;
    assert(signs);
    for(auto&r:change)for(int v=0;v<512;v++)assert(r[1][r[0][v]]==v);
    for(int h=6;h<=8;h++){
        #pragma omp parallel for num_threads(2)
        for(int s=0;s<2;s++)make(h,s);
        auto &A=lists[0],&B=lists[1];
        U pairs=0,hits=0;size_t j=0;
        for(auto &a:A){
            auto id=tie(a.label,a.tail);
            while(j<B.size()&&tie(B[j].label,B[j].tail)<id)j++;
            for(size_t k=j;k<B.size()&&tie(B[k].label,B[k].tail)==id;k++){
                pairs++;
                auto u=join(a.bank(),B[k].bank());
                if(count(u)<38)continue;
                // test the sign differences without presupposing a panel shape
                bool ok=true;
                for(int l=0;l<64&&ok;l++){
                    U missing=~0ULL;if(l==63)missing=(1ULL<<18)-1;
                    for(int t=0;t<3&&missing;t++)
                        for(U z=u[t];z&&missing;z&=z-1)
                            missing&=~difference[axes[64*t+__builtin_ctzll(z)]][l];
                    if(missing)ok=false;
                }
                if(ok){
                    ++hits;
                    cout<<oct<<setfill('0')<<setw(h)<<a.word;
                    for(int p=0;p<h;p++)cout<<((B[k].word>>(3*p))&7);
                    cout<<dec<<"\n";
                }
            }
        }
        cerr<<h*2<<" "<<A.size()<<" "<<B.size()<<" "<<pairs<<" "<<hits<<endl;
    }
}
