#include "../discovery-seven/seven.h"
I early(array<int,4> path,S target){
 S s=full;I cost=0;
 for(int i=0;i<3;i++){
    int f=path[i];S p;
    for(int x:chart[f].v)if((target&hits[x]).none())p|=s&hits[x];
    if(p.any())cost+=lowerPrice(p,zero,f);
    s^=p;cost+=W*s.count();
 }
 assert(s==target);return cost;
}
struct Option{
 I estimate;int k;S s;array<int,4> path;
 bool operator<(const Option&o)const{return estimate<o.estimate;}
};
vector<Option> candidates(int f,bool tight){
 vector<Option> l;
 for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    S rest=~(vis[f]|vis[a]|vis[b]);if((rest&~vis[c]).any())continue;
    int K=rest.count()==48?8:9;array<int,4> word{f,a,b,c};
    auto insert=[&](S s,int k){
       I v=early(word,s)+lowerPrice(s,zero,c);
       l.push_back({v,k,s,word});
    };
    insert(rest,K);
    if(tight)for(auto [s,k]:prior(f,a,b,c,K-1))insert(s,k);
 }
 sort(l.begin(),l.end());return l;
}
I choose(int f,Option&out,bool detail){
 auto l=candidates(f,detail);
 I best=BIG;int count=0;
 for(auto &o:l){
   if(o.estimate>=best)break;
   auto [a,b,c,d]=o.path;
   if(!feasible(o.s,zero,d,17-o.k))continue;
   I v=early(o.path,o.s)+paid(o.s,zero,d,17-o.k,3);
   count++;if(v<best){out=o;best=v;}
 }
 if(detail)cerr<<f<<" choices "<<l.size()<<" scored "<<count<<" paid "<<pay.size()<<" feasible "<<vm.size()<<endl;
 return best;
}
