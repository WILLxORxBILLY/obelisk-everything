// Three simultaneous residual columns. The first guard is off the image.
// Store two live differences, preserving the full first mask.
#include "../20/action.hpp"
using I=uint32_t;
int main(int argc,char**argv){
 Action A(argv[1]);int r=A.rad[0],n=A.n,N=1<<n; assert(n==11&&r>>10&&A.Q(r)&&A.q(r));
 int a=atoi(argv[2]),b=atoi(argv[3]),c=atoi(argv[4]);
 assert(parity(a&r));if(parity(b&r))b^=a;if(parity(c&r))c^=a;
 auto live=[&](int y){for(int x=0;x<N;x++)if(A.mul(x)==y)return x;abort();};
 int B=live(b),C=live(c);
 // Q is invariant on v+X Gamma v, hence determines the omitted radical bit.
 I g[2048],u[1024],v[1024],edge[11][8];
 auto pack=[&](int x){return x^((x>>10)*r);};
 for(int j=0;j<N;j++){
 g[j]=a^A.mul(j);
 if(j<1024){u[j]=b^A.mul(j);v[j]=c^A.mul(j);}
 for(int x:{B,C})assert(A.Q(x^pack(j))!=A.Q(x^pack(j)^r));
 }
 for(int i=0;i<11;i++)for(int j=0;j<8;j++)
 edge[i][j]=0x80000000u | ((j&1)<<i) | ((j&2)?(I(pack(1<<i))<<11):0) | ((j&4)?(I(pack(1<<i))<<21):0);
 vector<uint64_t> seen(1<<26);vector<I> curr{0},next;
 seen[0]=1;
 I target=0x80000000u|I(r);
 U total=1;int upper=10000;
 cout<<argv[1]<<" "<<r<<" "<<a<<" "<<b<<" "<<c<<" "<<B<<" "<<C<<endl;
 for(int d=1;d<=upper/2+1;d++){
 next.clear();
 for(I x:curr){
  I i=g[x&2047],j=u[(x>>11)&1023],k=v[(x>>21)&1023];
  if((i|j|k)!=2047){I y=x^0x80000000u;U mask=1ULL<<(y&63);auto &w=seen[y>>6]; if(!(w&mask)){w|=mask;next.push_back(y); I z=y^target;if(seen[z>>6]>>(z&63)&1)upper=2*d-1;}}
  for(I m=i|j|k;m;m&=m-1){
   int p=low(m);I y=x^edge[p][((i>>p)&1)|(((j>>p)&1)<<1)|(((k>>p)&1)<<2)];
   U mask=1ULL<<(y&63);auto &w=seen[y>>6];if(w&mask)continue;
   w|=mask;next.push_back(y);
   I z=y^target;
   if(seen[z>>6]>>(z&63)&1)upper=2*d-1;
  }
 }
 total+=next.size();cout<<d<<" "<<next.size()<<" "<<total<<" "<<upper<<endl;
 if(upper<10000)break;
 curr.swap(next);
 assert(!curr.empty());
 }
}
