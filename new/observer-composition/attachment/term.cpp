#include <cstdio>
#include <cstdint>
using U=uint32_t;
U F[8][8][8],P[512],B[12],T;
int ax[12],ay[12]; long long counts[12]={};
U mul(U x,U y){
 U z=0;for(int i=0;i<8;i++){z|=F[i][x&7][y&7]<<(3*i);x>>=3;y>>=3;}return z;
}
U reduce(U m,int k){
 for(int i=0;i<k;i++)if((m^B[i])<m)m^=B[i];
 return m;
}
bool solve(int k,int end){
 if(k>5)return false;
 counts[k]++;
 int n=1<<k;
 U trial=reduce(T,k);
 for(int a=1;a<n;a++){
    U p=P[a], R[12];
    for(int j=0;j<k;j++) R[j]=reduce(mul(p,P[1<<j]),k);
    int low=a&-a;
    U v[512];v[0]=0;
    for(int b=1;b<n;b++){
        v[b]=v[b&(b-1)]^R[__builtin_ctz(b)];
        if(b&low || !v[b])continue;
        ax[k]=a;ay[k]=b;
        if(v[b]==trial){
          for(int i=3;i<=k;i++)printf("Delta %d %d\n",ax[i],ay[i]);
          U z=mul(P[a],P[b]);
          for(int t=0;t<n;t++)if((P[t]^z)==T)printf("plus %d\n",t);
          return true;
        }
        if(k<end){
          B[k]=v[b];U z=mul(P[a],P[b]);
          for(int j=0;j<n;j++)P[j+n]=P[j]^z;
          if(solve(k+1,end))return true;
        }
    }
 }
 return false;
}
int main(){
 for(int i=0;i<8;i++){
   if(i&1)T|=4<<(3*i);
   for(int x=0;x<8;x++){
    P[x]|=x<<(3*i);
    for(int y=0;y<8;y++){
      auto b=[&](int p,int q){return ((x>>p)&(y>>q)&1)^((x>>q)&(y>>p)&1);};
      if(((i&1)&b(0,1))^((i>>1)&b(0,2))^((i>>2)&b(1,2)))F[i][x][y]=x;
    }
   }
 }
 for(int j=0;j<3;j++)B[j]=P[1<<j];
 for(int d=1;d<=3;d++){
    for(auto &v:counts)v=0;
    bool ok=solve(3,d+2);
    printf("%d calls, found %d, states",d,int(ok));
    for(int i=3;i<=d+2;i++)printf(" %lld",counts[i]);
    puts("");fflush(stdout);if(ok)return 0;
 }
 return 1;
}
