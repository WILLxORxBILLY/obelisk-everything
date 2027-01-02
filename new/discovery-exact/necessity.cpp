#include "viability.h"
int main(){
 init("possible.ids");
 for(int f:{759,2062})for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    S rest=~(vis[f]|vis[a]|vis[b]);if((rest&~vis[c]).any())continue;
    assert(rest.count()==24&&!feasible(rest,zero,c,8));
    int n=999,m=999,kmax=-1,q=0;
    map<pair<int,int>,int> profile;
    for(auto [s,k]:prior(f,a,b,c,8))if(feasible(s,zero,c,17-k)){
      int e=0;FOR(i,s){int z=k+(s&adj[i]).count()-15;assert(z>=0);e+=z;}
      n=min(n,int(s.count()));m=min(m,e);kmax=max(kmax,k);q++;profile[{k,s.count()}]++;
    }
    cout<<f<<" "<<a<<" "<<b<<" "<<c<<" viable "<<q<<" min size "<<n<<" max k "<<kmax<<" min surplus "<<m<<"\n";
    for(auto [key,count]:profile)cout<<key.first<<"/"<<key.second<<":"<<count<<" ";
    cout<<endl;
 }
}
