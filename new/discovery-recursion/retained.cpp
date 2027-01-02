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
 // blockers via each affine cell must contain at most 15 keys
 int W[1024]={};for(int i=0;i<1024;i++)for(int x:K)W[i]+=1-2*__builtin_parity(i&x);long long n=0,ok=0,good=0;
 for(int i=1;i<1024;i*=2)for(int j=i*2;j<1024;j*=2)for(int k=j*2;k<1024;k*=2)for(int h=k*2;h<1024;h*=2)
 for(int a=i;a<1024;a+=2*i)if(!(a&(j|k|h)))
 for(int b=j;b<1024;b+=2*j)if(!(b&(k|h)))
 for(int c=k;c<1024;c+=2*k)if(!(c&h))
 for(int d=h;d<1024;d+=2*h){
    n++;int cuts[]={0,a,b,a^b,c,c^a,c^b,c^a^b,d,d^a,d^b,d^a^b,d^c,d^c^a,d^c^b,d^c^a^b};int hst[16];
    bool ok1=true;
    for(int v:cuts)if(W[v]>9||W[v]<-9){if(v){ok1=false;break;}}
    if(!ok1)continue;
    for(int i=0;i<16;i++)hst[i]=W[cuts[i]];
    for(int x=1;x<16;x*=2)for(int y=0;y<16;y++)if(!(y&x)){int u=hst[y],v=hst[y+x];hst[y]=u+v;hst[y+x]=u-v;}
    if(*max_element(hst,hst+16)>240)continue;
    ok++;printf("%d %d %d %d\n",a,b,c,d);
 }
 fprintf(stderr,"%lld %lld\n",n,ok);
}
