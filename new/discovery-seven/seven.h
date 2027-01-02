#include "../discovery-exact/viability.h"
#ifdef CERT
using I=Z;
I W,BIG;
#else
using I=long long;
constexpr I W=1000000000LL, BIG=1LL<<60;
#endif
I minCost;I terminal[12096];
unordered_map<Key,vector<I>,Hash> prices;
long long steps,lowercalls;
I lowerPrice(S s,H h,int f);
void compute(S s,H h,vector<I>&v){
 I n=s.count()*W;
 v.assign(12096,BIG);bitset<12096> fixed;
 using Pair=pair<I,int>;
 priority_queue<Pair,vector<Pair>,greater<Pair>> q;
 for(int j=0;j<12096;j++){
    int x=0;for(int a:chart[j].v)if(!h[a]&&(s&hits[a]).any()){x=a;break;}
    if(!x)continue;
    S p=s&hits[x];
    fixed.set(j);v[j]=lowerPrice(p,grow(h,x),j);
    if(s!=p)v[j]+=lowerPrice(s^p,h,j);
    q.emplace(v[j],j);
 }
 while(!q.empty()){
    auto [c,f]=q.top();q.pop();if(v[f]!=c)continue;
    for(int g:chart[f].to)if(!fixed[g]&&v[g]>c+n){v[g]=c+n;q.emplace(v[g],g);}
 }
}
I lowerPrice(S s,H h,int f){
 lowercalls++;
 if(h.count()==16)return terminal[f];
 normalize(s,h,f);
 if(h.count()>=4){
    auto [it,b]=prices.try_emplace({s,h});
    if(b)compute(s,h,it->second);
    return it->second[f];
 }
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    I v=lowerPrice(p,grow(h,x),f);if(s!=p)v+=lowerPrice(s^p,h,f);return v;
 }
 assert(h.count()==2);return I(s.count())*(W+minCost);
}
I bias[300];I rate;
void start(const char*file,const char*priceFile){
 init(file);
 ifstream in(priceFile);Q r;in>>r>>unit;string ignored;getline(in,ignored);
#ifdef CERT
 W=unit;BIG=unit*100000;
 Q m=r*unit*270;assert(m.get_den()==1);rate=m.get_num();
 for(int f:roots){int j;Z a;in>>j>>a;assert(j==f);bias[label[f]]=a;}
#else
 rate=llround(r.get_d()*W);
 for(int f:roots){int j;Z a;in>>j>>a;assert(j==f);bias[label[f]]=llround(Q(a,unit).get_d()*W);}
#endif
 minCost=*min_element(bias,bias+N);assert(*max_element(bias,bias+N)-minCost<W);
 for(int f=0;f<12096;f++)terminal[f]=label[f]<0?BIG:bias[label[f]];
 for(int d=0;d<=10;d++)for(int f=0;f<12096;f++)for(int g:chart[f].to)terminal[f]=min(terminal[f],I(terminal[g]+W));
 for(int f=0;f<12096;f++)assert(terminal[f]<BIG/2);
}
struct Result{I v;int a;};
unordered_map<U,Result> pay;
long long tried[5];
I paid(S s,H h,int f,int b,int t){
 int left=min(t,b);
 if(distK[f]>left)return BIG;
 if(h.count()==16)return terminal[f]; // spread below one
 if(left<4&&!room(s,h,f,left))return BIG;
 U k=indexKey(s,h,f,t,b);auto i=pay.find(k);if(i!=pay.end())return i->second.v;
 int r=__builtin_ctz(h.count());tried[r]++;
 if(r<2&&!feasible(s,h,f,b)){pay[k]={BIG,0};return BIG;}
 I w=lowerPrice(s,h,f);
 int n=s.count();I m=W*n;
 if(n==1&&r>=2)return w<(left+1)*W+*min_element(bias,bias+N)?w:BIG;
 I cost=BIG;int action=0;
 vector<pair<int,int>> reads;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    if(p==s)return pay[k]={paid(s,grow(h,x),f,b,t),x},pay[k].v;
    if(b)reads.emplace_back(-int(p.count()),x);
 }
 sort(reads.begin(),reads.end());
 for(auto [z,x]:reads){
    S p=s&hits[x];I a=paid(s^p,h,f,b-1,t);if(a>=BIG)continue;
    a+=paid(p,grow(h,x),f,b,t);if(a<cost){cost=a;action=x;if(a==w)break;}
 }
 if(r>0&&left&&cost>w){
    vector<pair<I,int>> moves;
    for(int j=0;j<8;j++){
       int g=chart[f].to[j];if(g==f||distK[g]>=left)continue;
       I l=m+lowerPrice(s,h,g);
       if(r==1&&l<cost&&!feasible(s,h,g,b-1))continue;
       if(l<cost)moves.emplace_back(l,j);
    }
    sort(moves.begin(),moves.end());
    for(auto [l,j]:moves)if(l<cost){
       I a=m+paid(s,h,chart[f].to[j],b-1,t-1);
       if(a<cost){action=-1-j;cost=a;if(a==w)break;}
    }
 }
 assert(cost>=w);pay[k]={cost,action};return cost;
}
