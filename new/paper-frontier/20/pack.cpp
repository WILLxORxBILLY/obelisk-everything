#include "action.hpp"
struct Pack:Action{
 using Action::Action;
 vector<unsigned short> D;
 int id(int x,int y)const{return min(x,y)*M+max(x,y);}
 int get(int x,int y)const{return D[id(x,y)];}
 void pairs(){
  D.assign(M*M,999);
  vector<vector<int>> Q(300);
  for(int i=0;i<cnt;i++)for(int j=0;j<i;j++){
   int x=root[i],y=root[j];if(parity(B[x]&y))continue;
   int d=dist[x]+dist[y],k=id(x,y);
   assert(d<290);D[k]=d;Q[d].push_back(k);
  }
  for(int i=2;i<290;i+=2)for(int k:Q[i])if(i==D[k]){
   int x=k/M,y=k%M;
   for(int b=B[x]|B[y];b;b&=b-1){
    int e=b&-b,u=id(x^(B[x]&e),y^(B[y]&e));
    if(D[u]>i+2){D[u]=i+2;Q[i+2].push_back(u);}
   }
  }
 }
 string pairword(int x,int y){
  int d=get(x,y);if(d==dist[x]+dist[y])return lift(x)+lift(y);
  for(int b=B[x]|B[y];b;b&=b-1){
   int e=b&-b,u=x^(B[x]&e),v=y^(B[y]&e);
   if(get(u,v)==d-2){char c='0'+low(e);return c+pairword(u,v)+c;}
  }
  abort();
 }
 template<class F>bool planes(int r,F call){
  // x,y,z are the first three independent points in breadth-first order.
  int ix[cap];for(int i=0;i<cnt;i++)ix[root[i]]=i;
  for(int i=0;i<cnt;i++)for(int j=i+1;j<cnt;j++){
   int x=root[i],y=root[j],a=x^y^r;
   if(parity(B[x]&y)||dist[a]==999||ix[a]<=j)continue;
   for(int k=j+1;k<cnt;k++){
    int z=root[k];if(z==a||parity(B[x]&z)||parity(B[y]&z))continue;
    int b=x^z^r,c=y^z^r,d=x^y^z;
    if(dist[b]==999||dist[c]==999||dist[d]==999||min({ix[b],ix[c],ix[d]})<=k)continue;
    if(call(array<int,7>{x,y,z,a,b,c,d}))return true;
   }
  }
  return false;
 }
 int greedy(int r,int bound,string& word){
  pairs();int best=999;
  planes(r,[&](array<int,7> p){
   for(int a=0;a<7;a++){
    int x=p[a];swap(p[a],p[6]);
    for(int j=1;j<6;j++){
     swap(p[1],p[j]);int d=dist[x]+get(p[0],p[1]);
     for(int k=3;k<6;k++){
      swap(p[3],p[k]);int c=d+get(p[2],p[3])+get(p[4],p[5]);
      if(c<best){
       best=c;word=lift(x)+pairword(p[0],p[1])+pairword(p[2],p[3])+pairword(p[4],p[5]);
       if(best<=bound)return true;
      }
      swap(p[3],p[k]);
     }
     swap(p[1],p[j]);
    }
    swap(p[a],p[6]);
   }
   return false;
  });
  return best;
 }
};
