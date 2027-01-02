#include "graph.h"
#include <omp.h>
struct Path{S seen;unsigned w;};
using Group=vector<Path>;
using Bank=vector<Group>;
Bank half(int n){
    Bank r(12096);
    auto go=[&](auto &&dfs,int i,int k,S a,unsigned w)->void{
        if(!k){r[i].push_back({a,w});return;}
        for(int h=0;h<8;h++){
            int j=nodes[i].next[h];
            if(i!=j)dfs(dfs,j,k-1,join(a,nodes[j].covered),(w<<3)|h);
        }
    };
    go(go,0,n,nodes[0].covered,0);
    for(auto& b:r){
        sort(b.begin(),b.end(),[](auto &a,auto&b){return tie(a.seen,a.w)<tie(b.seen,b.w);});
        b.erase(unique(b.begin(),b.end(),[](auto&a,auto&b){return a.seen==b.seen;}),b.end());
    }
    return r;
}
using Row=array<U,W>;
vector<Row> residual(const Group& b){
    vector<Row> ret(b.size());
    for(int i=0;i<(int)b.size();i++){
        Row &r=ret[i];r.fill(~0ULL);
        r.back()=(1ULL<<(4050%64))-1;
        for(int a:axes)if(covers(b[i].seen,bitof[a]))
            for(int k=0;k<W;k++)r[k]&=~difference[a][k];
    }
    return ret;
}
inline bool complete(const Row&a,const Row&b){
    for(int k=0;k<W;k++)if(a[k]&b[k])return false;
    return true;
}
string reversePath(unsigned w,int n){
    string z;while(n--){z+=char('0'+int(w&7));w>>=3;}return z;
}
string emit(const Path &a,const Path &b,int n){
    string w=reversePath(a.w,n/2);reverse(w.begin(),w.end());w+=reversePath(b.w,n-n/2);
    return w;
}
int main(int argc,char**argv){
    build();
    int n=atoi(argv[1]);
    Bank a=half(n/2),tmp;if(n%2)tmp=half(n-n/2);auto& b=n%2?tmp:a;
    long long tests=0,good=0,hits=0;
    vector<string> words[12096];
    #pragma omp parallel for schedule(dynamic,1) reduction(+:tests,good,hits)
    for(int e=0;e<12096;e++){
        if(a[e].empty()||b[e].empty())continue;
        auto A=residual(a[e]),B=n%2?residual(b[e]):vector<Row>();auto &D=n%2?B:A;
        for(int i=0;i<(int)A.size();i++){
            int limit=n%2?D.size():i+1;
            tests+=limit;
            for(int j=0;j<limit;j++){
                if(!complete(A[i],D[j]))continue;
                ++good;
                if(n<=14){words[e].push_back(emit(a[e][i],b[e][j],n));continue;}
                S u=join(a[e][i].seen,b[e][j].seen);
                bool ok=false;
                for(int l=0;l<135&&!ok;l++)for(S o:outer[l])if(covers(u,o)){
                    for(S p:pairset[l])if(covers(u,p)){
                        ok=true;++hits;
                        words[e].push_back(emit(a[e][i],b[e][j],n));break;
                    }
                    break;
                }
            }
        }
    }
    cerr<<n<<" "<<tests<<" "<<good<<" "<<hits<<endl;
    for(auto&ws:words)for(auto&w:ws)cout<<w<<'\n';
}
