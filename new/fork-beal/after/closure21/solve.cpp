// Discovery only. A hit is a checkable upper certificate. A miss is inconclusive.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <random>
using namespace std;
using Z=uint64_t;
Z table[4][65536],x[11],mat[11][11],p[64],ways[64],forms[5][2];
Z code(Z x){return table[0][x&65535]^table[1][(x>>16)&65535]^table[2][(x>>32)&65535]^table[3][x>>48];}
bool put(Z v,Z tag){
 while(v){
  int i=__builtin_ctzll(v);
  if(!p[i]){p[i]=v;ways[i]=tag;return false;}
  v^=p[i];tag^=ways[i];
 }
 return true;
}
Z sum(int a){
 Z v=0; for(;a;a&=a-1)v^=x[__builtin_ctz(a)];return v;
}
int main(int argc,char**argv){
 mt19937 rng(argc>2?stoi(argv[2]):3529);
 int m;cin>>m;
 Z target=0;
 for(int i=0;i<m;i++){
  Z w; int k;cin>>w>>k;target|=Z(k)<<i;
  for(int j=0;j<4;j++)for(int t=0;t<65536;t++)if(__builtin_parityll((Z(t)<<(16*j))&w)) table[j][t]|=Z(1)<<i;
 }
 for(int i=0;i<6;i++)for(int j=0;j<64;j++)x[i]|=Z(j>>i&1)<<j;
 x[10]=~Z(0);
 int limit=argc>1?stoi(argv[1]):500000;
 for(int step=0;step<limit;step++){
  for(int i=6;i<10;i++){
   int a=rng()%(1<<i),b=rng()%(1<<i);
   switch(step%4){
    case 0:if(i>6)a|=1<<(i-1);break;
    case 1:if(i==9){a|=64;b|=128;}break;
    case 3:if(i==7)a|=64;if(i==9){a|=128;b|=256;}break;case 2:if(i==8){a|=64;b|=128;} if(i==9){a|=256;}break;
   }
   a^=1024*(rng()%2);b^=1024*(rng()%2);
   forms[i-6][0]=a;forms[i-6][1]=b;
   x[i]=sum(a)&sum(b);
  }
  bool odd=false;
  for(int i=0;i<10;i++)for(int j=0;j<=i;j++){
    Z v=x[i]&x[j];odd|=__builtin_parityll(v);
    mat[i][j]=mat[j][i]=code(v);
  }
  if(!odd)continue;
  fill(p,p+64,0);
  for(int j=0;j<10;j++)put(mat[j][j],1<<j);
  Z known[64],vec[10]={};copy(p,p+64,known);
  for(int q=1;q<1024;q++){
   int t=__builtin_ctz(q),a=q^(q>>1);
   for(int j=0;j<10;j++)vec[j]^=mat[t][j];
   copy(known,known+64,p);
   for(int j=__builtin_ctz(a)+1;j<10;j++)put(vec[j],1<<(10+j));
   Z y=target,w=0;
   while(y&&p[__builtin_ctzll(y)]){int i=__builtin_ctzll(y);y^=p[i];w^=ways[i];}
   if(!y){
     if(code((sum(a)&sum(w>>10))^sum(w&1023))!=target)return 2;
     cout<<step<<endl;for(int i=0;i<4;i++)cout<<forms[i][0]<<" "<<forms[i][1]<<endl;
     cout<<a<<" "<<(w>>10)<<" "<<(w&1023)<<endl;return 0;
   }
  }
 }
 cout<<"unresolved\n";
}
