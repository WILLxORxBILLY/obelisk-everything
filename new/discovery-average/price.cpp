#include "world.h"
#include <gmpxx.h>
using Z=mpz_class;
using Q=mpq_class;
Z scale=1,price[N],inf,toll;
int multiplier=1,immediate[N];
struct Value{Z cost;int action;};
unordered_map<U,Value> cacheV;
Value stop[12096][7];
void init(){
    cacheV.clear();
    toll=scale*multiplier;inf=10000*toll;
    for(int t=0;t<=6;t++)for(int f=0;f<12096;f++){
        Value a{label[f]>=0?price[label[f]]:inf,0};
        if(t)for(int j=0;j<8;j++){
            int g=chart[f].to[j];
            Z v=toll+stop[g][t-1].cost;
            if(v<a.cost)a={v,-1-j};
        }
        stop[f][t]=a;
    }
}
Value freeInfo(const S&s,const H&h,int f,int t){
    if(s.none())return {0,0};
    if(distK[f]>t)return {inf,0};
    if(h.count()==16){assert(s.count()==1);return stop[f][t];}
    if(!room(s,h,f,t))return {inf,0};
    U k=key(s,h,f,t);auto it=cacheV.find(k);
    if(it!=cacheV.end())return it->second;
    Value ans{inf,0};
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];if(p.none())continue;
        Z u=freeInfo(s^p,h,f,t).cost;
        if(u<inf){
            Z v=freeInfo(p,grow(h,x),f,t).cost;
            if(v<inf)ans={u+v,x};
        }
        return cacheV[k]=ans;
    }
    if(t)for(int j=0;j<8;j++){
        int g=chart[f].to[j];if(f==g)continue;
        Z u=freeInfo(s,h,g,t-1).cost+toll*s.count();
        if(u<ans.cost)ans={u,-1-j};
    }
    return cacheV[k]=ans;
}
struct Row{int cost=0, exits[N]{};};
void recover(Row&r,S s,H h,int f,int t){
    if(!s.any())return;
    auto [z,x]=freeInfo(s,h,f,t);
    assert(z<inf);
    if(x==0){assert(h.count()==16&&label[f]>=0);r.exits[label[f]]++;return;}
    if(x<0){r.cost+=s.count();recover(r,s,h,chart[f].to[-1-x],t-1);}
    else{S p=s&hits[x];recover(r,s^p,h,f,t);recover(r,p,grow(h,x),f,t);}
}
Q solve(const vector<Row>&rows){
    Q a[N][N+1];
    for(int i=0;i<N;i++){
        a[i][0]=270;
        for(int j=1;j<N;j++)a[i][j]=(i==j?270:0)-rows[i].exits[j];
        a[i][N]=rows[i].cost;
    }
    for(int j=0;j<N;j++){
        int k=j;while(k<N&&a[k][j]==0)k++;
        if(k==N)throw runtime_error("multiple recurrent classes");
        swap(a[j],a[k]);Q pivot=a[j][j];
        for(int i=j;i<=N;i++)a[j][i]/=pivot;
        for(int i=0;i<N;i++)if(i!=j){
            Q factor=a[i][j];for(int l=j;l<=N;l++)a[i][l]-=factor*a[j][l];
        }
    }
    scale=1;
    for(int i=0;i<N;i++)scale=lcm(scale,a[i][N].get_den());
    for(int i=1;i<N;i++)price[i]=a[i][N].get_num()*(scale/a[i][N].get_den());
    for(auto&z:price)assert(abs(z)<10*scale);
    return a[0][N];
}
Q optimize(){
    vector<Row> rows(N);Q mean;
    for(int iter=0;iter<50;iter++){
        init();
        int improved=0;
        for(int i=0;i<N;i++){
            auto z=freeInfo(full,zero,roots[i],5).cost;
            assert(z<inf);
            z-=(multiplier-1)*immediate[i]*scale;
            if(iter==0||Q(z)<270*(mean*scale+price[i])){
                rows[i]=Row{};recover(rows[i],full,zero,roots[i],5);improved++;
                if(iter==0)immediate[i]=rows[i].cost;
                if(multiplier>1)assert(rows[i].cost==immediate[i]);
            }else assert(Q(z)==270*(mean*scale+price[i]));
        }
        if(iter==0)for(auto&r:rows)cerr<<r.cost<<" "; 
        cerr<<"\nround "<<iter<<" improved "<<improved<<" cache "<<cacheV.size()<<endl;
        if(!improved)return mean;
        mean=solve(rows);cerr<<"gain "<<setprecision(14)<<mean.get_d()<<" scale "<<scale<<endl;
    }
    throw runtime_error("no convergence");
}
#ifndef EMBED
int main(int argc,char**argv){
    if(argc>2)multiplier=10000;
    load(argv[1]);Q mean=optimize();cout<<mean<<" "<<scale<<"\n";
    for(int i=0;i<N;i++)cout<<roots[i]<<" "<<price[i]<<"\n";
}
#endif
