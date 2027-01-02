// Price the same experiment for many horizons. Compile additions, choices
// and moves once. Integer evaluation below never uses floating point to decide.
#include "world.h"
#include <gmpxx.h>
using Z=mpz_class;
using Q=mpq_class;
constexpr int inf=N+1;
struct Op{int a,b,m;bool operator<(const Op&x)const{return tie(a,b,m)<tie(x.a,x.b,x.m);}};
map<Op,int> intern;
vector<Op> ops(N+2);
vector<Z> val(N+2);
unordered_map<U,int> built;
Z unit=1;
Z eval(Op op){
    if(op.m==-1)return val[op.a]+val[op.b];
    if(op.m==0)return min(val[op.a],val[op.b]);
    return op.m*unit+val[op.a];
}
int op(int a,int b,int m){
    if(m<=0&&a>b)swap(a,b);
    if(m==-1){if(b==inf||a==inf)return inf;if(!a)return b;}
    if(m==0){if(a==inf)return b;if(b==inf||a==b)return a;}
    if(m>0&&a==inf)return inf;
    auto [it,added]=intern.emplace(Op{a,b,m},ops.size());
    if(added){ops.push_back(it->first);val.push_back(eval(it->first));}
    return it->second;
}
int finish[12096][7];
int dag(const S&s,const H&h,int f,int t){
    if(!s.any())return 0;
    if(distK[f]>t)return inf;
    if(h.count()==16)return finish[f][t];
    if(!room(s,h,f,t))return inf;
    auto k=key(s,h,f,t);
    auto p=built.find(k);if(p!=built.end())return p->second;
    // Reverse the observation order relative to the pricing solver.
    for(int j=9;j>=0;j--){
        int x=chart[f].v[j];S yes=s&hits[x];if(h[x]||yes.none())continue;
        int a=dag(yes,grow(h,x),f,t);
        if(a==inf)return built[k]=inf;
        return built[k]=op(a,dag(s^yes,h,f,t),-1);
    }
    int a=inf;
    if(t)for(int g:chart[f].to)if(g!=f)a=op(a,dag(s,h,g,t-1),0);
    return built[k]=op(a,0,s.count());
}
void revalue(){
    val[inf]=unit*10000;
    for(size_t i=inf+1;i<ops.size();i++)val[i]=eval(ops[i]);
}
Z smallest;
unordered_set<U> certified;
void test(const S&s,const H&h,int f,int t){
    if(s.none()||!certified.insert(key(s,h,f,t)).second)return;
    Z z=val[dag(s,h,f,t)];
    for(int j=9;j>=0;j--){
        int x=chart[f].v[j];S yes=s&hits[x];if(h[x]||yes.none())continue;
        test(yes,grow(h,x),f,t);test(s^yes,h,f,t);return;
    }
    auto compare=[&](Z diff){
        assert(diff>=0);
        if(diff>0)smallest=min(smallest,Z((270*diff)/s.count()));
    };
    if(h.count()==16&&label[f]>=0)compare(val[label[f]+1]-z);
    if(t)for(int g:chart[f].to)if(g!=f){
        int k=dag(s,h,g,t-1);if(k==inf)continue;
        Z diff=unit*s.count()+val[k]-z;compare(diff);
        if(diff==0)test(s,h,g,t-1);
    }
}
unordered_set<U> failures;
string paid(const S&s,const H&h,int f,int t){
    if(!s.any())return "null";
    U k=key(s,h,f,t);if(failures.count(k))return "";
    int a=dag(s,h,f,t);if(a==inf)return "";
    Z z=val[a];
    if(h.count()==16&&label[f]>=0&&val[label[f]+1]==z)return "null";
    vector<pair<int,int>> opts;
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];if(p.any()&&safe(s^p,p))opts.emplace_back(-int(p.count()),x);
    }
    sort(opts.begin(),opts.end());
    for(auto [n,x]:opts){
        S p=s&hits[x];H b=grow(h,x);
        int i=dag(s^p,h,f,t),j=dag(p,b,f,t);
        assert(val[i]+val[j]==z);
        string l=paid(s^p,h,f,t);if(l.empty())continue;
        string r=paid(p,b,f,t);if(!r.empty())return "["+to_string(x)+","+l+","+r+"]";
    }
    if(t)for(int i=0;i<8;i++){
        int g=chart[f].to[i];if(g==f)continue;
        int j=dag(s,h,g,t-1);if(val[j]+s.count()*unit!=z)continue;
        string r=paid(s,h,g,t-1);if(!r.empty())return "["+to_string(-1-i)+","+r+"]";
    }
    failures.insert(k);return "";
}
int main(){
    load("live.ids");ifstream input("prices");Q gain;input>>gain>>unit;
    for(int f:roots){int r;input>>r>>val[label[f]+1];assert(input&&r==f);}
    for(int d=0;d<=6;d++)for(int f=0;f<12096;f++){
        int i=label[f]<0?inf:label[f]+1;
        if(d)for(int g:chart[f].to)i=op(i,op(finish[g][d-1],0,1),0);
        finish[f][d]=i;
    }
    roots.push_back(0);vector<int> root;
    for(int f:roots)root.push_back(dag(full,zero,f,f?5:6));
    revalue();smallest=unit*270;
    for(int f:roots)test(full,zero,f,f?5:6);
    Q gap=Q(smallest)/unit/270;assert(gap>0);
    cerr<<"entries "<<built.size()<<" graph "<<ops.size()<<" strict margin "<<gap<<endl;
    ifstream witness("witness.rows");int w[N+1][N+1];
    Z bias[N],base=unit;
    for(int i=0;i<=N;i++){
        Z cost=0;
        for(int j=0;j<=N;j++){
            witness>>w[i][j];assert(witness);
            cost+=w[i][j]*(j<N?val[j+1]:unit);
        }
        assert(cost==val[root[i]]);
        if(i<N){bias[i]=val[i+1];assert(Q(cost)==270*(gain*unit+bias[i]));}
    }
    for(int j=1;j<=N;j++)val[j]=0;
    unit=1;int last=0;
    ofstream cases("switches");map<string,int> pool;ofstream trees("suffix.trees");
    for(int n=1;n<=150;n++){
        Z lo=0,hi=0;
        for(int i=0;i<N;i++){
            Z z=base*val[i+1]-unit*bias[i];lo=min(lo,z);hi=max(hi,z);
        }
        Q span=Q(hi-lo)/base/unit;
        cerr<<n<<" "<<span.get_d();
        if(span<gap){cerr<<" stationary from "<<last+1<<" graph "<<ops.size()<<endl;return 0;}
        revalue();failures.clear();int cnt=0;
        cout<<n;
        for(int i=0;i<=N;i++){
            Z cost=unit*w[i][N];
            for(int j=0;j<N;j++)cost+=w[i][j]*val[j+1];
            Z v=val[root[i]];assert(v<=cost);cout<<" "<<v;
            if(v==cost)continue;
            last=n;cnt++;
            int f=roots[i];string p=paid(full,zero,f,f?5:6);assert(!p.empty());
            auto [it,ins]=pool.emplace(p,pool.size());if(ins)trees<<p<<"\n";
            cases<<n<<" "<<f<<" "<<it->second<<" "<<cost-v<<"\n";
        }
        cout<<endl;cerr<<" "<<cnt<<endl;
        for(int i=0;i<N;i++)val[i+1]=val[root[i]]-val[root[0]];
        unit*=270;
    }
    return 1;
}
