// Independent tensor reconstruction from the quotient coordinates emitted by links.
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
using namespace std;
using W=uint64_t;
using Row=array<int,10>;
int n;
struct Tensor{
    Row m[10]{};
    W d;
    explicit Tensor(W code):d(code){
        for(int i=0;i<n;i++)m[i][i]=1<<i;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n-1;k++){
            if(code&1)for(int u:{i,j,k,n-1})for(int v:{i,j,k,n-1})if(u!=v)
                m[u][v]^=(1<<i)^(1<<j)^(1<<k)^(1<<(n-1))^(1<<u)^(1<<v);
            code>>=1;
        }
    }
    bool fails(int x)const{
        Row a{};
        for(int i=0;i<n;i++)if(x>>i&1)
            for(int j=0;j<n;j++)a[j]^=m[i][j];
        for(int i=0;i<n;i++){
            int t=a[i],z=t;
            while(t){z^=a[countr_zero((unsigned)t)];t&=t-1;}
            if(z)return true;
        }
        return false;
    }
};
int main(int argc,char**argv){
    if(argc!=3)return 1;
    n=stoi(argv[1]);if(n<6||n>9)return 1;
    ifstream f(argv[2]);
    W d,b;
    vector<Tensor> rows;
    while(f>>d>>b)if(b)rows.emplace_back(d);
    if(rows.empty())return 2;
    int x,y,z,u,v;
    while(cin>>x>>y>>z>>u>>v){
        W witness=0;
        for(const auto& t:rows)
            if(!t.fails(x)&&!t.fails(y)&&!t.fails(z)&&!t.fails(u)&&!t.fails(v)){
                witness=t.d;break;
            }
        cout<<x<<" "<<y<<" "<<z<<" "<<u<<" "<<v<<" "<<witness<<endl;
    }
}
