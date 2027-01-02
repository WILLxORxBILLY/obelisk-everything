// Independent coverage check by all 2^21 simple graphs, and guard audit
// by testing fresh truth tables at every node. No carried candidate sets.
#include <array>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
using namespace std;
using Table=array<int,7>;
using Counts=array<int,5>;
int pc(int v){return __builtin_popcount(v);}
int cls[1<<21];
int encode(Table g, Table p){
    int t=0;
    for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)
        t=2*t+((g[p[i]]>>p[j])&1);
    return t;
}
Table decode(int t){
    Table h{};
    for(int i=5;i>=0;i--)for(int j=6;j>i;j--){
        if(t&1){h[i]|=1<<j;h[j]|=1<<i;}
        t>>=1;
    }
    return h;
}
bool valid(Table g,int s){
    if(!(pc(s)%2))return false;
    for(int r:g)if(pc(r)%2)return false;
    for(int i=0;i<6;i++){
        int j=i;
        while(j<7 && !(g[j]>>i&1))j++;
        if(j==7)return false;
        swap(g[i],g[j]);
        for(int l=i+1;l<7;l++)if(g[l]>>i&1)g[l]^=g[i];
    }
    return true;
}
int row[130],cmd[130];
Table h;
Counts c;
bool ok(int n){
    for(int p=0;p<n;p++){
        bool found=false;
        for(int r=0;r<7;r++){
            bool pass=true;
            for(int l=0;l<n;l++){
                bool hot=row[l]>>cmd[p]&1;
                if(hot && cmd[p]!=cmd[l] && !((row[l]^row[p])>>r&1)){
                    pass=false;break;
                }
            }
            if(pass){found=true;break;}
        }
        if(!found)return false;
    }
    return true;
}
void visit(int n){
    c[0]++;c[1]=max(c[1],n);
    for(int j=0;j<n;j++)if(row[n]==row[j]){
        if(j!=0)return;
        int odd=0,m=0,e=0;
        for(int i=0;i<n;i++){
            odd^=1<<cmd[i];m|=1<<cmd[i];
            for(int z=0;z<i;z++)e^=cmd[i]==cmd[z] ||
                (cmd[z]>cmd[i] && (h[cmd[i]]>>cmd[z]&1));
        }
        assert(!odd||odd==127);
        c[2]=max(c[2],pc(m));
        if(!e||odd)c[3]=max(c[3],pc(m));
        c[4]+=m==127;
        return;
    }
    for(int i=0;i<7;i++)if(row[n]>>i&1){
        cmd[n]=i;row[n+1]=row[n]^h[i];
        if(ok(n+1))visit(n+1);
    }
}
int main(){
    ifstream f("guard-audit.txt");
    int k,tests=0,graphs=0;
    while(f>>k){
        for(int& v:h)f>>v;
        f>>row[0];
        Counts ref;
        for(int& v:ref)f>>v;
        assert(f);
        Table p{0,1,2,3,4,5,6};
        if(row[0]==3)do{
            int t=encode(h,p);
            assert(!cls[t]||cls[t]==k+1);cls[t]=k+1;
        }while(next_permutation(p.begin(),p.end()));
        c={};visit(0);assert(c==ref);tests++;
    }
    for(int i=0;i<1<<21;i++){
        bool good=valid(decode(i),i);
        assert(good==bool(cls[i]));
        graphs+=good;
    }
    assert(graphs==6976&&tests==630);
    cout<<"All 2097152 graphs screened, "<<graphs<<" admissible, "<<tests<<" rooted guard audits agree\n";
}
