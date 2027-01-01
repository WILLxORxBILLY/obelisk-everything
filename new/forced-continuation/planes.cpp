// Enumerate the four-dimensional subspaces once each, by reduced row echelon form.
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
#include <algorithm>
using namespace std;
typedef uint64_t Vec __attribute__((vector_size(32)));
Vec input[11], raw[231], value[2048], lut[29][256];
struct Sig {uint64_t x,y,z;};
Vec project(Vec v){
 unsigned char bytes[32];memcpy(bytes,&v,32);
 Vec out={};
 for(int i=0;i<29;++i)out^=lut[i][bytes[i]];
 return out;
}
int main(int argc,char**argv){
 if(argc!=3)return 1;
 FILE* f=fopen(argv[1],"rb");
 if(!f||fread(input,32,11,f)!=11||fread(raw,32,231,f)!=231)return 2;
 fclose(f);
 for(int i=0;i<231;++i)
  for(int m=0;m<256;++m)if(m>>(i%8)&1)lut[i/8][m]^=raw[i];
 for(int j=1;j<2048;++j)value[j]=value[j&(j-1)]^input[__builtin_ctz(j)];
 FILE* out=fopen(argv[2],"wb");
 if(!out)return 3;
 uint64_t count=0,hits=0,triples=0,nonzero=0;
 for(int piv=0;piv<2048;++piv)if(__builtin_popcount(piv)==4){
  int mask=piv;vector<int> rows[4];
  for(int i=0;i<4;++i){
   int b=mask&-mask;mask-=b;
   for(int m=b;m<2048;m+=2*b)if((m&piv)==b)rows[i].push_back(m);
  }
  int p=piv&-piv;
  for(int d:rows[3])for(int c:rows[2])for(int b:rows[1]){
   Vec u=value[b]&value[c]&value[d];
   ++triples;
   Vec acc[128];int n=1;
   acc[0]=project(u&value[p]);
   for(int j=p*2;j<2048;j*=2)if(!(j&piv)){
    Vec s=project(u&value[j]);
    for(int i=0;i<n;++i)acc[i+n]=acc[i]^s;
    n*=2;
   }
   if(n!=(int)rows[0].size())return 4;
   count+=n;
   for(int i=0;i<n;++i){
    if(acc[i][0])continue;
    ++hits;
    if(!(acc[i][1]|acc[i][2]))continue;
    ++nonzero;
    uint16_t q[4]={(uint16_t)rows[0][i],(uint16_t)b,(uint16_t)c,(uint16_t)d};
    if(fwrite(q,2,4,out)!=4)return 5;
   }
  }
 }
 if(fclose(out))return 6;
 printf("planes %lu triples %lu inside %lu nonzero %lu\n",count,triples,hits,nonzero);
 return count==866251507?0:7;
}
