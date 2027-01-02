#include "space.h"
unordered_map<U,bool> cacheS;
bool viable(S s,H h,int f,int t,int b){
    if(s.none())return true;
    t=min(t,b-4+__builtin_ctz(h.count()));
    if(distK[f]>t)return false;
    if(h.count()==16)return true;
    if(!room(s,h,f,t))return false;
    U k=indexKey(s,h,f,t,b);
    auto i=cacheS.find(k);if(i!=cacheS.end())return i->second;
    int x=readNext(s,h,f);
    if(x){
        S yes=s&hits[x];
        return cacheS[k]=viable(s^yes,h,f,t,b-1)&&viable(yes,grow(h,x),f,t,b-1);
    }
    if(t)for(int g:chart[f].to)if(g!=f&&viable(s,h,g,t-1,b-1))return cacheS[k]=true;
    return cacheS[k]=false;
}
int main(int argc,char**argv){
    load(argv[1]);int d=atoi(argv[2]);
    set<int> keep;
    for(int r:roots)keep.insert(r);
    for(;;){
        cacheS.clear();
        for(int f=0;f<12096;f++)distK[f]=(label[f]>=0&&keep.count(roots[label[f]]))?0:99;
        for(int j=0;j<=d;j++)for(int f=0;f<12096;f++)if(distK[f]==j)
            for(int g:chart[f].to)distK[g]=min(distK[g],j+1);
        set<int> a;
        for(int r:keep)if(viable(full,zero,r,d,24))a.insert(r);
        cerr<<d<<" turns "<<keep.size()<<" -> "<<a.size()<<" templates. cache "<<cacheS.size()<<endl;
        if(a==keep)break;
        keep.swap(a);
    }
    cerr<<"cold "<<viable(full,zero,0,d+1,25)<<endl;
    for(int f=0;f<12096;f++)if(distK[f]==0)cout<<f<<"\n";
}
