// Independent full Grassmann census, using packed membership and no list of live keys.
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <map>
#include <algorithm>
using U=uint64_t;
using Row=std::array<U,16>;
static inline U perm(U x,int v){
 if(v&1) x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);
 if(v&2) x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);
 if(v&4) x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);
 if(v&8) x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);
 if(v&16) x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);
 if(v&32) x=(x<<32)|(x>>32);
 return x;
}
int main(){
 Row T[1024]={};
 FILE *f=fopen("deploy/raw.bin","rb");assert(f);
 for(int x=0;x<1024;x++)for(int q=0;q<8;q++){
    U word;assert(fread(&word,8,1,f)==1);
    if(word!=(U(x)<<48))T[0][x>>6]|=U(1)<<(x&63);
 }
 fclose(f);
 for(int v=1;v<1024;v++)for(int i=0;i<16;i++)T[v][i]=perm(T[0][i^(v>>6)],v);
 int spaces=0,cubes=0,dirs=0,six=0,most=0;
 std::map<std::pair<int,int>,int> hist;
 // Reduced row echelon basis with low pivots i,j,k. Nonpivot columns above each pivot are free.
 for(int i=1;i<1024;i*=2)for(int j=i*2;j<1024;j*=2)for(int k=j*2;k<1024;k*=2)
 for(int a=i;a<1024;a+=2*i)if(!(a&(j|k)))
 for(int b=j;b<1024;b+=2*j)if(!(b&k))
 for(int c=k;c<1024;c+=2*k){
    spaces++;
    int n=0,m=0;
    for(int l=0;l<16;l++){
        U p=T[a][l]&T[b][l]&T[c][l]&T[a^b][l]&T[a^c][l]&T[b^c][l]&T[a^b^c][l];
        n+=__builtin_popcountll(p&T[0][l]);
        m+=__builtin_popcountll(p&~T[0][l]);
    }
    assert(n%8==0);n/=8;dirs+=(n>0);cubes+=n;
    if(n>=6){six++;hist[{n,m}]++;if(n<=17)most=std::max(most,n+m);}
 }
 assert(spaces==1023*1022*1020/(7*6*4) && most<21);
 printf("full cubes %d directions %d six or more %d\nmax dense under cap %d\n",cubes,dirs,six,most);
 for(auto [p,n]:hist)printf("%d %d %d\n",p.first,p.second,n);
}
