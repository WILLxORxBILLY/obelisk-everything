#include "../discovery-budget/space.h"
S vis[12096];
unordered_map<U,bool> ok;
bool fits(S s,H h,int f,int t){
 if(distK[f]>t)return false;
 if(h.count()==16)return true;
 if(!room(s,h,f,t))return false;
 U k=key(s,h,f,t);
 auto it=ok.find(k);if(it!=ok.end())return it->second;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    return ok[k]=fits(p,grow(h,x),f,t)&&(p==s||fits(s^p,h,f,t));
 }
 if(t&&h.count()>1)for(int g:chart[f].to)if(f!=g&&fits(s,h,g,t-1))return ok[k]=true;
 return ok[k]=false;
}
int main(){
 load("possible.ids");
 for(int f=0;f<12096;f++)for(int x:chart[f].v)vis[f]|=hits[x];
 set<int> live(roots.begin(),roots.end());
 while(true){
    ok.clear();
    for(int i=0;i<12096;i++)distK[i]=label[i]>=0&&live.count(roots[label[i]])?0:99;
    for(int j=0;j<3;j++)for(int i=0;i<12096;i++)if(distK[i]==j)
        for(int g:chart[i].to)distK[g]=min(distK[g],j+1);
    set<int> next;
    for(int f:live){
        int n=0;
        for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
            S rest=~(vis[f]|vis[a]|vis[b]);assert(rest.any());
            if((rest&~vis[c]).any())continue;
            ++n;
            if(fits(rest,zero,c,3))next.insert(f);
        }
        if(!next.count(f))cerr<<"excluded "<<f<<" after "<<n<<" covering words\n";
    }
    cerr<<"free stop "<<live.size()<<" -> "<<next.size()<<" states "<<ok.size()<<endl;
    if(live==next)break;
    live=next;
 }
 for(int i=0;i<12096;i++)if(distK[i]==0)cout<<i<<"\n";
}
