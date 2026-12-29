#include <algorithm>
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using P=array<int,8>;
int A[]={0,2,4,6,0,2},B[]={1,3,5,7,4,6};
int sig[]={7,1,2,4,56,8,16,32},K[256];
int f(int i){return 1<<i;}
bool ok(int j,int d){
 if (__builtin_parity(d))return false;
 for(int s:{0,4}){
  int x=j>>s&15,y=d>>s&15;
  if(y!=0 && y!=x && !(x==1 && __builtin_popcount(y&14)<=1))return false;
 }
 return true;
}
struct Item {
 uint64_t key;
 uint32_t w;
 bool operator<(const Item& x)const{return key<x.key;}
};
vector<Item> items;
int lim;
bool dropConstraints;
using L=array<int,6>;
int J(P p){return f(p[0])+f(p[2]);}
void gen(P p,L logs,uint32_t w,int n){
 for(int e:{0,1}){
  if(e)swap(p[0],p[2]);
  uint32_t z=w*16+e;
  uint64_t key=0;
  for(int i:p)key=key*8+i;
  for(int i:logs)key=key*1000000007+i;
  items.push_back({key,z});
  if(n==lim)continue;
  for(int a=0;a<6;a++){
    int mask= sig[p[A[a]]]^sig[p[B[a]]];
    L v=logs;
    for(int i=0;i<6;i++)if(mask>>i&1)v[i]=8*v[i]+a+1;
    swap(p[A[a]],p[B[a]]);
    gen(p,v,w*16+2+2*a+e,n+1);
    swap(p[A[a]],p[B[a]]);
  }
 }
}
uint64_t pairsN,checks,states;
struct Route{
 int len=0,ev[6][8]{},sz[6]{},root[8]{};
 P p;L logs{};
 Route(P start,uint32_t w):p(start){
  int R[9],k=0;
  do{R[k++]=w&15;w>>=4;}while(w);
  while(k){
   int r=R[--k];root[len]=J(p);
   if(r&1)swap(p[0],p[2]);
   if(!k)break;
   int a=(r>>1)-1;int m=sig[p[A[a]]]^sig[p[B[a]]];
   for(int i=0;i<6;i++)if(m>>i&1){ev[i][sz[i]++]=len;logs[i]=8*logs[i]+a+1;}
   swap(p[A[a]],p[B[a]]);len++;
  }
 }
};
void test(P p,uint32_t a,uint32_t b,vector<int>& seeds){
 Route u(p,a),v(p,b);
 if(u.p!=v.p||u.logs!=v.logs)return;
 pairsN++;
 // Linear constraints over GF(2). Bits 0..7 are initial sign differences.
 // Each interior gap may toggle the two central tokens independently.
 int rows[24]{},images[24]{};
 for(int i=0;i<8;i++)images[i]=f(i);
 for(int k=1;k<u.len;k++)images[7+k]=u.root[k];
 for(int k=1;k<v.len;k++)images[14+k]=v.root[k];
 for(int i=0;i<6;i++)for(int j=0;j<u.sz[i];j++){
   int r=f(4*(i/3))+f(4*(i/3)+1+i%3);
   for(int k=1;k<=u.ev[i][j];k++)if(K[u.root[k]]>>i&1)r|=f(7+k);
   for(int k=1;k<=v.ev[i][j];k++)if(K[v.root[k]]>>i&1)r|=f(14+k);
   if(dropConstraints)r=0;
   while(r){
    int h=31-__builtin_clz(r);
    if(!rows[h]){rows[h]=r;break;}
    r^=rows[h];
   }
 }
 int end=J(u.p);
 for(int d:seeds){
   bool pass=true;
   for(int i=0;i<8;i++)if(__builtin_parity(rows[i]&d))pass=false;
   if(!pass)continue;
   int bits[256]={d},m=1;
   for(int i=8;i<=21;i++)if(images[i]){
    if(rows[i]){
      for(int k=0;k<m;k++)if(__builtin_parity(rows[i]&bits[k]))bits[k]|=f(i);
    }else{
      if(m>=256){cerr<<"too many free variables"<<endl;exit(2);}
      for(int k=0;k<m;k++)bits[m+k]=bits[k]|f(i);
      m*=2;
    }
   }
   for(int k=0;k<m;k++){
    int q=d;
    for(int r=bits[k]&~255;r;r&=r-1)q^=images[__builtin_ctz(r)];
    checks++;
    if(!ok(end,q)){
      cout<<"counterexample ";for(int i:p)cout<<i;
      cout<<" words "<<hex<<a<<" "<<b<<dec<<" signs "<<d<<" "<<q<<" bits "<<bits[k]<<endl;
      exit(1);
    }
   }
 }
}
int main(int argc,char**argv){
 dropConstraints=argc==3;
 lim=argc>=2?stoi(argv[1]):3;assert(lim>=1&&lim<=4);
 for(int i=1;i<256;i++)K[i]=K[i&(i-1)]^sig[__builtin_ctz(i)];
 P p={0,1,2,3,4,5,6,7};
 int count=0;
 do{
  P inv;for(int i=0;i<8;i++)inv[p[i]]=i;
  if(inv[0]>inv[4]||!is_sorted(inv.begin()+1,inv.begin()+4)||!is_sorted(inv.begin()+5,inv.end()))continue;
  vector<int> seeds;
  for(int d=0;d<256;d++)if(ok(J(p),d)){
   seeds.push_back(d);assert(ok(J(p),d^J(p)));
  }
  states+=seeds.size();count++;
  items.clear();gen(p,{},0,0);
  sort(items.begin(),items.end());
  for(size_t i=0;i<items.size();i++)
   for(size_t j=i;j<items.size()&&items[i].key==items[j].key;j++)
    test(p,items[i].w,items[j].w,seeds);
 }while(next_permutation(p.begin(),p.end()));
 cout<<count<<" placements "<<states<<" states. Bound "<<lim<<" routes per placement "<<items.size()<<" pairs "<<pairsN<<" tests "<<checks<<endl;
}
