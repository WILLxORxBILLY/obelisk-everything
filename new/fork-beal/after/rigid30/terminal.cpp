// Verify the obstructions for all singleton multiplicities. C++17.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#ifdef NDEBUG
#error keep assertions enabled
#endif
using namespace std;
constexpr int N=1024;
int n, f[N], paritySet[N][N], line[16], triples[N], order0[N], sums[256][256], lift[8][256];
long long graph[3],counts[3][3];
int quad(int x){return __builtin_parity((x>>1)&x&5);}
int high(int a){return 1<<(31-__builtin_clz(a));}

// Can a four-space have a fixed second difference for every plane?
int flat4(int k=0,int pivots=0,int begin=1){
    if(k==4)return 1;
    int total=0;
    for(int p=begin;p<n;p*=2)for(int a=p;a<2*p;a++)if(!(a&pivots)){
        bool ok=true;
        for(int b=0;b<(1<<k)&&ok;b++)for(int c=1;c<(1<<k);c++)
            if(paritySet[a^line[b]][line[c]]==3){ok=false;break;}
        if(!ok)continue;
        for(int b=0;b<(1<<k);b++)line[b+(1<<k)]=a^line[b];
        total+=flat4(k+1,pivots+p,p*2);
    }
    return total;
}
// Graph of a last plane in E x S. S uses p quadratic pairs.
// Only projections within the minimal nonsingular envelope are required.
void test(int a,int b,int A,int B,int p){
    graph[p]++;
    int pivot=high(b);
    pivot|=high((pivot&a)?a^b:a);
    int m=0;
    for(int i=0;i<n;i++)if(!(i&pivot))for(int j=0;j<(1<<(2*p));j++){
        int t[]={f[i],f[i^a],f[i^b],f[i^a^b]};
        for(int s=0;s<4;s++)if(t[s]>=0){
            int y=j^((s&1)?A:0)^((s&2)?B:0);
            t[s]^=quad(y)^(s==3);
        }
        int mask=0;
        for(int k=0;k<8;k++){
            int u=k&1,v=k>>1&1,r=(k>>2)^(u&v);
            if((t[0]<0||t[0]==r)&&(t[1]<0||t[1]==(r^v))&&
               (t[2]<0||t[2]==(r^u))&&(t[3]<0||t[3]==(r^u^v)))mask|=1<<k;
        }
        if(!mask)return;
        assert(m<N);
        triples[m++]=mask;
    }
    // At least one uniquely determined triple, needed for the lifting argument.
    int size=0;
    for(int r:{1,2,4,8})for(int x=0;x<m;x++)
        if(__builtin_popcount(triples[x])==r)order0[size++]=x;
    assert(size==m && __builtin_popcount(triples[order0[0]])==1);
    // Unique terminal implies the penultimate feeds a factor.
    for(int c:{1,2,3,5,6,7}){
        int hits=0;
        for(int v=1;v<m;v++){
            int mask=255;
            for(int i=0;i<m&&mask;i++){
                int x=order0[i];
                mask&=lift[c][sums[triples[x]][triples[x^v]]];
            }
            if(mask)hits++;
            if(hits>=2)break;
        }
        counts[p][hits]++;
    }
}
int main(){
    for(int i=1;i<256;i++)for(int j=1;j<256;j++)
        for(int a=0;a<8;a++)for(int b=0;b<8;b++)
            if((i>>a&1)&&(j>>b&1))sums[i][j]|=1<<(a^b);
    for(int c=1;c<8;c++)for(int i=1;i<256;i++)for(int j=0;j<8;j++)
        if(i>>j&1)lift[c][i]|=(1<<j)|(1<<(j^c));
    int cases=0,k;
    while(scanf("%d%d",&n,&k)==2){
        assert((n==256||n==1024)&&k>n/2&&k<=n);
        fill_n(f,n,-1);
        while(k--){
            int x,t;int r=scanf("%d%d",&x,&t);
            assert(r==2&&x>=0&&x<n&&f[x]<0&&(t==0||t==1));
            f[x]=t;
        }
        fill_n(graph,3,0);for(auto& a:counts)fill_n(a,3,0);
        int hist[4]={};
        for(int a=1;a<n;a++)for(int b=a+1;b<n;b++)if(b<(a^b)){
            int h=0;
            for(int x=0;x<n&&h!=3;x++){
                int z=f[x],u=f[x^a],v=f[x^b],w=f[x^a^b];
                if(z>=0&&u>=0&&v>=0&&w>=0)h|=1<<(z^u^v^w);
            }
            hist[h]++;
            for(int i:{a,b,a^b})for(int j:{a,b,a^b})if(i!=j)paritySet[i][j]=h;
            if(h==3)continue;
            if(h!=1){
                test(a,b,0,0,0); // zero map
                test(a,b,0,1,1);test(a,b,1,0,1);test(a,b,1,1,1);
                // A two-dimensional isotropic image is needed only for
                // n=256. At n=1024 every non-mixed plane has h==1.
                assert(n==256);test(a,b,1,4,2);
            }
            if(h!=2)test(a,b,1,2,1); // nondegenerate image
        }
        int four=flat4();
        printf("block %d parity sets none %d even %d odd %d both %d flat4 %d\n",
               cases++,hist[0],hist[1],hist[2],hist[3],four);
        assert(four==0);
        for(int p=0;p<=2;p++){
            auto h=counts[p];
            printf("envelope %d planes %lld times six columns: zero %lld one %lld two or more %lld\n",
                   2*p,graph[p],h[0],h[1],h[2]);
            assert(h[0]+h[1]==6*graph[p]&&h[2]==0);
        }
    }
    assert(cases==5);
}
