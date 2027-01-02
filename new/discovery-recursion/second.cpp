#include <cstdio>
#include <cassert>
#include <vector>
#include <algorithm>
using U=unsigned long long;
int K[231],q[32];
int main(){
 FILE*f=fopen("../discovery-uniform/deploy/raw.bin","rb"); assert(f);
 int l=0;
 for(long x=0;x<1024;x++){
   long w[8];assert(fread(w,8,8,f)==8);
   if(std::any_of(w,w+8,[&](long a){return a!=(x<<48);})) K[l++]=x;
 }
 assert(l==231);
 for(int x=0;x<32;x++){
    int m=0;for(int i=1;i<32;i*=2)for(int j=1;j<i;j*=2)m=m*2+((x&i)&&(x&j));
    q[x]=m;
 }
 int w[5],t;int good=0,n=0,tzero=0;
 while(scanf("%d %d %d %d %d %d",w,w+1,w+2,w+3,w+4,&t)==6){
    n++;int p=0;
    for(int z:w)p|=z&-z;
    auto restrictp=[&](int x,int p){
        int s=0;for(int i=1;i<1024;i*=2)if(p&i)s=2*s+!!(x&i);return s;
    };
    int T=restrictp(t,p);
    int counts[32]={},d[32]={},s[32]={};
    for(int x:K){
        int a=x;for(int z:w)if(x&z&-z)a^=z;
        int r=restrictp(a,1023^p),b=restrictp(x,p);
        counts[r]++;d[r]^=b;s[r]^=q[b];
    }
    U rhs=0,B[64]={};
    for(int r=0;r<32;r++){
        int z=T^d[r],k=8-counts[r];
        U h=1;for(int i=1;i<32;i*=2)if(r&i)h|=U(1)<<(10*(1+__builtin_ctz(i)));
        if(k==0)assert(z==0);
        rhs^=h*(s[r]^q[z]);
        if(k<2)continue;
        for(int i=0;i<(k==2?5:10);i++){
            int v=1<<i;
            U u=h*(k==2?q[v^z]^q[z]:v);
            while(u){
                int j=__builtin_clzll(u);
                if(!B[j]){B[j]=u;break;}
                u^=B[j];
            }
        }
    }
    while(rhs && B[__builtin_clzll(rhs)])rhs^=B[__builtin_clzll(rhs)];
    if(rhs)continue;
    good++;tzero+=!t;
    printf("%d %d %d %d %d %d\n",w[0],w[1],w[2],w[3],w[4],t);
 }
 fprintf(stderr,"%d pass of %d, %d zero\n",good,n,tzero);
}
