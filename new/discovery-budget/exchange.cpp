#include "space.h"
#include <gmpxx.h>
using Z=mpz_class;
using Q=mpq_class;
constexpr int impossible=0;
int limit;
struct Op{
    int a,b,m;
    bool operator==(const Op&x)const{return a==x.a&&b==x.b&&m==x.m;}
};
struct OpHash{size_t operator()(Op k) const{return U(k.a)*0xe3326f317f34ULL ^ U(k.b)*0xb720df912efULL ^ U(k.m)*0x9d12531ULL;}};
unordered_map<Op,int,OpHash> intern;
vector<Op> graph;
unordered_map<U,int> built;
int op(int a,int b,int m){
    if(m!=0&&(!a||(m<0&&!b)))return impossible;
    if(!m){if(!a)return b;if(!b||a==b)return a;}
    if(m<=0&&a>b)swap(a,b);
    auto [it,ok]=intern.emplace(Op{a,b,m},graph.size());
    if(ok)graph.push_back(it->first);
    return it->second;
}
int park[12096][12];
int tree(const S&s,const H&h,int f,int t,int b){
    t=min(t,b-4+__builtin_ctz(h.count()));
    if(distK[f]>t)return impossible;
    if(h.count()==16)return park[f][t];
    if(!room(s,h,f,t))return impossible;
    U k=indexKey(s,h,f,t,b);
    auto i=built.find(k);if(i!=built.end())return i->second;
    int x=readNext(s,h,f);
    if(x){
        S p=s&hits[x];
        int a=tree(p,grow(h,x),f,t,b-1);
        if(a&&s!=p)a=op(a,tree(s^p,h,f,t,b-1),-1);
        return built[k]=a;
    }
    int a=0;
    if(t)for(int g:chart[f].to)if(g!=f)a=op(a,tree(s,h,g,t-1,b-1),0);
    return built[k]=op(a,0,s.count());
}
vector<int> startNode;
void build(){
    graph.resize(N+1);
    for(int d=0;d<=limit+1;d++)for(int f=0;f<12096;f++){
        int a=label[f]+1;
        if(d)for(int g:chart[f].to)if(f!=g)a=op(a,op(park[g][d-1],0,1),0);
        park[f][d]=a;
    }
    for(int f:roots){
        int a=tree(full,zero,f,limit,24);
        assert(a);startNode.push_back(a);
        if(startNode.size()%10==0)cerr<<"roots "<<startNode.size()<<" states "<<built.size()<<" ops "<<graph.size()<<endl;
    }
    startNode.push_back(tree(full,zero,0,limit+1,25));
    assert(startNode.back());
    cerr<<"compiled "<<built.size()<<" residuals "<<graph.size()<<" expressions\n";
}
Z unit=1;
vector<Z> val;
void evaluate(){
    val.resize(graph.size());
    for(size_t i=N+1;i<graph.size();i++){
        auto [a,b,m]=graph[i];
        if(m<0)val[i]=val[a]+val[b];
        else if(m==0)val[i]=min(val[a],val[b]);
        else val[i]=val[a]+unit*m;
    }
}
using Row=vector<int>;
void extract(int i,Row&r){
    assert(i);
    if(i<=N){r[i-1]++;return;}
    auto [a,b,m]=graph[i];
    if(m<0){extract(a,r);extract(b,r);}
    else if(m==0)extract(val[a]<=val[b]?a:b,r);
    else{r[N]+=m;extract(a,r);}
}
Q solve(const vector<Row>&rows){
    vector<vector<Q>> a(N,vector<Q>(N+1));
    for(int i=0;i<N;i++){
        a[i][0]=270;
        for(int j=1;j<N;j++)a[i][j]=(i==j?270:0)-rows[i][j];
        a[i][N]=rows[i][N];
    }
    for(int j=0;j<N;j++){
        int k=j;while(k<N&&a[k][j]==0)k++;
        if(k==N)throw runtime_error("multiple classes");
        swap(a[j],a[k]);Q pivot=a[j][j];
        for(int i=j;i<=N;i++)a[j][i]/=pivot;
        for(int i=0;i<N;i++)if(i!=j&&a[i][j]!=0){
            Q q=a[i][j];for(int l=j;l<=N;l++)a[i][l]-=q*a[j][l];
        }
    }
    unit=1;for(int i=0;i<N;i++)unit=lcm(unit,a[i][N].get_den());
    for(int i=1;i<N;i++)val[i+1]=a[i][N].get_num()*(unit/a[i][N].get_den());
    return a[0][N];
}
Q optimum(){
    vector<Row> rows(N);Q gain;
    for(int iter=0;iter<50;iter++){
        evaluate();int n=0;
        for(int i=0;i<N;i++){
            Z v=val[startNode[i]];
            if(!iter||Q(v)<270*(gain*unit+val[i+1])){
                ++n;rows[i].assign(N+1,0);extract(startNode[i],rows[i]);
                assert(accumulate(rows[i].begin(),rows[i].end()-1,0)==270);
            }else assert(Q(v)==270*(gain*unit+val[i+1]));
        }
        cerr<<"update "<<iter<<" "<<n;
        if(n==0){cerr<<" fixed\n";return gain;}
        gain=solve(rows);cerr<<" gain "<<setprecision(16)<<gain.get_d()<<endl;
    }
    throw runtime_error("no convergence");
}
void emit(S s,H h,int f,int t,int b){
    if(s.none()){cout<<"null";return;}
    t=min(t,b-4+__builtin_ctz(h.count()));
    int a=tree(s,h,f,t,b);assert(a);
    if(h.count()==16&&label[f]>=0&&val[label[f]+1]==val[a]){cout<<"null";return;}
    int x=readNext(s,h,f);
    if(x){
        S p=s&hits[x];cout<<"["<<x<<",";
        emit(s^p,h,f,t,b-1);cout<<",";emit(p,grow(h,x),f,t,b-1);cout<<"]";return;
    }
    for(int i=0;i<8;i++){
        int g=chart[f].to[i];if(f==g)continue;
        int j=tree(s,h,g,t-1,b-1);
        if(j&&val[j]+unit*s.count()==val[a]){
            cout<<"["<<-1-i<<",";emit(s,h,g,t-1,b-1);cout<<"]";return;
        }
    }
    abort();
}
int main(int argc,char**argv){
    load(argv[1]);limit=atoi(argv[2]);assert(limit>=5&&limit<=10);
    build();auto gain=optimum();ofstream p(argv[3]);
    p<<gain<<" "<<unit<<" "<<val[startNode[N]]<<"\n";
    for(int i=0;i<N;i++)p<<roots[i]<<" "<<val[i+1]<<"\n";
    for(int f=0;f<12096;f++)if(f==0||label[f]>=0){
        int r=f?roots[label[f]]:0;
        cout<<f<<" "<<r<<" ";for(int x:lift[f])cout<<x;cout<<" ";
        for(int x:chart[f].v)cout<<x<<" ";
        if(f==r)emit(full,zero,f,limit+(f==0),24+(f==0));
        cout<<"\n";
    }
    return 0;
}
