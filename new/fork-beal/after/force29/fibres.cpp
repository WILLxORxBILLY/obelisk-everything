// Enumerate every kernel in RREF over F_2. Read the sorted active set.
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr unsigned n=10,N=1<<n;
unsigned K[6],S[64],I[231],piv[6],a[N],x[N],idx[N],Y[256];
uint64_t visited,pass,even,affine;
template<unsigned t> void check(){
    constexpr unsigned q=t+2,f=1<<t;
    ++visited;
    for(unsigned j=0;j<q;++j)
        for(unsigned i=0;i<1u<<j;++i) S[(1u<<j)+i]=S[i]^K[j];
    unsigned len=0;
    for(unsigned w:I){
        unsigned y=w^S[idx[w]];
        if(!a[y]){Y[len++]=y;x[y]=0;}
        if(++a[y]>f){for(unsigned h=0;h<len;++h)a[Y[h]]=0;return;}
        x[y]^=w;
    }
    ++pass;
    unsigned first=N;bool constant=true,linear=true;
    unsigned E[11]={},Z[11]={};
    for(unsigned h=0;h<len;++h){
        unsigned y=Y[h],r=a[y];a[y]=0;
        if(r!=f)continue;
        unsigned v=y+N,u=x[y];
        if(first==N)first=u;
        constant&=(first==u);
        while(v){
            unsigned j=__builtin_ctz(v);
            if(!E[j]){E[j]=v;Z[j]=u;break;}
            v^=E[j];u^=Z[j];
        }
        if(!v&&u)linear=false;
    }
    if(constant)++even;
    if(linear)++affine;
    if((t==2&&linear)||t==1){
        cout<<t;
        for(unsigned j=0;j<q;++j)cout<<' '<<K[j];
        cout<<'\n';
    }
}
template<unsigned t>void rec(unsigned j,unsigned mask){
    if(!j)return check<t>();
    --j;
    unsigned u=piv[j],freebits=(N-u*2)&~mask;
    for(unsigned c=freebits;;c=(c-1)&freebits){
        K[j]=u|c;rec<t>(j,mask);
        if(!c)break;
    }
}
template<unsigned t>void run(){
    for(unsigned m=1;m<N;++m)if(__builtin_popcount(m)==t+2){
        for(unsigned i=0,j=0;i<n;++i)if(m>>i&1)piv[j++]=1u<<i;
        for(unsigned w:I){
            idx[w]=0;
            for(unsigned j=0;j<t+2;++j)if(w&piv[j])idx[w]|=1u<<j;
        }
        rec<t>(t+2,m);
    }
    cerr<<t<<" visited "<<visited<<" fit "<<pass<<" affine "<<affine<<" constant "<<even<<'\n';
}
int main(int argc,char**argv){
    for(auto&v:I)if(!(cin>>v)||v>=N)return 2;
    assert(argc==2);
    switch(argv[1][0]){case '2':run<2>();break; case '1':run<1>();break;default:return 3;}
}
