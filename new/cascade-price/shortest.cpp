// Lexicographic enumeration of the grade-admissible paths, both control orientations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <queue>
using namespace std;
using P=array<int,5>;
int nxt[5][3][120],dist0[1728000],child[1728000][5],w[40];
P id={1,2,3,4,5},goal={2,3,1,4,5};
int letter[]={0,1,2,4,8},aa[]={0,1,2,3,4},bb[]={0,2,3,4,5};
P step(P p,int c,int x,int sign){
    int u=c?aa[c]:x==1?2:1,v=c?bb[c]:x==0?2:3;
    int s=c?1:sign;
    for(int& a:p){
        int t=a<0?-1:1;
        if(a*t==u)a=-s*t*v;
        else if(a*t==v)a=s*t*u;
    }
    return p;
}
int ds[1728000],startgoal;
uint32_t delta[1728000][5],one[5][3][120];
unordered_map<uint64_t,uint64_t> halfset;
int64_t checked;
bool join(int v,int d,int len,unsigned int signs,bool back,uint64_t tail){
    if(d==len/2){
        uint64_t k=(uint64_t(v)<<30)+signs;
        if(back){halfset.emplace(k,tail);return false;}
        ++checked;
        auto it=halfset.find(k);
        if(it==halfset.end())return false;
        auto m=it->second;
        for(int j=d;j<len;j++){w[j]=m%5;m/=5;}
        return true;
    }
    for(int c=0;c<5;c++){
        int u=child[v][c];
        if((back?ds[u]:dist0[u])>len-d-1)continue;
        w[d]=c;
        if(join(u,d+1,len,signs^delta[back?u:v][c],back,5*tail+c))return true;
    }
    return false;
}
int main(){
    P p=id;map<P,int> ids;
    do{int idx=ids.size();ids[p]=idx;}while(next_permutation(p.begin(),p.end()));
    for(auto [k,j]:ids)for(int i=0;i<5;i++)for(int x=0;x<3;x++){
        P a=step(k,i,x,1);
        for(int l=0;l<2;l++){
            P lift=step(k,i,x,l?-1:1);
            for(int z=0;z<5;z++)if(lift[z]<0)one[i][x][j]|=1u<<(10*x+5*l+z);
        }
        for(int&z:a)z=abs(z);
        nxt[i][x][j]=ids.at(a);
    }
    fill(begin(dist0),end(dist0),100);
    queue<int> q;int g=ids.at(goal);q.push(g);dist0[g]=0;
    while(q.size()){
        int v=q.front();q.pop();
        for(int i=0;i<5;i++){
            int u=nxt[i][0][v%120]+120*(nxt[i][1][v/120%120]+120*nxt[i][2][v/14400]);
            child[v][i]=u;
            delta[v][i]=one[i][0][v%120]|one[i][1][v/120%120]|one[i][2][v/14400];
            if(dist0[u]==100){dist0[u]=dist0[v]+1;q.push(u);}
        }
    }
    assert(dist0[0]==20);
    fill(begin(ds),end(ds),100);
    ds[0]=0;q.push(0);
    while(q.size()){
        int v=q.front();q.pop();
        for(int u:child[v])if(ds[u]==100){ds[u]=ds[v]+1;q.push(u);}
    }
    for(int l=20;l<=30;l+=2){
        halfset.clear();checked=0;
        join(g,0,l,0,true,0);
        bool ok=join(0,0,l,0,false,0);
        cout<<l<<" "<<halfset.size()<<" "<<checked<<" "<<ok<<endl;
        if(ok){
            for(int x=0;x<3;x++)for(int s:{1,-1}){
                P t=id;
                for(int k=0;k<l;k++)t=step(t,w[k],x,s);
                assert(t==(x?id:goal));
            }
            for(int j=0;j<l;j++)cout<<(j?",":"")<<letter[w[j]];
            cout<<endl;return 0;
        }
    }
    return 1;
}
