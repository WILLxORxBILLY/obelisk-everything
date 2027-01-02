#include "viability.h"
int main(){
 init("possible.ids");
 for(int f:{73,387,759,2062})for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    S rest=~(vis[f]|vis[a]|vis[b]);if((rest&~vis[c]).any())continue;
    int K=rest.count()==48?8:9;
    bool ok=feasible(rest,zero,c,17-K);
    cout<<f<<" "<<a<<" "<<b<<" "<<c<<" blind "<<ok<<" cache "<<vm.size()<<endl;
    if(ok)continue;
    auto all=prior(f,a,b,c,K-1);
    map<int,int> counts;
    for(auto [s,k]:all)if(feasible(s,zero,c,17-k))counts[k]++;
    cout<<"from "<<all.size()<<" viable";for(auto [k,n]:counts)cout<<" "<<k<<":"<<n;cout<<" cache "<<vm.size()<<endl;
 }
 for(int r=0;r<5;r++)cerr<<r<<" "<<queries[r]<<endl;
}
