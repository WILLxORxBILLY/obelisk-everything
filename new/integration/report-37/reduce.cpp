// Produce a candidate sparse kernel and rank witness modulo a prime.
// The independent integer replay must still verify all products.
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
constexpr int p=1000000007;
int mul(int x,int y){return (long long)x*y%p;}
int inv(int x){int y=1;for(int e=p-2;e;e/=2,x=mul(x,x))if(e%2)y=mul(x,y);return y;}
using Row=vector<pair<int,int>>;
void add(Row& r,const Row& b,int c){
 Row a;auto i=r.cbegin(),j=b.begin();
 while(i!=r.end()||j!=b.end()){
   if(i!=r.end()&&(j==b.end()||i->first<j->first))a.push_back(*i++);
   else{
     int v=mul(c,j->second);
     if(i!=r.end()&&i->first==j->first){v=(v+i->second)%p;i++;}
     if(v)a.emplace_back(j->first,v);
     j++;
   }
 }
 swap(a,r);
}
int main(int argc,char** argv){
 if(argc!=4)return 1;
 int n=atoi(argv[2]); string tag=argv[1],mode=argv[3];
 vector<int> id(n,-1),rev(n);
 int j=0,x;
 ifstream small(tag+"low");
 while(small>>x){id[x]=j;rev[j++]=x;}
 int low=j;
 ifstream pr(tag+"ord");while(pr>>x)if(id[x]<0){id[x]=j;rev[j++]=x;}
 for(int i=n-1;i>=0;--i)if(id[i]<0){id[i]=j;rev[j++]=i;}
 vector<Row> H(n);int rank=0;
 long long ops=0;
 for(int k=1;k<=5;k++){
    ifstream in(tag+"e"+mode,ios::binary);
    int z[10];
    while(in.read((char*)z,sizeof z)){
      Row a;
      for(int i=0;i<5;i++)if(z[2*i+1])add(a,{{id[z[2*i]],(z[2*i+1]+p)%p}},1);
      if((int)a.size()!=k)continue;
      while(!a.empty()){
        int t=a.back().first;
        if(H[t].empty()){
          int f=inv(a.back().second);
          for(auto&h:a)h.second=mul(h.second,f);
          H[t]=move(a);rank++;break;
        }
        ops+=H[t].size();add(a,H[t],p-a.back().second);
      }
    }
    cerr<<k<<" rank "<<rank<<" left "<<n-rank<<" ops "<<ops<<endl;
 }
 int at=0;long long terms=0;int maxrow=0;
 ofstream out(tag+"kernel"+mode,ios::binary);
 for(int i=0;i<n;i++){
   if(i==low)cerr<<"low "<<at<<endl;
   Row a;
   if(H[i].empty())a.emplace_back(at++,1);
   else{
     H[i].pop_back();
     for(auto h:H[i])add(a,H[h.first],p-h.second);
   }
   H[i]=move(a);
   for(auto h:H[i]){
     int z[3]={rev[i],h.first,h.second};out.write((char*)z,sizeof z);
   }
   terms+=H[i].size();maxrow=max(maxrow,(int)H[i].size());
 }
 cerr<<n<<" "<<at<<" terms "<<terms<<" max "<<maxrow<<endl;
}
