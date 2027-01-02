// Quotient quartics and cubic lift test. See README.md.
#include <iostream>
#include <algorithm>
#include <cassert>
constexpr int N=12,K=19;
#include <cstdint>
using namespace std;
using W=__uint128_t;
W T[N][N][N][N],U[N][N][N],V[N][N],Z[N],B[48];
W Y[N+1][N+1][N+1][N+2];
bool grow(W x){
 while(x>>K){
    int k=63-__builtin_clzll(uint64_t(x>>K));
    if(!B[k]){B[k]=x;return false;}
    x^=B[k];
 }
 return x!=0;
}
W L[128];
long long total=0,ok=0;
bool rem(W x){
 while(x){
    int k=x>>64 ? 127-__builtin_clzll(uint64_t(x>>64)):63-__builtin_clzll(uint64_t(x));
    if(!L[k]){L[k]=x;return false;}
    x^=L[k];
 }
 return true;
}
// One test covers all sixteen lifts of each projected plane.
void test(int a,int b,int c,int d,int colour){
 total++;
 int R[]={a,b,c,d,1<<N};
 fill(L,L+128,0);
 for(int i=0;i<4;i++)for(int j=i+1;j<5;j++)for(int k=0;k<=N;k++){
   W x=0;
   for(int m=R[i];m;m&=m-1)for(int n=R[j];n;n&=n-1)x^=Y[__builtin_ctz(m)][__builtin_ctz(n)][k][0];
   rem(x);
 }
 for(int i=0;i<4;i++){
   W y=0;
   for(int m=R[(i+1)%4];m;m&=m-1)for(int n=R[(i+2)%4];n;n&=n-1)for(int o=R[(i+3)%4];o;o&=o-1)
    y^=Y[__builtin_ctz(m)][__builtin_ctz(n)][__builtin_ctz(o)][1+N];
   rem(y);
 }
 W x=0;
 for(int m=a;m;m&=m-1)for(int n=b;n;n&=n-1)for(int o=c;o;o&=o-1)for(int p=d;p;p&=p-1)
 x^=Y[__builtin_ctz(m)][__builtin_ctz(n)][__builtin_ctz(o)][1+__builtin_ctz(p)];
 // Plant the actual three-product answer (ab+e)cd in a copy of the
 // target. Its residual ecd must pass. The real test still uses x.
 if(total==1){
   W y=0;
   for(int m=c;m;m&=m-1)for(int n=d;n;n&=n-1)y^=Y[__builtin_ctz(m)][__builtin_ctz(n)][N][0];
   W planted=x^y;
   assert(planted && rem(x^planted));
   cout<<"planted (ab+e)cd accepted on "<<a<<" "<<b<<" "<<c<<" "<<d<<endl;
 }
 if(rem(x)){if(ok==0)cout<<"winner "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<colour<<endl;ok++;}
}
int main(){
 for(auto &r:T)for(auto &s:r)for(auto &t:s)for(auto &u:t){
   uint64_t p,q;
   cin>>p>>q;u=(W(p)<<K)^q;
 }
 for(auto &r:Y)for(auto &s:r)for(auto &t:s)for(auto &u:t){uint64_t p,q;cin>>p>>q;u=(W(p)<<64)^q;}
 if(!cin)return 2;
 long long pairs=0,candidates=0,triples=0,solutions=0;
 for(int a=1;a<(1<<(N-3));a++){
  // a,b,c,d form a most-significant-pivot RREF basis.
  for(int j=0;j<N;j++)for(int k=0;k<N;k++)for(int l=0;l<N;l++){
   W x=0;
   for(int m=a;m;m&=m-1)x^=T[__builtin_ctz(m)][j][k][l];
   U[j][k][l]=x;
  }
  for(int b=2;b<(1<<(N-2));b++)if(a<b&&(b^a)>b){
   pairs++;
   for(int k=0;k<N;k++)for(int l=0;l<N;l++){
    W x=0;
    for(int m=b;m;m&=m-1)x^=U[__builtin_ctz(m)][k][l];
    V[k][l]=x;
   }
   // If the span of all abkl images misses the nonzero target
   // subspace, extending this pair cannot work.
   bool pass=false;
   fill(B,B+48,0);
   for(int k=0;k<N;k++)for(int l=k+1;l<N;l++)pass|=grow(V[k][l]);
   if(!pass)continue;
   candidates++;
   for(int c=2;c<(1<<(N-1));c++)if(c>b&&(c^a)>c&&(c^b)>c){
    triples++;
    fill(B,B+48,0);
    // Carry d in the low N bits while solving T(a,b,c,d)
    // mod the target. Omit the pivots of a,b,c.
    int pivots=(1<<(31-__builtin_clz(a))) | (1<<(31-__builtin_clz(b))) | (1<<(31-__builtin_clz(c)));
    int j=0;
    bool win=false;
    for(int l=0;l<N;l++){
     if(pivots&(1<<l))continue;
     W x=0;
     for(int m=c;m;m&=m-1)x^=V[__builtin_ctz(m)][l];
     x=(x<<N)|(1<<l);
     while(x>>(K+N)){
      int k=63-__builtin_clzll(uint64_t(x>>(K+N)));
      if(!B[k]){B[k]=x;break;}
      x^=B[k];
     }
     if(!(x>>(K+N))){Z[j++]=x;win|=bool(x>>N);}
    }
    if(win){
      solutions++;
      // Gray code over the kernel of the high coordinates.
      W x=0;
      for(int i=1;i<(1<<j);i++){
       x^=Z[__builtin_ctz(i)];
       int d=int(x&((1<<N)-1));
       if((x>>N)&&d>c)test(a,b,c,d,int(x>>N));
      }
    }
   }
  }
 }
 cout<<"pairs "<<pairs<<" eligible "<<candidates<<" triples "<<triples<<" solutions "<<solutions<<" planes "<<total<<" ok "<<ok<<endl;
 return ok || total!=786432;
}
