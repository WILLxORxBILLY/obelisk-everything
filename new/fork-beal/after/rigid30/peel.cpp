// Two terminal products on a specified support. C++17, assertions required.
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
long long tries,dirs,planes;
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
// For c=4 the comparison modulo c fixes the bottom two bits.
// In the chosen plane u,v the four outputs must sum to 4.
bool cosets(int c,int u,int v,int a,int b){
    for(int i=0;i<n;i++){
        int x=order0[i],p=vals[x],w=u^v;
        bool valid=false;
        for(int j=0;j<8;j++)if(p>>j&1){
            int l=vals[x^u]&lift[c][1<<(j^a)];
            int r=vals[x^v]&lift[c][1<<(j^b)];
            int t=vals[x^w]&lift[c][1<<(j^a^b)];
            if(tab[tab[l][r]][t]>>(j^c)&1){valid=true;break;}
        }
        if(!valid)return false;
    }
    return true;
}
int trial(int a,int b,int &directions){
    int m=0;
    for(int x=0;x<n;x++){
        int t[]={f[x],f[x^a],f[x^b],f[x^a^b]};
        vals[x]=solve4(t);
        assert(vals[x]);
    }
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
        if(n==N)assert(c==4); // verified for these data, no general restriction
        dirs++;directions=k;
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
int parity(int a,int b){
    int mask=0;
    for(int x=0;x<n&&mask!=3;x++){
        int t=f[x],u=f[x^a],v=f[x^b],w=f[x^a^b];
        if(t>=0&&u>=0&&v>=0&&w>=0)mask|=1<<(t^u^v^w);
    }
    return mask;
}
int main(){
    prepare();
    // Dense positive and reversed controls. Alter one entry of the earlier product.
    n=4; f[0]=f[1]=f[2]=0;f[3]=1;
    int d=0;
    assert(parity(1,2)==2 && trial(0,0,d)==1);
    f[3]=0;
    assert(parity(1,2)==1 && trial(0,0,d)==0);
    for(int m=0;m<16;m++){
        int t[4];for(int i=0;i<4;i++)t[i]=m>>i&1;
        assert(__builtin_popcount(solve4(t))==1-__builtin_parity(m));
    }
    cout<<"form,a,b,directions,plane_tests,passed\n";
    for(auto name:{"Four","Link4"}){
        int k;cin>>n>>k;
        assert(cin&&n==1024&&k>0&&k<=n);
        fill_n(f,n,-1);
        while(k--){int x,s;cin>>x>>s;assert(cin&&0<=x&&x<n&&f[x]<0&&(s==0||s==1));f[x]=s;}
        tries=dirs=planes=0;
        int mixed=0;
        auto test=[&](int a,int b){
            planes++;int d=0;auto before=tries;
            int p=trial(a,b,d);
            cout<<name<<","<<a<<","<<b<<","<<d<<","<<tries-before<<","<<p<<"\n";
            assert(!p);
        };
        for(int a=0;a<n;a++)test(a,0);
        for(int a=1;a<n;a++)for(int b=a+1;b<n;b++)if(b<(a^b)){
            int h=parity(a,b);
            if(h==1)test(a,b);
            else {assert(h==3);mixed++;}
        }
        cerr<<name<<" mixed "<<mixed<<" even "<<planes-n<<" tested "<<planes
            <<" slope survivors "<<dirs<<" coset trials "<<tries<<" final 0\n";
    }
}
