#include "../discovery-budget/space.h"
S vis[12096];
map<string,map<int,int>> hist;
int main(){
 load("possible.ids");for(int f=0;f<12096;f++)for(int x:chart[f].v)vis[f]|=hits[x];
 for(int f:roots)for(int a:chart[f].to) for(int b:chart[a].to)for(int c:chart[b].to){
 if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
 S s=full;int d=0,k=0;
 for(int j:{f,a,b,c}){
 string p=to_string(d++);S rest=s; int x,n=0;
 while((x=readNext(rest,zero,j))){
    if((rest&hits[x])==rest)break;
    n++;rest&=~hits[x];
 }
 k+=n; hist[p+" misses"][n]++;hist[p+" lost"][(rest&vis[j]).count()]++;
 hist[p+" total"][k]++;
 for(int x:chart[j].v)for(int y:chart[j].v)if(x<y){
    S u=s&hits[x]&hits[y];if(u.none())continue;
    hist[p+" fibre"][u.count()]++;
    FOR(i,u)hist[p+" degree"][(u&adj[i]).count()]++;
 }
 s&=~vis[j];
 }
 }
 for(auto [k,x]:hist){cout<<k;for(auto [m,n]:x)cout<<" "<<m<<":"<<n;cout<<endl;}
}
