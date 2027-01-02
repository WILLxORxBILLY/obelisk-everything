#include "graph.h"
long long paths[24],full[24],total[24];int mx[24],mn[24],route[32],vtx[32],best;
alignas(64) U lefts[24][64];
bool fits(S all,int n){
 for(int i=0;i<135;i++){
    for(S o:outer[i])if(covers(all,o)){
        for(S p:pairset[i])if(covers(all,p)){
           cout<<"panel "<<n<<" "<<axes[i]<<" ";
           for(int j=0;j<n;j++)cout<<route[j];
           auto b=join(p,o);
           for(int a:axes)if(covers(b,bitof[a]))cout<<" "<<a;
           cout<<endl;return true;
        }
        break;
    }
 }
 return false;
}
void dfs(int v,int n,S all){
    ++paths[n];
    int sz=count(all);mx[n]=max(mx[n],sz);total[n]+=sz;
    int open=0;
    for(int j=0;j<64;j++)open+=__builtin_popcountll(lefts[n][j]);
    if(open<mn[n]){
        mn[n]=open;
        if(!open){cout<<"first force "<<n<<" "<<sz<<" ";for(int j=0;j<n;j++)cout<<route[j];cout<<endl;}
    }
    if(open==0){full[n]++;if(fits(all,n))best=n-1;}
    if(n>=best)return;
    vtx[n]=v;
    for(int a=0;a<8;a++){
        int u=nodes[v].next[a];if(u==v||(n&&u==vtx[n-1]))continue;
        route[n]=a;
        for(int j=0;j<64;j++)lefts[n+1][j]=lefts[n][j]&~hit[u][j];
        dfs(u,n+1,join(all,nodes[u].covered));
    }
}
int main(int argc,char**argv){
 build();best=atoi(argv[1]);fill(mn,mn+24,5000);
 for(int i=0;i<4050;i++)if(!(hit[0][i/64]>>(i%64)&1))lefts[0][i/64]|=1ULL<<(i%64);
 dfs(0,0,nodes[0].covered);
 for(int i=0;paths[i];i++)cout<<i<<" "<<paths[i]<<" "<<mn[i]<<" "<<full[i]<<" "<<mx[i]<<" "<<double(total[i])/paths[i]<<endl;
}
