#define EMBED
#include "price.cpp"
Z gap;unordered_set<U> seen;
void margin(const S&s,const H&h,int f,int t){
    if(s.none()||!seen.insert(key(s,h,f,t)).second)return;
    auto a=freeInfo(s,h,f,t);assert(a.cost<inf);
    if(a.action>0){
        int x=a.action;S p=s&hits[x];
        margin(s^p,h,f,t);margin(p,grow(h,x),f,t);return;
    }
    auto check=[&](Z v){
        assert(v>=a.cost);
        if(v>a.cost)gap=min(gap,Z((v-a.cost)*270/s.count()));
    };
    if(h.count()==16&&label[f]>=0)check(price[label[f]]);
    if(t)for(int g:chart[f].to)if(g!=f){
        auto v=freeInfo(s,h,g,t-1);
        if(v.cost==inf)continue;
        Z w=v.cost+toll*s.count();check(w);
        if(w==a.cost)margin(s,h,g,t-1);
    }
}
int main(int argc,char**argv){
    load(argv[1]);ifstream input(argv[2]);Q gain;input>>gain>>scale;
    for(int f:roots){int r;input>>r>>price[label[f]];assert(input&&r==f);}
    init();gap=scale*270;
    vector<Row> stationary;
    for(int f:roots){
        margin(full,zero,f,5);
        Row r;recover(r,full,zero,f,5);stationary.push_back(r);
    }
    Q delta=Q(gap)/scale/270;assert(delta>0);
    cerr<<"strict margin "<<delta<<" "<<delta.get_d()<<endl;
    Z b[N],unit=scale;
    for(int i=0;i<N;i++){b[i]=price[i];price[i]=0;}scale=1;
    int lastDifferent=0;
    for(int n=1;n<60;n++){
        Z lo=0,hi=0;
        for(int i=0;i<N;i++){
            Z z=unit*price[i]-scale*b[i];
            if(!i||z<lo)lo=z;
            if(!i||z>hi)hi=z;
        }
        Q span=Q(hi-lo)/scale/unit;
        cerr<<"trial "<<n<<" span "<<span.get_d();
        if(span<delta){cerr<<" certified from "<<lastDifferent+1<<endl;return 0;}
        init();Z next[N];int different=0;
        for(int i=0;i<N;i++){
            auto f=roots[i];next[i]=freeInfo(full,zero,f,5).cost;
            auto &r=stationary[i];Z cost=r.cost*scale;
            for(int j=0;j<N;j++)cost+=price[j]*r.exits[j];
            assert(next[i]<=cost);
            if(next[i]<cost){lastDifferent=n;++different;}
        }
        cerr<<" different "<<different<<"\n"<<flush;
        cout<<n;for(auto&x:next)cout<<" "<<x;cout<<endl;
        for(int i=0;i<N;i++)price[i]=next[i]-next[0];
        scale*=270;
        for(auto&x:price)assert(abs(x)<10*scale);
    }
    return 1;
}
