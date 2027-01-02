#include "../discovery-expend/geometry.h"
using P=array<int,8>;
int grade(int x,P p){int y=0;for(int i=0;i<8;i++)if(x>>i&1)y|=1<<p[i];return y;}
int N;
int label[12096],distK[12096];
P lift[12096];
vector<int> roots;
S full;
H zero;
void load(const char* path){
    setup();full.set();zero.set(0);
    ifstream input(path);set<int> live;int k;
    while(input>>k)live.insert(k);
    assert(live.size()>0);
    map<F,int> idx;
    for(int i=0;i<12096;i++)idx[chart[i].v]=i;
    P p{0,1,2,3,4,5,6,7};vector<P> perms;
    do{
        bool ok=true;
        for(int j=0;j<8;j++)if(grade(row[j],p)!=row[p[j]])ok=false;
        if(ok)perms.push_back(p);
    }while(next_permutation(p.begin(),p.end()));
    assert(perms.size()==48);
    fill(begin(label),end(label),-1);
    for(int f:live)if(label[f]<0){
        int i=roots.size();roots.push_back(f);
        for(auto u:perms){
            F g=chart[f].v;for(int&x:g)x=grade(x,u);
            sort(g.begin(),g.end());int j=idx.at(g);
            assert(live.count(j));
            if(label[j]<0){label[j]=i;lift[j]=u;}
            assert(label[j]==i);
        }
    }
    N=roots.size();
    lift[0]=p;
    for(int f=0;f<12096;f++)distK[f]=label[f]<0?99:0;
    for(int d=0;d<10;d++)for(int f=0;f<12096;f++)if(distK[f]==d)
        for(int g:chart[f].to)distK[g]=min(distK[g],d+1);
}
U key(const S&s,const H&h,int f,int t){
    unsigned i=ids.emplace(Key{s,h},ids.size()).first->second;
    return (U(i)<<24)|(f<<4)|t;
}
// Permit only independent hits and charges against a live neighbor.
// Reading the largest immediately reachable block first is a search heuristic.
int readNext(const S&s,const H&h,int f){
    int best=0,n=0;
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];int k=p.count();
        if(k>n&&safe(s^p,p)){best=x;n=k;}
    }
    return best;
}
U indexKey(const S&s,const H&h,int f,int t,int b){
    return key(s,h,f,t)|(U(b)<<18);
}
