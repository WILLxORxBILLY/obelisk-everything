#include <bits/stdc++.h>
using namespace std;
using V=__uint128_t;
int dot(int x,int y){return __builtin_parity(x&y);}
int top(V v){if(v>>64)return 127-__builtin_clzll(v>>64);return 63-__builtin_clzll(v);}
int main(){
 int t,u,v;while(cin>>t>>u>>v){
 vector<int>x(121);for(auto& y:x)cin>>y;
 vector<V>L(2048);map<int,vector<int>> G;
 for(int i=0;i<121;i++){
    G[(x[i]&~63)+dot(x[i],u)+2*dot(x[i],v)].push_back(i);
    for(int j=1;j<1024;j++)L[j]|=V(dot(x[i],j))<<i;
 }
 vector<int> corrections;
 for(int i=0;i<64;i++)if(i<min({i^u,i^v,i^u^v}))corrections.push_back(i);
 long long tested=0, survive=0,total=0;
 for(int a=1;a<1024;a++)for(int b=a+1;b<1024;b++)if((a^b)>b)for(int c:corrections){
    V g=(L[a]&L[b])^L[c]; ++tested;
    bool ok=true;vector<pair<int,int>>pairs;
    for(auto& [key,rows]:G){
        int o[2]={-1,-1};
        int n[2]={0,0};
        for(int i:rows){
            int z=(g>>i)&1;if(++n[z]>2){ok=false;break;}
            if(o[z]>=0)pairs.push_back({o[z],i});else o[z]=i;
        }
        if(!ok)break;
    }
    if(!ok)continue;
    ++survive;
    for(int i=0;i<1024;i++)L[1024+i]=L[i]^g;
    auto diff=[&](V f){V m=0;for(auto [i,j]:pairs)m=m*2+(((f>>i)^(f>>j))&1);return m;};
    V D[128]={};int H[128]={};
    for(int i=1;i<1024;i*=2){V d=diff(L[i]);int k=i;while(d){int z=top(d);if(!D[z]){D[z]=d;H[z]=k;break;}d^=D[z];k^=H[z];}}
    auto solve=[&](V val){int k=0;while(val){int z=top(val);if(!D[z])return -1;val^=D[z];k^=H[z];}return k;};
    for(int i=1;i<2048;i++)for(int j=i+1;j<2048;j++)if((i^j)>j){
        ++total;int k=solve(diff(L[i]&L[j])^((V(1)<<pairs.size())-1));
        if(k>=0){cout<<"win "<<t<<" "<<u<<" "<<v<<" "<<a<<" "<<b<<" "<<c<<" "<<i<<" "<<j<<" "<<k<<endl;return 0;}
    }
 }
 cout<<t<<" "<<u<<" "<<v<<" tested "<<tested<<" survive "<<survive<<" total "<<total<<endl;
 }}
