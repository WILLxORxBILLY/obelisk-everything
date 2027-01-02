// Three-product test on actual reduced projections. Based on rigid30/peel.cpp.
#include <cassert>
#include <iostream>
#include <algorithm>
using namespace std;
#ifdef NDEBUG
#error keep assertions on
#endif
constexpr int N=1024;
int f[N], vals[N], order0[N], sl[N];
int n,tab[256][256],lift[8][256];
long long tries,dirs;
void prepare(){
    // Nonempty and empty sets of triples as eight-bit masks.
    for(int i=1;i<256;i++)for(int j=1;j<256;j++)
        for(int a=0;a<8;a++)for(int b=0;b<8;b++)
            if((i>>a&1)&&(j>>b&1)) tab[i][j]|=1<<(a^b);
    for(int c=1;c<8;c++)for(int i=1;i<256;i++)for(int j=0;j<8;j++)
        if(i>>j&1)lift[c][i]|=(1<<j)|(1<<(j^c));
}
// Determine possible predecessor triples (u,v,p). The removed product
// contributes s1*s2 on the observed words, cancelled on both sides.
int solve4(int t[4]){
    int h=0;
    for(int j=0;j<8;j++){
        int u=j&1,v=j/2&1,p=j/4;
        bool ok=true;
        for(int s=0;s<4;s++){
            int pred=p^((s&1)&v)^((s>>1)&u)^(u&v);
            if(t[s]>=0&&pred!=t[s])ok=false;
        }
        if(ok)h|=1<<j;
    }
    return h;
}
// A possible third gate needs a nonzero column with >=3 compatible displacements.
bool third(unsigned T[64]){
    int ord[64],k=0;
    for(int z=1;z<=32;z++)for(int i=0;i<64;i++)
        if(__builtin_popcount(T[i])==z)ord[k++]=i;
    assert(k==64);
    auto extract=[](unsigned &A){
        int y=__builtin_ctz(A);
        A&=A-1;
        return y;
    };
    for(int c=1;c<32;c++){
        int possible=0;
        for(int v=1;v<64;v++){
            unsigned mask=~0u;
            for(int i=0;i<64&&mask;i++){
                unsigned s=0,a=T[ord[i]];
                while(a){
                    int j=extract(a);
                    unsigned b=T[ord[i]^v];
                    while(b){
                        int h=j^extract(b);
                        s|=(1u<<h)|(1u<<(h^c));
                    }
                }
                mask&=s;
            }
            if(mask && ++possible>=3)return true;
        }
    }
    return false;
}
long long penult;
bool cosets(int c,int u,int v,int a,int b){
    unsigned T[64];
    int m=u&-u,d=v&m?v^u:v;
    m|=d&-d;
    int k=0;
    for(int x=0;x<256;x++)if(!(x&m)){
        unsigned t=0;
        for(int j=0;j<8;j++)if(vals[x]>>j&1){
            for(int r=0;r<2;r++)for(int s=0;s<2;s++){
                if((vals[x^u]>>(j^a^(c*s))&1)&&
                   (vals[x^v]>>(j^b^(c*r))&1)&&
                   (vals[x^u^v]>>(j^a^b^(c*(1^r^s)))&1)){
                    t|=1u<<(4*(j^(c*(r&s)))+r+2*s);
                }
            }
        }
        if(!t)return false;
        T[k++]=t;
    }
    assert(k==64);
    penult++;
    return third(T);
}
int trial(int a,int b){
    int m=0;
    n=256;
    int t0=0;
    int mask=(a&-a); int d=b&mask?(b^a):b; mask|=(d&-d);
    for(int x=0;x<1024;x++)if(!(x&mask)){
        int t[]={f[x],f[x^a],f[x^b],f[x^a^b]}; if(t[3]>=0)t[3]^=1;
        int v=solve4(t);if(!v)return -1;vals[t0++]=v;
    }
    assert(t0==n);
    for(int z:{1,2,4,8})for(int x=0;x<n;x++)
        if(__builtin_popcount(vals[x])==z)order0[m++]=x;
    assert(m==n);
    int pass=0;
    for(int c=1;c<8;c++){
        int list[N],k=0;
        for(int v=1;v<n;v++){
            int mask=255;
            for(int i=0;i<n&&mask;i++){
                int x=order0[i];
                mask&=lift[c][tab[vals[x]][vals[x^v]]];
            }
            sl[v]=mask;
            if(mask)list[k++]=v;
        }
        if(k<2)continue;
        dirs++;
        for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){
            int u=list[i],v=list[j],w=u^v;
            if(v>=w||!sl[w])continue;
            for(int z=0;z<8;z++)if(z<(z^c)&&(sl[u]>>z&1))
                for(int t=0;t<8;t++)if(t<(t^c)&&(sl[v]>>t&1)&&(sl[w]>>(z^t)&1)){
                    tries++;
                    if(cosets(c,u,v,z,t))pass++;
                }
        }
    }
    return pass;
}
int main(){
    prepare();
    // Positive four-pair control on a full cube. Reverse one corner.
    for(int i=0;i<256;i++)vals[i]=1<<(4*__builtin_parity(i&(i>>1)&85));
    assert(cosets(4,1,2,0,0));
    vals[0]=16;
    assert(!cosets(4,1,2,0,0));
    for(int i=0;i<16;i++){
        int t[4];for(int j=0;j<4;j++)t[j]=(i>>j)&1;
        assert(__builtin_popcount(solve4(t))==1-__builtin_parity(i));
    }
    cout<<"id,occupied,planes,columns,trials,penultimate,third\n";
    for(int id=95;id<=100;id++){
        int p;
        cin>>p;
        assert(cin && p==id);
        int occ=0;
        for(int &x:f){
            cin>>x;
            assert(cin && x>=-1 && x<=1);
            occ+=x>=0;
        }
        int plane=0,cnt=0;
        dirs=tries=penult=0;
        for(int a=1;a<1024;a++)for(int b=a+1;b<1024;b++)if((a^b)>b){
            int h=trial(a,b);
            if(h<0)continue;
            plane++;cnt+=h;
        }
        cout<<p<<","<<occ<<","<<plane<<","<<dirs<<","<<tries<<","<<penult<<","<<cnt<<"\n";
        assert(!cnt);
    }
}
