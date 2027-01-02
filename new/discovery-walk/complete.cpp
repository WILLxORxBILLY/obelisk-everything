#include "graph.h"
// Last two moves indexed by ordered actor pair. Self loops excluded. Returns allowed.
struct Tail{U any; U options[4050];};
Tail tail[12096];
struct Stats{U pre=0,full=0,ok=0;};
struct Trace{U w;S seen;int center,basis,ov;};
static vector<Trace> routes[8];
static Stats stats[8];
static U pending[8][24][W];
static int target;
void record(int tid,S seen,U w){
    auto &s=stats[tid];s.full++;
    if(target<12)routes[tid].push_back({w,seen,-1,-1,-1});
    
    for(int i=0;i<135;i++){
        bool any=false;
        for(int j=0;j<64;j++)if(covers(seen,outer[i][j])){any=true;break;}
        if(!any)continue;
        for(int k=0;k<672;k++)if(covers(seen,pairset[i][k])){
            for(int j=0;j<64;j++)if(covers(seen,outer[i][j])){
                ++s.ok;routes[tid].push_back({w,seen,i,k,j});
            }
        }
    }
}
void visit(int tid,int v,int n,U w,S seen){
    U *left=pending[tid][n];
    if(n==target-2){
        ++stats[tid].pre;
        auto &f=tail[v];U r=f.any;
        for(int j=0;j<W;j++)for(U z=left[j];z;z&=z-1){
            r&=f.options[64*j+__builtin_ctzll(z)];
            if(!r)return;
        }
        for(;r;r&=r-1){
            int k=__builtin_ctzll(r),u=nodes[v].next[k>>3],z=nodes[u].next[k&7];
            record(tid,join(seen,join(nodes[u].covered,nodes[z].covered)),(w<<6)|k);
        }
        return;
    }
    for(int a=0;a<8;a++){
        int u=nodes[v].next[a];if(u==v)continue;
        U *next=pending[tid][n+1];
        for(int j=0;j<W;j++)next[j]=left[j]&~hit[u][j];
        visit(tid,u,n+1,(w<<3)|a,join(seen,nodes[u].covered));
    }
}
int main(int argc,char**argv){
    build();
    target=atoi(argv[1]);assert(3<=target&&target<=16);
    #pragma omp parallel for
    for(int v=0;v<12096;v++){
        auto &f=tail[v];
        for(int i=0;i<64;i++){
            int u=nodes[v].next[i>>3],z=nodes[u].next[i&7];if(u==v||z==u)continue;
            U b=1ULL<<i;f.any|=b;
            for(int j=0;j<W;j++){
                for(U m=(hit[u][j]|hit[z][j])&~hit[v][j];m;m&=m-1)
                    f.options[64*j+__builtin_ctzll(m)]|=b;
            }
        }
    }
    #pragma omp parallel for schedule(dynamic,1)
    for(int a=0;a<8;a++){
        int u=nodes[0].next[a];if(u==0)continue;
        for(int i=0;i<4050;i++)if(!((hit[0][i/64]|hit[u][i/64])>>(i%64)&1))
            pending[a][1][i/64]|=1ULL<<(i%64);
        visit(a,u,1,a,join(nodes[0].covered,nodes[u].covered));
    }
    U a=0,b=0,c=0;
    for(int i=0;i<8;i++){
        a+=stats[i].pre;b+=stats[i].full;c+=stats[i].ok;
        for(auto &r:routes[i]){
            cout<<oct<<r.w<<dec;
            if(r.center>=0){
                cout<<" "<<axes[r.center];
                S p=join(pairset[r.center][r.basis],outer[r.center][r.ov]);
                for(int x:axes)if(covers(p,bitof[x]))cout<<" "<<x;
            }
            cout<<"\n";
        }
    }
    cerr<<target<<" "<<a<<" "<<b<<" "<<c<<endl;
}
