#include <bits/stdc++.h>
using namespace std;
using R=array<uint64_t,3>;
struct Hash{size_t operator()(const R&q)const{return q[0]*11995408973635179863ULL+(q[1]*612558197ULL^q[2]*32416190071ULL);}};
int main(){
    int a[135],c[135],t[8][135];R first={};
    for(int i=0;i<135;i++){
        int b;cin>>a[i]>>c[i]>>b;if(b)first[i/64]|=1ULL<<(i%64);
        for(auto& r:t)cin>>r[i];
    }
    assert(cin);
    unordered_set<R,Hash> seen;deque<R> q;seen.insert(first);q.push_back(first);
    int best[2]={1000,1000};long long hist[2][160]={};
    while(!q.empty()){
        R r=q.front();q.pop_front();
        int cost=0,m=0;R u[8]={};
        for(int j=0;j<3;j++){
            for(auto w=r[j];w;w&=w-1){
                int i=j*64+__builtin_ctzll(w);
                cost+=c[i];m=max(m,c[i]);
                for(int k=0;k<8;k++){
                    auto n=t[k][i];u[k][n/64]|=1ULL<<(n%64);
                }
            }
        }
        for(int s=0;s<=int(m<=3);s++){
            hist[s][cost]++;
            if(cost<best[s]){
                best[s]=cost;cout<<"min "<<s<<" "<<cost;
                for(int i=0;i<135;i++)if(r[i/64]>>(i%64)&1)cout<<" "<<a[i];
                cout<<endl;
            }
        }
        for(auto &v:u)if(seen.insert(v).second)q.push_back(v);
        if(seen.size()>12000000)return 2;
    }
    cout<<"orbit "<<seen.size()<<endl;
    for(int s=0;s<2;s++)for(int i=0;i<160;i++)if(hist[s][i])cout<<s<<" "<<i<<" "<<hist[s][i]<<endl;
}
