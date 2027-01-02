#include <bit>
#include <algorithm>
#include <array>
using namespace std;
struct Matcher{
 const unsigned *r,*h;
 unsigned y,obs[8]{},order[8]{},p[8]{};
 bool go(int k,unsigned left){
  if(!left)return true;
  unsigned i=order[k];
  for(unsigned a=left;a;a&=a-1){
   unsigned j=countr_zero(a);bool ok=true;
   for(int z=0;z<k;z++){
    unsigned t=order[z];
    if((obs[i]>>t)&((h[i]>>t)^(r[j]>>p[t]))&1){ok=false;break;}
   }
   if(ok){p[i]=j;if(go(k+1,left^(1<<j)))return true;}
  }
  return false;
 }
};
extern "C" int fits(unsigned *r,unsigned *h,unsigned y,unsigned *p){
 Matcher m{r,h,y};
 for(int i=0,k=0;i<8;i++){
  m.order[i]=i;
  for(int j=i+1;j<8;j++,k++)if(!(y>>k&1)){m.obs[i]|=1<<j;m.obs[j]|=1<<i;}
 }
 sort(m.order,m.order+8,[&](int i,int j){return popcount(m.obs[i])>popcount(m.obs[j]);});
 if(!m.go(0,255))return 0;
 copy(m.p,m.p+8,p);return 1;
}
