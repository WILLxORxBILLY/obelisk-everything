#ifdef __AVX512VBMI__
#include <immintrin.h>
#endif
#include "quot.hpp"
#include <omp.h>
using I=uint32_t;
constexpr I F=46267200; // 255*126*60*24
constexpr U LO=0x0f0f0f0f0f0f0f0fULL;
struct Edges{ I to[9];uint16_t sh[9]; };
struct alignas(64) Block{U b[16];};
I *table;U *rep;Edges *ed;
Block *pool[2];
I countF=0;
template<class T>T* allocT(size_t n){
 auto a=(T*)calloc(n,sizeof(T));assert(a);return a;
}
inline I diff(U p,U q){
 if(p==q)return 0;
 // reduce to [I S] in rows, extracting lower triangle of S
 int bits=0,c=0,h[4]={};
 for(U t=(p&LO)|(p^q);t;t>>=8){
  int x=t&255;
  while(x){
   int j=low(x);assert(j<4);
   if(h[j])x^=h[j];else{h[j]=x;break;}
  }
 }
 for(int i=3;i>=0;i--){
  while((h[i]&15)!=(1<<i))h[i]^=h[low((h[i]&15)^(1<<i))];
  bits|=((h[i]>>4)&((2<<i)-1))<<c;c+=i+1;
 }
 return bits;
}
U record(U x){
 I id=hash64(x&LO)&((1<<26)-1);
 for(;;id=(id+1)&((1<<26)-1)){
  I j=table[id];
  if(!j){
   assert(countF<F);
   table[id]=++countF;rep[countF-1]=x;return (U(countF)-1)<<10;
  }
  if(!((rep[j-1]^x)&LO))return ((U(j)-1)<<10)|diff(rep[j-1],x);
 }
}
U init(Quot &A){
 int omit=rev(A.rad[0]);
 auto un=[&](int i){return i+(i>>omit<<omit);};
 auto dot=[&](int i,int j){return parity(A.mul(un(i))&un(j));};
 int u[8]={};U p=0;
 for(int i=0;i<4;i++){
  auto ok=[&](int j){for(int k=0;k<i;k++)if(dot(j,u[k])||dot(j,u[k+4]))return false;return true;};
  int a=1;while(!ok(a))a++;
  int b=1;while(!ok(b)||!dot(a,b))b++;
  u[i]=a;u[i+4]=b;
 }
 for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(u[i]>>j&1)p|=1ULL<<(8*j+i);
 return p;
}
#ifdef __AVX512VBMI__
__m512i perm[64];
void show(U t){
 U p=rep[t>>10];int c=0;
 for(int i=3;i>=0;i--)for(int j=0;j<=i;j++,c++)if(t>>c&1){
  p^=((p&LO)&(0x0101010101010101ULL<<i))<<(4+j-i);
  if(i!=j)p^=((p&LO)&(0x0101010101010101ULL<<j))<<(4+i-j);
 }
 cout<<rep[0]<<" "<<p<<endl;
}
inline void join(Block &a,const Block& b,int x){
 for(int j=0;j<16;j+=8){
  auto v=_mm512_load_si512(b.b+(j^(x>>6&8)));
  if(x&7){
   if(x&1)v=((v>>1)&_mm512_set1_epi64(0x5555555555555555ULL))|((v&_mm512_set1_epi64(0x5555555555555555ULL))<<1);
   if(x&2)v=((v>>2)&_mm512_set1_epi64(0x3333333333333333ULL))|((v&_mm512_set1_epi64(0x3333333333333333ULL))<<2);
   if(x&4)v=((v>>4)&_mm512_set1_epi64(0x0f0f0f0f0f0f0f0fULL))|((v&_mm512_set1_epi64(0x0f0f0f0f0f0f0f0fULL))<<4);
  }
  if(x&504)v=_mm512_permutexvar_epi8(perm[x>>3&63],v);
  _mm512_store_si512(a.b+j,v|_mm512_load_si512(a.b+j));
 }
}
#else
inline void join(Block &a,const Block& b,int x){
 for(int j=0;j<16;j++)for(U t=b.b[j];t;t&=t-1){int u=(64*j+__builtin_ctzll(t))^x;a.b[u>>6]|=1ULL<<(u&63);}
}
#endif
int main(int argc,char**argv){
 string s=argv[1];Quot A(s);
#ifdef __AVX512VBMI__
 for(int i=0;i<64;i++)for(int j=0;j<64;j++)((unsigned char*)&perm[i])[j]=j^i;
#endif
 table=allocT<I>(1<<26);rep=allocT<U>(F);ed=allocT<Edges>(F);
 for(auto &p:pool){p=(Block*)aligned_alloc(64,size_t(F)*128);assert(p);}
 record(init(A));pool[0][0]={};pool[1][0]={};pool[0][0].b[0]=1;
 I start=0;
 for(int d=1;d<=atoi(argv[2]);d++){
  I end=countF;
  for(I i=start;i<end;i++)for(int j=0;j<9;j++){
   if(ed[i].to[j])continue;
   U t=record(A.step(rep[i],j));
   ed[i].to[j]=(t>>10)+1;ed[i].sh[j]=t&1023;
   ed[t>>10].to[j]=i+1;ed[t>>10].sh[j]=t&1023;
  }
  if(argc==4){U t=stoull(argv[3]);if((t>>10)<countF){show(t);break;}start=end;continue;}
  auto cur=pool[d&1],old=pool[1-(d&1)];
  U hit=0,total=0;
  #pragma omp parallel for reduction(+:total) reduction(max:hit) schedule(static)
  for(I i=0;i<countF;i++){
   if(i>=end){cur[i]={};old[i]={};}
   Block a=cur[i];
   for(int j=0;j<9;j++){I x=ed[i].to[j]-1;if(x<end)join(a,old[x],ed[i].sh[j]);}
   cur[i]=a;
   for(int j=0;j<16;j++){
    total+=__builtin_popcountll(a.b[j]);
    if(i<end)if(U x=a.b[j]&old[i].b[j])hit=(U(i)<<10)+j*64+__builtin_ctzll(x)+1;
   }
  }
  cout<<d<<" "<<countF<<" "<<total<<" "<<hit<<endl;
  if(hit){show(hit-1);break;}
  start=end;
 }
}
