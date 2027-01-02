#include "../discovery-expend/geometry.h"
S visible[12096];
set<int> starts;
map<int,set<int>> targets;
void test(int f,int j,int k,int l,int m,int n,int i){
    S s;s.set();H h;h.set(0);
    for(int a:{f,j,k,l,m,n}){
        for(int x:chart[a].v)if(!support[i][x])s&=~hits[x];
        for(int x:chart[a].v)if(!h[x]&&(s&hits[x])==s)h=grow(h,x);
    }
    if(h.count()==16)targets[f].insert(n);
}
int main(int argc,char**argv){
    setup();string w;int f,d;ifstream inp(argv[1]);
    while(inp>>w>>f>>d)starts.insert(f);
    assert(starts.size()==4104);
    for(int j=0;j<12096;j++)for(int x:chart[j].v)visible[j]|=hits[x];
    for(int f:starts)for(int j:chart[f].to)for(int k:chart[j].to){
        S rest=~(visible[f]|visible[j]|visible[k]);assert(rest.any());
        for(int l:chart[k].to)if((rest&~visible[l]).none())
          for(int m:chart[l].to)for(int n:chart[m].to)if(starts.count(n))
             FOR(i,visible[l])if(!targets[f].count(n))test(f,j,k,l,m,n,i);
    }
    for(;;){
        set<int> next;
        for(int f:starts)for(int g:targets[f])if(starts.count(g))next.insert(f);
        cerr<<starts.size()<<" -> "<<next.size()<<"\n";
        if(next==starts)break;
        starts.swap(next);
    }
    for(int f:starts)cout<<f<<"\n";
}
