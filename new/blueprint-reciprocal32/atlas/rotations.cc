#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int main(){
 ifstream file("../raw.bin",ios::binary);assert(file.good());
 array<uint64_t,8192> Y;
 for(auto &x:Y){
  x=0;for(int j=0;j<8;++j){auto b=file.get();assert(b>=0);x|=uint64_t(b)<<(8*j);}
 }
 assert(file.get()<0);
 vector<int> raw;map<int,int> dense;
 for(int i=0;i<8192;++i)if(Y[i|7]!=(uint64_t(i>>3)<<48)){
  dense[i]=raw.size();raw.push_back(i);
 }
 int n=raw.size();assert(n==1848);
 vector<int> r(n),obs(n);
 for(int j=0;j<n;++j){
  auto q=raw[j];auto y=Y[q];
  obs[j]=int((y>>47)&1);
  auto a=(y>>58)&31;
  if(obs[j]){
    assert(a>0 && !(a&(a-1)));
    r[j]=dense.at(int((y>>48)&1023)*8+((q%8==5)?__builtin_ctz(a):5));
  }else r[j]=j;
 }
 for(int j=0;j<n;++j)assert(r[r[j]]==j);
 assert(count(obs.begin(),obs.end(),1)==460);
 vector<int> labs(n),nxt(n),sigma(n),arr(n),head(n*n,-1),other(n);
 array<int,8> rot={0,1,2,3,4,5,6,7},c;
 cout<<"cycle,depth,stable,half_mismatch\n";
 do {
  for(int j=0;j<8;++j)c[rot[j]]=rot[(j+1)%8];
  for(int j=0;j<n;++j)sigma[j]=(j&~7)|c[j&7];
  int k=0;
  for(int j=0;j<n;++j){assert(j==0 || k!=0);arr[j]=k;k=sigma[r[k]];}
  assert(k==0);
  int half=0;
  for(int j=0;j<n/2;++j)half+=obs[arr[j]]!=obs[arr[j+n/2]];
  labs=obs;
  int d=0,old=2,total=0;
  // Observation is invariant under R. In later rounds retain the old class explicitly.
  do{
   total=0;
   for(int j=0;j<n;j++){
       int id=labs[j]*n+labs[r[j]],t=labs[sigma[j]],h=head[id];
       while(h!=-1 && labs[sigma[h]]!=t)h=other[h];
       if(h==-1){
         nxt[j]=total++;other[j]=head[id];head[id]=j;
       }else nxt[j]=nxt[h];
   }
   for(int j=0;j<n;j++)head[labs[j]*n+labs[r[j]]]=-1;
   if(total==old)break;
   old=total;labs.swap(nxt);d++;
  }while(total<n);
  for(auto a:rot)cout<<a;
  cout<<","<<d<<","<<total<<","<<half<<"\n";
 }while(next_permutation(rot.begin()+1,rot.end()));
}
