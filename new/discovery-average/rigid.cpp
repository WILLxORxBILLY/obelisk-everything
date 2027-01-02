#define EMBED
#include "price.cpp"
// At exact equality, a tie is harmless for aggregate flow only if all
// minimizing actions have identical turn totals and orbit exit counts.
using Flow=array<int,N+1>;
long long ties,unequal;
unordered_map<U,Flow> flows;
Flow flow(const S&s,const H&h,int f,int t){
    if(s.none())return {};
    U k=key(s,h,f,t);if(flows.count(k))return flows.at(k);
    auto a=freeInfo(s,h,f,t);assert(a.cost<inf);
    Flow out{};bool seen=false;
    if(a.action>0){
        int x=a.action;S p=s&hits[x];
        out=flow(s^p,h,f,t);Flow r=flow(p,grow(h,x),f,t);
        for(int j=0;j<=N;j++)out[j]+=r[j];
    }else{
        if(a.action==0){out[label[f]]=1;seen=true;}
        if(t)for(int g:chart[f].to)if(f!=g){
            if(freeInfo(s,h,g,t-1).cost+toll*s.count()!=a.cost)continue;
            Flow b=flow(s,h,g,t-1);b[N]+=s.count();
            if(seen){++ties;if(out!=b)++unequal;}
            else{out=b;seen=true;}
        }
        assert(seen);
    }
    return flows[k]=out;
}
int main(int argc,char**argv){
    load(argv[1]);ifstream input(argv[2]);Q gain;input>>gain>>scale;
    for(int f:roots){int r;input>>r>>price[label[f]];assert(input&&r==f);}
    init();
    for(int i=0;i<N;i++){
        int f=roots[i];assert(Q(freeInfo(full,zero,f,5).cost)==270*(gain*scale+price[i]));
        auto b=flow(full,zero,f,5);cout<<f;
        for(int n:b)cout<<" "<<n;
        cout<<"\n";
    }
    auto cold=flow(full,zero,0,6);assert(accumulate(cold.begin(),cold.end()-1,0)==270);
    assert(!unequal);
    cerr<<flows.size()<<" residuals "<<ties<<" ties "<<unequal<<" unequal"<<endl;
}
