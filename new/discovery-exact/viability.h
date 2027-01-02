#include "fibres.h"
unordered_map<U,int> vm;
long long queries[5];
bool feasible(S s,H h,int f,int b){
 if(distK[f]>b)return false;
 if(h.count()==16)return true;
 if(b<4&&!room(s,h,f,b))return false;
 U k=indexKey(s,h,f,0,b);
 auto it=vm.find(k);if(it!=vm.end())return it->second!=0;
 int r=__builtin_ctz(h.count());queries[r]++;
 int minDegree=100;
 FOR(i,s)minDegree=min(minDegree,int((s&adj[i]).count()));
 if(b<minDegree+(r==0?2:r==1?1:0))return vm[k]=0;
 vector<pair<int,int>> q;
 for(int x:chart[f].v)if(!h[x]){
   S p=s&hits[x];if(p.none())continue;
   if(p==s)return vm[k]=feasible(s,grow(h,x),f,b)?x:0;
   if(b)q.emplace_back(-int(p.count()),x);
 }
 sort(q.begin(),q.end());
 for(auto [t,x]:q){
   S p=s&hits[x];
   if(feasible(s^p,h,f,b-1)&&feasible(p,grow(h,x),f,b))return vm[k]=x;
 }
 if(b&&b>minDegree+(r==0?2:0))for(int j=0;j<8;j++){
    int g=chart[f].to[j];if(g!=f&&feasible(s,h,g,b-1))return vm[k]=-1-j;
 }
 return vm[k]=0;
}
unordered_map<S,int> prior(int a,int b,int c,int d,int K){
 H v=chart[a].reach[0]|chart[b].reach[0]|chart[c].reach[0];
 unordered_map<S,int> all;all[full]=0;
 FOR(x,v){
    unordered_map<S,int> next;
    for(auto [s,k]:all)for(int i=0;i<2;i++){
       if(k+i>K)continue;
       S z=i?s&~hits[x]:s;
       if((z&~vis[d]).any()){
          S blind=z&~vis[d];bool bad=false;FOR(j,blind)if((support[j]&v)._Find_next(x)==256){bad=true;break;}
          if(bad)continue;
       }
       if(!next.count(z)||next[z]>k+i)next[z]=k+i;
    }
    all.swap(next);
 }
 return all;
}
