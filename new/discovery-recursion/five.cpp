#include <cstdio>
#include <array>
#include <cassert>
#include <algorithm>
#include <vector>
#include <cstring>
using namespace std;
int K[231];
int main(){
 FILE*f=fopen("../discovery-uniform/deploy/raw.bin","rb"); assert(f);
 int l=0;
 for(long x=0;x<1024;x++){
   long w[8];assert(fread(w,8,8,f)==8);
   if(any_of(w,w+8,[&](long a){return a!=(x<<48);})) K[l++]=x;
 }
 assert(l==231);
 // blockers via 9 projected points in a coset
 long long n=0,ok=0,good=0;
 for(int i=1;i<1024;i*=2)for(int j=i*2;j<1024;j*=2)for(int k=j*2;k<1024;k*=2)for(int h=k*2;h<1024;h*=2)
 for(int m=h*2;m<1024;m*=2)
 for(int a=i;a<1024;a+=2*i)if(!(a&(j|k|h|m)))
 for(int b=j;b<1024;b+=2*j)if(!(b&(k|h|m)))
 for(int c=k;c<1024;c+=2*k)if(!(c&(h|m)))
 for(int d=h;d<1024;d+=2*h)if(!(d&m))
 for(int e=m;e<1024;e+=2*m){
    n++;unsigned char cnt[1024]={};int sum[1024]={};bool valid=true;
    auto R=[&](int x){return x^(-(!!(x&i))&a)^(-(!!(x&j))&b)^(-(!!(x&k))&c)^(-(!!(x&h))&d)^(-(!!(x&m))&e);};
    for(int x:K)if(++cnt[R(x)]>8){valid=false;break;}
    if(!valid)continue;ok++;
    for(int x:K)sum[R(x)]^=x;
    int t=-1;
    for(int x=0;x<1024;x++)if(cnt[x]==8){
        if(t==-1)t=sum[x];
        if(t!=sum[x]){valid=false;break;}
    }
    if(valid){good++;printf("%d %d %d %d %d %d\n",a,b,c,d,e,t);}
 }
 printf("%lld %lld %lld\n",n,ok,good);
}
