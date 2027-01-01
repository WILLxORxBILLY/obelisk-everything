// Prefixes are grouped by first wire modulo V. Test the larger linear space of all products.
#include "basis.hpp"
Basis base;
Vec raw[2][231],lut4[2][29][256];
void prepare(Basis &b,int z){
 b.prepareOrder();
 for(int i=0;i<231;++i){
  Vec unit={};unit[i/64]=U(1)<<(i%64);
  raw[z][i]=b.full(unit);
 }
 for(int i=0;i<29;++i)for(int m=1;m<256;++m){
  int p=8*i+__builtin_ctz(m);
  lut4[z][i][m]=lut4[z][i][m&(m-1)]^(p<231?raw[z][p]:Vec{});
 }
}
Vec proj(Vec v,int z){
 auto p=reinterpret_cast<unsigned char*>(&v);
 Vec x={}; for(int i=0;i<29;++i)x^=lut4[z][i][p[i]];
 return x;
}
int main(int argc,char**argv){
 if(argc!=4)return 1;
 FILE *f=fopen(argv[1],"rb");
 if(!f||fread(V,32,12,f)!=12||fread(T,32,47,f)!=47)return 2;
 fclose(f);
 for(int i=1;i<4096;++i)L[i]=L[i&(i-1)]^V[__builtin_ctz(i)];
 f=fopen(argv[2],"r");FILE *out=fopen(argv[3],"w");
 if(!f||!out)return 3;
 int j,a,b,d,e,t,u,w;long hist[60]={},count=0,groups=0;
 Basis A,B;Vec prev={};
 int n=0,m=0;
 for(Vec v:V)base.add(v);
 base.prepareOrder();
 while(fscanf(f,"%d%d%d%d%d%d%d%d",&j,&a,&b,&d,&e,&t,&u,&w)==8){
  ++count;
  assert(j>=0&&j<47);
  Vec g=L[2*a]&L[2*b],y=(g^L[u&4095])&L[2*(d^(w?e:0))];
  Vec key=base.full(g);
  if(!groups||top(prev^key)>=0){
   ++groups;
   prev=key;
   A.back(0,0); B.back(0,0);
   Vec S[14];for(int i=0;i<12;++i)S[i]=V[i];
   S[12]=T[j];S[13]=g;
   for(int i=0;i<14;++i)for(int k=0;k<=i;++k){A.add(S[i]&S[k]);B.add(S[i]&S[k]);}
   for(Vec v:T)B.add(v);
   n=A.n;m=B.n;
   prepare(A,0);prepare(B,1);
   A.back(0,0);B.back(0,0);
  }
  for(int i=0;i<14;++i){
   Vec v=y&(i==13?g:(i==12?T[j]:V[i]));
   A.add(proj(v,0));B.add(proj(v,1));
  }
  int h=n+A.n+59-(m+B.n)-15;
  assert(0<=h&&h<=45);
  ++hist[h];
  if(h>0)fprintf(out,"%ld %d\n",count,h);
  A.back(0,0);B.back(0,0);
 }
 if(!feof(f)||fclose(out))return 4;
 printf("prefixes %ld first %ld",count,groups);
 for(int i=0;i<60;++i)if(hist[i])printf(" rank%d %ld",i,hist[i]);
 puts("");
 return 0;
}
