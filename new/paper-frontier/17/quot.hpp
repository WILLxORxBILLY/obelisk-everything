#include "action.hpp"
// Breadth-first search on the eight dimensional quotient; odd girth.
U hash64(U x){
 x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;
 x^=x>>27;x*=0x94d049bb133111ebULL;
 return x^(x>>31);
}
struct Quot:Action{
 U masks[10],f[10][256],unit=0;int maskRad;
 Quot(string s):Action(s){
  assert(k==1&&n<=9);
  int r=rad[0];int omit=rev(r);
  auto pack=[&](int a){return (a&((1<<omit)-1))|((a>>(omit+1))<<omit);};
  maskRad=pack(r);
  for(int i=0;i<n-1;i++)unit|=1ULL<<(i*9);
  for(int i=0;i<n;i++){
   masks[i]=0;
   int v=pack(g[i]);for(int j=0;j<8;j++)if(v>>j&1)masks[i]|=255ULL<<(j*8);
   int a=omit==i?maskRad:pack(1<<i);
   for(int j=0;j<256;j++){
    U z=0;for(int b=a;b;b&=b-1)z|=U(j)<<(8*low(b));f[i][j]=z;
   }
  }
 }
 U step(U x,int i){
  U v=x&masks[i];v^=v>>32;v^=v>>16;v^=v>>8;
  return x^f[i][v&255];
 }
};
