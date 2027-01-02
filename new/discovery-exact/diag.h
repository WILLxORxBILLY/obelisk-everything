#define main oldMain
#include "../discovery-budget/exchange.cpp"
#undef main
struct Transform {int x[256],i[270],f[12096];};
vector<Transform> sym;
void transforms(){
 map<F,int> tab;unordered_map<H,int> supp;
 for(int f=0;f<12096;f++)tab[chart[f].v]=f;
 for(int i=0;i<270;i++)supp[support[i]]=i;
 P p{0,1,2,3,4,5,6,7};
 do{
    bool ok=true;
    for(int j=0;j<8;j++)if(grade(row[j],p)!=row[p[j]])ok=false;
    if(!ok)continue;
    Transform u;
    for(int x=0;x<256;x++)u.x[x]=grade(x,p);
    for(int i=0;i<270;i++){H h;FOR(x,support[i])h.set(u.x[x]);u.i[i]=supp.at(h);}
    for(int f=0;f<12096;f++){
       F w=chart[f].v;for(auto&x:w)x=u.x[x];sort(w.begin(),w.end());u.f[f]=tab.at(w);
       assert(label[u.f[f]]==label[f]);
    }
    sym.push_back(u);
 }while(next_permutation(p.begin(),p.end()));
 assert(sym.size()==48);
}
struct Normal{Key v;int k;};
unordered_map<Key,Normal,Hash> norms;
void normalize(S&s,H&h,int&f){
 auto [it,b]=norms.try_emplace({s,h});
 if(b){
    size_t z=SIZE_MAX;
    for(int k=0;k<48;k++){
        auto&u=sym[k];Key t;
        FOR(x,h)t.h.set(u.x[x]);FOR(i,s)t.s.set(u.i[i]);
        size_t y=Hash{}(t);
        if(y<=z){it->second={t,k};z=y;}
    }
 }
 auto&v=it->second;s=v.v.s;h=v.v.h;f=sym[v.k].f[f];
}
S vis[12096];
struct Cost{int e,c;}; // expression and minimum total turns at zero bias
constexpr int INF=1000000;
Cost best(Cost x,Cost y){return {op(x.e,y.e,0),min(x.c,y.c)};}
Cost add(Cost x,Cost y){return {op(x.e,y.e,-1),x.c+y.c};}
Cost shift(Cost a,int m){return m?Cost{op(a.e,0,m),a.c+m}:a;}
void init(const char* file){
 load(file);transforms();graph.resize(N+1);
 for(int f=0;f<12096;f++)for(int x:chart[f].v)vis[f]|=hits[x];
 for(int d=0;d<=10;d++)for(int f=0;f<12096;f++){
    int a=label[f]+1;
    if(d)for(int g:chart[f].to)if(f!=g)a=op(a,op(park[g][d-1],0,1),0);
    park[f][d]=a;
    if(d==10)assert(a);
 }
}
unordered_map<U,Cost> dataF;
long long touches;
unordered_map<Key,vector<Cost>,Hash> tables;
Cost freeValue(S s,H h,int f);
void collect(S s,H h,vector<Cost>&v){
 const int n=s.count();
 v.assign(12096,{0,INF});
 vector<int> q[128];bitset<12096> fixed;
 for(int f=0;f<12096;f++){
   int x=0;for(int a:chart[f].v)if(!h[a]&&(s&hits[a]).any()){x=a;break;}
   if(!x)continue;
   fixed.set(f);S p=s&hits[x];
   Cost a=freeValue(p,grow(h,x),f);
   if(p!=s)a=add(a,freeValue(s^p,h,f));
   v[f]=a;assert(a.c<128);q[a.c].push_back(f);
 }
 for(int d=0;d<128;d++)for(int f:q[d])if(v[f].c==d){
   for(int g:chart[f].to)if(!fixed[g]&&v[g].c>d+n){
     assert(d+n<128);v[g].c=d+n;q[d+n].push_back(g);
   }
 }
 for(int d=0;d<128;d++)for(int f:q[d])if(!fixed[f]&&v[f].c==d){
   int a=0;
   for(int g:chart[f].to)if(v[g].c<d)a=op(a,v[g].e,0);
   assert(a);v[f].e=op(a,0,n);
 }
 for(auto a:v)assert(a.e);
}
Cost freeValue(S s,H h,int f){
 if(h.count()==16){assert(s.count()==1);return {park[f][10],distK[f]};}
 normalize(s,h,f);
 if(h.count()>=4){
    auto [j,b]=tables.try_emplace({s,h});
    if(b&&tables.size()%100==0)cerr<<"table "<<tables.size()<<" "<<h.count()<<" "<<s.count()<<" "<<graph.size()<<endl;
    if(b)collect(s,h,j->second);
    return j->second[f];
 }
 U k=key(s,h,f,0);
 auto it=dataF.find(k);if(it!=dataF.end())return it->second;
 int n=s.count();
 Cost w{0,INF};
 // Search to the next informative frame. A more distant front cannot win
 // once its movement alone exceeds an attained mean by the bias spread.
 bitset<12096> seen;seen.set(f);vector<int> q{f};
 for(int d=0,i=0;i<(int)q.size()&&d*n<=w.c+2*n;d++){
   int end=q.size();
   for(;i<end;i++){
     int j=q[i];touches++;
     if(d){cerr<<"unexpected "<<h.count()<<" "<<s.count()<<" f "<<f<<endl;abort();}
     int x=0;for(int a:chart[j].v)if(!h[a]&&(s&hits[a]).any()){x=a;break;}
     if(x){
        S p=s&hits[x];
        Cost a=freeValue(p,grow(h,x),j);
        if(p!=s)a=add(a,freeValue(s^p,h,j));
        a=shift(a,d*n);
        if(a.c<=w.c+2*n)w=best(w,a);
     }else if((d+1)*n<=w.c+2*n)
        for(int g:chart[j].to)if(!seen[g]){seen.set(g);q.push_back(g);}
   }
 }
 assert(w.e);return dataF[k]=w;
}
void closure(){
 Z a=0,b=0;
 for(int i=1;i<=N;i++){a=min(a,val[i]);b=max(b,val[i]);}
 assert(b-a<unit);
 for(int f=0;f<12096;f++)for(int g:chart[f].to)assert(val[park[f][10]]<=unit+val[park[g][10]]);
 cerr<<"spread "<<Q(Q(b-a)/Q(unit)).get_d()<<endl;
}
