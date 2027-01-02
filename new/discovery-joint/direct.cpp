// Independent table check. Never computes a sign span, incidence graph, or charge.
#include <bits/stdc++.h>
using namespace std;
using F=array<int,10>;
using R=bitset<4320>;
int P[8][256],V[4320][256];
R absent[256];
vector<vector<int>> blocks;
map<F,int> id;
vector<F> frames;
map<int,int> hidden[5],suffix;
F moveFrame(F f,int j){
    for(int&x:f)x=P[j][x];
    sort(f.begin(),f.end());return f;
}
void visit(F f,int d,R s){
    for(int x:f)s&=absent[x];
    hidden[d][s.count()]++;
    if(d==4){
        if(!id.count(f)){id[f]=frames.size();frames.push_back(f);}
    }else for(int j=0;j<8;j++)visit(moveFrame(f,j),d+1,s);
}
int main(){
    F f;for(int&x:f)cin>>x;
    for(auto&r:P)for(int&x:r)cin>>x;
    map<string,vector<int>> groups;
    for(int i=0;i<4320;i++){
        string mask;
        for(int v=0;v<256;v++){
            cin>>V[i][v];assert(cin&&V[i][v]>=0&&V[i][v]<=2);
            absent[v][i]=V[i][v]==1;
            mask+=char(V[i][v]==1);
        }
        groups[mask].push_back(i);
    }
    for(auto&[k,v]:groups){assert(v.size()==16);blocks.push_back(v);}
    R full;full.set();visit(f,0,full);
    for(int d=0;d<=4;d++){
        int n=0;for(auto [k,m]:hidden[d])n+=m;
        cout<<"depth "<<d<<" words "<<n<<" least invisible "<<hidden[d].begin()->first<<"\n";
        assert(n==(1<<(3*d)));if(d<4)assert(hidden[d].begin()->first>0);
    }
    cout<<"distinct fourth frames "<<frames.size()<<" patterns "<<blocks.size()<<"\n";
    for(auto a:frames)for(int j=0;j<8;j++){
        auto b=moveFrame(a,j);
        for(auto&g:blocks){
            array<int,20> slots{};int n=0;
            for(auto&z:{a,b})for(int x:z)if(V[g[0]][x]!=1)slots[n++]=x;
            array<int,16> code{};
            for(int k=0;k<16;k++)for(int q=0;q<n;q++)code[k]=2*code[k]+(V[g[k]][slots[q]]==2);
            sort(code.begin(),code.end());
            for(int l=0,r;l<16;l=r){
                r=l+1;while(r<16&&code[r]==code[l])r++;
                suffix[r-l]+=r-l;
            }
        }
    }
    for(auto [k,n]:suffix)cout<<"residual multiplicity "<<k<<" state incidences "<<n<<"\n";
    assert(suffix.begin()->first>=2);
}
