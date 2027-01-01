#include <algorithm>
#include <iostream>
#include <string>
#include <vector>
#include <random>
#include <numeric>
using namespace std;
using B=unsigned char;
int k;
struct Plane{
 B m[7]={},dim[7]={},r[7]={},s[7][7]={},d[7]={};int left=0;
 Plane(int x){
  for(int i=0,a=0;i<k;i++){
    r[i]=1<<i;
    for(int j=i+1;j<k;j++,a++) if((x>>a)&1){m[i]|=1<<j;m[j]|=1<<i;}
  }
  for(int i=0;i<k;i++)dim[i]=m[i]|r[i];
  for(int i=0;i<k;i++)for(int j=0;j<k;j++)if((dim[j]>>i)&1)dim[j]|=dim[i];
  for(int i=0;i<k;i++)left+=(dim[i]=__builtin_popcount(dim[i]));
 }
 int test(int i)const{
    if(d[i]==dim[i])return 0;
    int v=r[i];
    while(v){int b=__builtin_ctz(v);if(!s[i][b])break;v^=s[i][b];}
    return v;
 }
 void step(int i){
    int v=test(i);if(v){s[i][__builtin_ctz(v)]=v;d[i]++;left--;}
    for(int u=m[i];u;u&=u-1)r[__builtin_ctz(u)]^=r[i];
 }
 bool check(const string&w) const{
    Plane a=*this;
    for(char c:w){a.step(c-'0');if(!a.left)return true;}
    return false;
 }
};
int main(int argc,char**argv){
 k=atoi(argv[1]);int N=1<<(k*(k-1)/2);
 vector<Plane> A;
 for(int i=0;i<N;i++)A.emplace_back(i);
 auto ok=[&](const string&w){
    for(int j=0;j<N;j++)if(!A[j].check(w)){
        if(j>0)swap(A[j],A[j/3]);return false;
    }return true;
 };
 mt19937 r(709);
 string best;
 for(int run=0;run<atoi(argv[2]);run++){
  vector<Plane>S=A;string w;
  while(S.size()&&w.size()<500){
    int b=-1,g=-1;
    for(int i=0;i<k;i++)if(w.empty()||w.back()-'0'!=i){
      int v=0;for(auto&t:S)v+=t.test(i)>0;
      v=v*(100+r()%60)+int(r()%15);
      if(v>b){b=v;g=i;}
    }
    w+=char('0'+g);
    for(auto&t:S)t.step(g);
    S.erase(remove_if(S.begin(),S.end(),[](const Plane&t){return !t.left;}),S.end());
  }
  if(S.size())continue;
  bool again=true;
  while(again){again=false;vector<int>ord(w.size());iota(ord.begin(),ord.end(),0);shuffle(ord.begin(),ord.end(),r);
   for(int i:ord)if(i<(int)w.size()){
      string x=w;x.erase(i,1);if(ok(x)){w=x;again=true;}
   }
  }
  if(best.empty()||w.size()<best.size()){best=w;cout<<w.size()<<" "<<w<<endl;}
 }
}
