#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using C=array<int,10>;
using S=array<U,3>;
S bitof[256];
int axes[135],T[8][256],root;
C init;
map<C,int> idx;
struct Node{int next[8];S covered;};
Node nodes[12096];
vector<S> pairset[135],outer[135];
inline S join(S a,S b){return {a[0]|b[0],a[1]|b[1],a[2]|b[2]};}
inline bool covers(S a,S b){return (!(~a[0]&b[0]))&&(!(~a[1]&b[1]))&&(!(~a[2]&b[2]));}
inline int count(S a){return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2]);}
constexpr int W=64;
U difference[256][W],hit[12096][W];
void build(){
 for(int i=0;i<135;i++){
    int x;cin>>x;axes[i]=x;bitof[x][i/64]=1ULL<<(i%64);
 }
 for(int &v:init)cin>>v;
 for(auto &a:T)for(int &v:a)cin>>v;
 for(int i=0;i<4050;i++)for(int j=0;j<8;j++){
    int a;cin>>a;difference[a][i/64]|=1ULL<<(i%64);
 }
 int base[672][30];
 for(auto &b:base)for(int &v:b)cin>>v;
 for(int i=0;i<135;i++){
    int g[256];for(int &v:g)cin>>v;
    for(auto &b:base){
        S m={};for(int v:b)m=join(m,bitof[g[v]]);
        assert(count(m)==30);pairset[i].push_back(m);
    }
    for(int j=0;j<64;j++){
        S m={};for(int k=0;k<8;k++){int v;cin>>v;m=join(m,bitof[v]);}
        assert(count(m)==8);outer[i].push_back(m);
    }
 }
 assert(cin);
 sort(init.begin(),init.end());
 vector<C> Q{init};idx[init]=0;
 for(size_t i=0;i<Q.size();i++){
    C g=Q[i];auto&z=nodes[i];
    for(int v:g){
        z.covered=join(z.covered,bitof[v]);
        for(int j=0;j<W;j++)hit[i][j]|=difference[v][j];
    }
    for(int a=0;a<8;a++){
        C h;for(int j=0;j<10;j++)h[j]=T[a][g[j]];
        sort(h.begin(),h.end());
        if(!idx.count(h)){idx[h]=Q.size();Q.push_back(h);}
        z.next[a]=idx[h];
    }
 }
 assert(Q.size()==12096);
}
