#define EMBED
#include "price.cpp"
unordered_set<U> failed;
long long visitsPaid;
string paid(const S&s,const H&h,int f,int t){
    if(s.none())return "null";
    U k=key(s,h,f,t);if(failed.count(k))return "";
    ++visitsPaid;
    auto [z,a]=freeInfo(s,h,f,t);
    if(z==inf)return "";
    if(h.count()==16&&a==0)return "null";
    vector<pair<int,int>> order;
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];if(p.any()&&safe(s^p,p))order.emplace_back(-int(p.count()),x);
    }
    sort(order.begin(),order.end());
    for(auto [n,x]:order){
        S p=s&hits[x];H b=grow(h,x);
        assert(freeInfo(s^p,h,f,t).cost+freeInfo(p,b,f,t).cost==z);
        string l=paid(s^p,h,f,t);if(l.empty())continue;
        string r=paid(p,b,f,t);if(!r.empty())return "["+to_string(x)+","+l+","+r+"]";
    }
    if(t)for(int j=0;j<8;j++){
        int g=chart[f].to[j];
        if(g==f||toll*s.count()+freeInfo(s,h,g,t-1).cost!=z)continue;
        string b=paid(s,h,g,t-1);if(!b.empty())return "["+to_string(-1-j)+","+b+"]";
    }
    failed.insert(k);return "";
}
int main(int argc,char**argv){
    load(argv[1]);ifstream inp(argv[2]);Q gain;inp>>gain>>scale;
    for(int i=0;i<N;i++){int f;inp>>f>>price[i];assert(inp&&f==roots[i]&&abs(price[i])<10*scale);}
    if(argc>3){
        // First measure the free one-trial minima.
        Z copy[N];for(int j=0;j<N;j++){copy[j]=price[j];price[j]=0;}
        init();for(int j=0;j<N;j++){Z m=freeInfo(full,zero,roots[j],5).cost/scale;immediate[j]=m.get_si();}
        for(int j=0;j<N;j++)price[j]=copy[j];
        multiplier=10000;
    }
    init();
    for(int f=0;f<12096;f++)if(f==0||label[f]>=0){
        int r=f==0?0:roots[label[f]];
        cout<<f<<" "<<r<<" ";for(int x:lift[f])cout<<x;cout<<" ";
        for(int x:chart[f].v)cout<<x<<" ";
        if(r==f){
            int t=f?5:6;Z z=freeInfo(full,zero,f,t).cost;
            if(f)assert(Q(z-(multiplier-1)*immediate[label[f]]*scale)==270*(gain*scale+price[label[f]]));
            else cerr<<"cold "<<z<<endl;
            string p=paid(full,zero,f,t);
            cerr<<f<<" "<<p.size()<<" "<<visitsPaid<<" "<<failed.size()<<" "<<cacheV.size()<<endl;
            cout<<p;
        }
        cout<<"\n";
    }
}
