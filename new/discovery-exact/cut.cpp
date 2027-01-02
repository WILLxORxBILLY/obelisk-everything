#include "fibres.h"
int main(){
 init("possible.ids");
 map<pair<int,int>,int> total;
 for(int f:roots)for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
    S rest=~(vis[f]|vis[a]|vis[b]); H v=(chart[f].reach[0]|chart[a].reach[0]|chart[b].reach[0])&~chart[c].reach[0];
    vector<int> xs;FOR(x,v)xs.push_back(x);
    int best=20;set<S,decltype([](S x,S y){return (x^y).any()&&x[(x^y)._Find_first()];})> sets;
    auto rec=[&](auto self,int i,int k,S s)->void{
      if(k>best)return;
      if((s&~vis[c]).none()){if(k<best){best=k;sets.clear();}sets.insert(s);return;}
      if(i==17)return;
      self(self,i+1,k+1,s&~hits[xs[i]]);self(self,i+1,k,s);
    };
    rec(rec,0,0,full);total[{rest.count(),best}]++;
    cout<<f<<" "<<a<<" "<<b<<" "<<c<<" "<<rest.count()<<" "<<best<<" "<<sets.size()<<" ";for(auto s:sets)cout<<s.count()<<",";cout<<"\n";
 }
 for(auto [k,n]:total)cerr<<k.first<<" "<<k.second<<" "<<n<<endl;
}
