#include "cost.h"
#include "viability.h"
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
int main(){
 start("possible.ids","quick.out");
 for(int f:{73,387,759,2062})for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    S rest=~(vis[f]|vis[a]|vis[b]);if((rest&~vis[c]).any())continue;
    int K=rest.count()==48?8:9;array<int,4> word{f,a,b,c};
    auto all=prior(f,a,b,c,K-1);
    I floor=270*(rate+bias[label[f]]);
    cout<<f<<" "<<a<<" "<<b<<" "<<c<<" base "<<(early(word,rest)+lowerPrice(rest,zero,c)-floor)/double(W)<<endl;
    vector<tuple<I,int,int>> scores;
    for(auto [s,k]:all)if(feasible(s,zero,c,17-k)){
       I v=early(word,s)+lowerPrice(s,zero,c)-floor;
       scores.emplace_back(v,k,s.count());
    }
    sort(scores.begin(),scores.end());
    int count=0;for(auto [v,k,n]:scores){if(count++==8)break;cout<<v/double(W)<<"("<<k<<","<<n<<") ";}
    cout<<endl;
 }
}
