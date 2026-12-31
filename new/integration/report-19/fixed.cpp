// Exhaust the remaining fixed 12-question patterns with the first odd column fixed.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using U=uint32_t;
using B=array<uint8_t,15>;
using Word=array<U,16>;
U odd[80],evenCol[15];
Word values[80];
int kind[16][16];
vector<B> choices[8];
long long tested[13], passed[13], good[13];
void examine(int l,const Word& w){
    ++tested[l];
    B need{};
    int required=0;
    for(int i=0;i<16;i++)for(int j=0;j<i;j++){
        int d=popcount(w[i]^w[j]);
        int a=max(0,5-min(d,l-d));
        if(a>12-l)return;
        auto &q=need[kind[i][j]];
        if(a>q){
            required+=a-q; q=a;
            if(required>8*(12-l))return;
        }
    }
    ++passed[l];
    for(const auto& v:choices[12-l]){
        bool ok=true;
        for(int i=0;i<15;i++)if(v[i]<need[i]){ok=false;break;}
        if(ok){++good[l];break;}
    }
}
void selectCols(const int* available,int n,int l,const Word &w){
    if(l>=5)examine(l,w);
    if(l==12||n+l<5)return;
    int next[80];
    for(int k=0;k<n;k++){
        int a=available[k],m=0;
        for(int j=k+1;j<n;j++){
            int b=available[j],p=popcount(odd[a]^odd[b]);
            if(12<=p&&p<=20)next[m++]=b;
        }
        Word child;
        for(int i=0;i<16;i++)child[i]=2*w[i]+values[a][i];
        selectCols(next,m,l+1,child);
    }
}
int main(){
    for(auto &v:evenCol)cin>>v;
    for(auto &v:odd)cin>>v;
    assert(cin.good());
    vector<int> rep;
    vector<U> labels;
    for(int i=0;i<32;i++){
        U label=0;
        for(auto v:evenCol)label=2*label+((v>>i)&1);
        auto it=find(labels.begin(),labels.end(),label);
        if(it==labels.end()){labels.push_back(label);rep.push_back(i);}
        else for(auto v:odd)assert(((v>>i)^(v>>rep[it-labels.begin()]))&1);
    }
    assert(labels.size()==16);
    for(int i=0;i<16;i++)for(int j=0;j<i;j++){
        U u=labels[i]^labels[j];
        auto it=find(labels.begin(),labels.end(),u);
        assert(u && it!=labels.end() && popcount(u)==8);
        kind[i][j]=it-labels.begin();assert(kind[i][j]<15);
    }
    assert(labels[15]==0);
    for(U mask=0;mask<(1u<<15);mask++)if(popcount(mask)<=7){
        B rhs{};
        for(int i=0;i<15;i++)rhs[i]=popcount(mask&labels[i]);
        choices[popcount(mask)].push_back(rhs);
    }
    int pool[80],n=0;
    for(int j=0;j<80;j++){
        for(int i=0;i<16;i++)values[j][i]=(odd[j]>>rep[i])&1;
        int d=popcount(odd[0]^odd[j]);
        if(d>=12&&d<=20)pool[n++]=j;
    }
    selectCols(pool,n,1,values[0]);
    for(int j=5;j<=12;j++){
        cout<<j<<" "<<tested[j]<<" "<<passed[j]<<" "<<good[j]<<endl;
        assert(good[j]==0);
    }
}
