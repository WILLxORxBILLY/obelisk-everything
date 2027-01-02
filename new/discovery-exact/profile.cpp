#include "../discovery-budget/space.h"
S vis[12096];
map<string,map<int,int>> hist;
int main(){
 load("possible.ids");for(int f=0;f<12096;f++)for(int x:chart[f].v)vis[f]|=hits[x];
 for(int f:roots){int n=0;
 for(int a:chart[f].to) for(int b:chart[a].to)for(int c:chart[b].to){
 S s=~(vis[f]|vis[a]|vis[b]);if((s&~vis[c]).any())continue;
 n++;
 H v=chart[f].reach[0]|chart[a].reach[0]|chart[b].reach[0]|chart[c].reach[0];
 int forced=0;FOR(x,v){FOR(i,hits[x])if((support[i]&v).count()==1){forced++;break;}}
 hist["union"][v.count()]++;hist["forced"][forced]++;hist["blind"][s.count()]++;hist["prior"][(v&~chart[c].reach[0]).count()]++;
 }
 hist["paths"][n]++;
 }
 for(auto [k,x]:hist){cout<<k;for(auto [m,n]:x)cout<<" "<<m<<":"<<n;cout<<endl;}
}
