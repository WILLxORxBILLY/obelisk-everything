#include "../discovery-expend/geometry.h"
bool liveSet[12096];
int distTo[12096];
long long tests;
bool can(S s,H h,int f,int t){
    if(distTo[f]>t)return false;
    if(h.count()==16)return true;
    if(!room(s,h,f,t))return false;
    for(int x:chart[f].v)if(!h[x]){
        S p=hits[x]&s;
        if(p.any())return (p==s||can(s^p,h,f,t))&&can(p,grow(h,x),f,t);
    }
    if(!t)return false;
    ++tests;
    for(int g:chart[f].to)if(g!=f&&can(s,h,g,t-1))return true;
    return false;
}
void resetDist(){
   for(int f=0;f<12096;f++)distTo[f]=liveSet[f]?0:9;
   for(int j=0;j<5;j++)for(int f=0;f<12096;f++)if(distTo[f]==j)for(int g:chart[f].to)distTo[g]=min(distTo[g],j+1);
}
int main(int argc,char**argv){
    setup();
    ifstream file(argv[1]);string w;int i,n;
    vector<int> a;
    while(file>>w>>i>>n){liveSet[i]=true;a.push_back(i);}
    assert(a.size()==4104);
    S s;s.set();H h;h.set(0);
    for(int round=0;;round++){
        tests=0;
        resetDist();vector<int> b;
        for(int f:a)if(can(s,h,f,5))b.push_back(f);
        cerr<<round<<" "<<a.size()<<" "<<b.size()<<" "<<tests<<endl;
        if(a.size()==b.size())break;
        fill(begin(liveSet),end(liveSet),false);for(int f:b)liveSet[f]=true;
        a.swap(b);
    }
    for(int f:a)cout<<f<<"\n";
    return 0;
}
