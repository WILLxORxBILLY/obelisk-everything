// Incremental spanning forests of the same-word pair graphs.
#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <cassert>
#include <vector>
using namespace std;
constexpr int N=256;
int n,action[6][N],p[N];
struct Edge { int a,b,depth; };
Edge edges[N];
int root(int i){while(p[i]!=i){p[i]=p[p[i]];i=p[i];}return i;}
int compute(int x,int y,int mask){
    iota(p,p+n,0);
    int hi=0;
    auto insert=[&](int a,int b,int d){
        int i=root(a),j=root(b);
        if(i==j)return;
        p[i]=j;edges[hi++]={a,b,d};
    };
    insert(x,y,0);
    for(int i=0;i<hi && hi<n-1;i++){
        auto e=edges[i];
        for(int j=0;j<6;j++)if(mask&(1<<j))
            insert(action[j][e.a],action[j][e.b],e.depth+1);
    }
    return hi;
}
int main(){
    cin>>n;assert(n>=2 && n<=N);
    for(auto &col:action)for(int i=0;i<n;i++){cin>>col[i];assert(cin && col[i]>=0 && col[i]<n);}
    for(int mask=0;mask<64;mask++){
        int links=0,depth=-1,failx=-1,faily=-1,tested=0;
        for(int x=0;x<n && (failx==-1 || mask==63);x++)
            for(int y=x+1;y<n;y++){
                int m=compute(x,y,mask);links+=m;tested++;
                int d=(m==n-1?edges[m-1].depth:-1);
                if(mask==63)cout<<"P "<<x<<" "<<y<<" "<<n-m<<" "<<d<<"\n";
                if(d<0){failx=x;faily=y;if(mask!=63)break;}
                depth=max(depth,d);
            }
        cout<<"M "<<mask<<" "<<tested<<" "<<links<<" "<<failx<<" "<<faily<<" "<<depth<<"\n";
    }
}
