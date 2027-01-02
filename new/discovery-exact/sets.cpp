#include "fibres.h"
int main(){
 init("possible.ids");
 for(int f:{73,387,759,2062})for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
    H v=chart[f].reach[0]|chart[a].reach[0]|chart[b].reach[0];
    unordered_map<S,int> all;all[full]=0;
    FOR(x,v){
       auto next=all;
       for(auto [s,k]:all)if(k<15){
           S z=s&~hits[x];
           if((z&~vis[c]).any()){
               S blind=z&~vis[c];bool bad=false;FOR(i,blind)if((support[i]&v)._Find_next(x)==256){bad=true;break;}
               if(bad)continue;
           }
           if(!next.count(z)||next[z]>k+1)next[z]=k+1;
       }
       all.swap(next);
    }
    map<int,int> nk;map<pair<int,int>,int> counts;
    for(auto [s,k]:all)if((s&~vis[c]).none()){nk[k]++;counts[{k,s.count()}]++;}
    cout<<f<<" "<<a<<" "<<b<<" "<<c<<" "<<all.size()<<" ";for(auto [k,n]:nk)cout<<k<<":"<<n<<" ";cout<<endl;
 }
}
