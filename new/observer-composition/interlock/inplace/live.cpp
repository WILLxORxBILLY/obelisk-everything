// Direct simulation. Every slot lookup uses the supplied schedule. No shortcut by graph.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
int main(int argc,char** argv){
    assert(argc==2);
    ifstream in(argv[1],ios::binary);
    auto load=[&](int n){unsigned v=0;for(int i=0;i<n;i++){int t=in.get();assert(t>=0);v|=unsigned(t)<<(8*i);}return v;};
    array<vector<uint8_t>,37> lib;
    for(auto& v:lib){v.resize(load(2));for(auto& c:v){c=load(1);assert(c<64);}}
    struct Run{unsigned char k;array<unsigned,8> p;};
    vector<Run> runs(23985);
    for(auto& r:runs){
        r.k=load(1);assert(r.k<37);unsigned m=load(3);unsigned mask=0;
        for(auto& i:r.p){i=m&7;mask|=1u<<i;m>>=3;}assert(mask==255);
    }
    assert(in.get()==EOF);
    // ROWS in E coordinates. Precompute the mathematical T as a simulator convenience.
    unsigned rows[]={22,41,73,134,97,146,148,104};
    static unsigned char T[256][256];
    for(int x=0;x<256;x++){
        unsigned r=0;
        for(int j=0;j<8;j++)if(x>>j&1)r^=rows[j];
        for(int y=0;y<256;y++)T[x][y]=__builtin_parity(r&y)?x^y:y;
    }
    string name;unsigned count=0;
    while(cin>>name){
        array<unsigned,8> v,target;
        for(auto& x:v){cin>>x;assert(x<256);}
        for(auto& x:target){cin>>x;assert(x<256);}
        assert(cin);
        unsigned hits=0,steps=0;bool seen[256]={};
        for(auto a:v)seen[a]=true;
        for(auto& r:runs)for(auto code:lib[r.k]){
            unsigned i=r.p[code>>3],j=r.p[code&7],y=T[v[i]][v[j]];
            if(!steps)assert(i==0&&j==1&&y!=v[j]);
            hits+=unsigned(v[j]!=y);seen[y]=true;v[j]=y;steps++;
        }
        assert(v==target && steps==357180390);
        cout<<name<<" hits "<<hits<<" misses "<<steps-hits<<" grades "<<std::count(seen,seen+256,true)<<" final";
        for(auto x:v)cout<<' '<<x;
        cout<<endl;count++;
    }
    assert(count==12);
}
