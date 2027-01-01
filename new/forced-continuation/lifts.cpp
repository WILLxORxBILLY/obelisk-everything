// Complete the fourth-degree candidates in both possible shapes at price three.
#include "basis.hpp"
Vec D[16],G[35];
U bal=0,chain=0,checks=0,sols=0,balanced=0,systems=0,rows=0,possible=0;
int U4[4],j,word[16];
struct Plane{int a,b,c,mask;};
vector<Plane> P;
FILE *out;
#include <map>
map<array<U,8>,array<int,8>> prefixes;
Basis base;
void retain(int a,int b,int d,int e,int t,U cur){
 Vec g=L[2*a]&L[2*b], c=L[cur&4095], m=L[(cur>>12)&4095],E=L[e*2]^(t?V[0]:Vec{});
 for(int swap=0;swap<2;++swap){
  Vec y=(g^c)&L[2*(d^(swap?e:0))];
  Vec z=(y^m^((cur>>25)?g:Vec{})^(swap&&!t?(g^c):Vec{}))&E;
  Vec diff=z^T[j]^((cur>>24&1)?g:Vec{});
  base.reduce(diff);assert(top(diff)<0);
  Vec x=base.full(g),w=base.full(y);
  int i=top(x);assert(i>=0);
  if(w[i/64]>>(i%64)&1)w^=x;
  array<U,8> key={x[0],x[1],x[2],x[3],w[0],w[1],w[2],w[3]};
  prefixes.try_emplace(key,array<int,8>{j,a,b,d,e,t,(int)cur,swap});
 }
}

void lift(){
 ++rows;
 for(int i=1;i<16;++i){
  word[i]=word[i&(i-1)]^U4[__builtin_ctz(i)];
  D[i]=L[word[i]*2];
 }
 Basis b;
 for(int i=0;i<12;++i)b.add(V[i]);
 for(int i=0;i<35;++i)G[i]=D[P[i].a]&D[P[i].b];
 int n=b.n;
 for(int a=0;a<35;++a)for(int d=a+1;d<35;++d){
  if(P[a].mask&P[d].mask)continue;
  ++bal;
  Vec g=G[a],h=G[d];
  b.add(g);b.add(h);
  int m=b.n;
  for(int i=1;i<12;++i)for(int k=1;k<i;++k)b.add(V[i]&V[k]);
  for(int i=1;i<12;++i){
   b.add(h&V[i],1ULL<<i);
   b.add(g&V[i],1ULL<<(12+i));
  }
  Vec w=T[j]^(g&h);
  U x=b.reduce(w);
  if(top(w)<0){
   ++possible;
   int count=b.l;
   b.back(m,count);
   U cur=x;
   for(U z=0;z<(1ULL<<count);++z){
    if(z)cur^=b.ker[__builtin_ctzll(z)];
    ++checks;
    Vec t=T[j]^((g^L[cur&4095])&(h^L[cur>>12]));
    b.reduce(t);
    if(top(t)<0)++balanced;
   }
  }
  b.back(n,0);
 }
 // Chain. C*(D E), M*E, gamma*g, alpha*g*E modulo V.
 for(auto B:P)for(int e:{B.a,B.b,B.c})for(int t=0;t<2;++t){
  int d=e==B.a?B.b:B.a;
  Vec E=D[e]^(t?V[0]:Vec{}),H=D[d]&E;
  for(int i=1;i<12;++i)b.add(H&V[i],1ULL<<i);
  for(int i=1;i<12;++i)b.add(E&V[i],1ULL<<(i+12));
  b.add(H,1);
  int r=b.n,s=b.l;
  for(int a=0;a<35;++a)if(!(B.mask&P[a].mask)){
   ++chain;
   Vec g=G[a],w=T[j]^(g&H);
   b.add(g,1ULL<<24);b.add(g&E,1ULL<<25);
   U x=b.reduce(w);
   if(top(w)<0){
    ++systems;
    // Retain distinct C only, since M, alpha and gamma cannot affect the first two wires.
    Basis C;
    U arr[12];int k=0;
    for(int i=0;i<b.l;++i){
     Vec z={b.ker[i]&4095,0,0,0};
     C.reduce(z);
     if(top(z)>=0){arr[k++]=b.ker[i];C.add(z);}
    }
    U cur=x;
    for(int z=0;z<(1<<k);++z){
     if(z)cur^=arr[__builtin_ctz(z)];
     ++sols;
     retain(word[P[a].a],word[P[a].b],word[d],word[e],t,cur);
    }
   }
   b.back(r,s);
  }
  b.back(n,0);
 }
}
int main(int argc,char**argv){
 if(argc!=4)return 1;
 FILE *f=fopen(argv[1],"rb");
 if(!f||fread(V,32,12,f)!=12||fread(T,32,47,f)!=47)return 2;
 fclose(f);
 for(int i=1;i<4096;++i)L[i]=L[i&(i-1)]^V[__builtin_ctz(i)];
 for(int i=1;i<16;++i)for(int k=i+1;k<16;++k)if((i^k)>k)
   P.push_back({i,k,i^k,(1<<i)|(1<<k)|(1<<(i^k))});
 assert(P.size()==35);
 f=fopen(argv[2],"r");out=fopen(argv[3],"w");
 if(!f||!out)return 3;
 for(int i=0;i<12;++i)base.add(V[i]);
 base.prepareOrder();
 while(fscanf(f,"%d%d%d%d%d",U4,U4+1,U4+2,U4+3,&j)==5)lift();
 for(const auto &row:prefixes){for(int x:row.second)fprintf(out,"%d ",x);fprintf(out,"\n");}
 if(!feof(f)||fclose(out))return 4;
 printf("planes %lu partitions %lu cubic %lu completions %lu balanced %lu systems %lu solved %lu retained %lu\n",rows,bal,possible,checks,balanced,chain,systems,sols);
 return 0;
}
