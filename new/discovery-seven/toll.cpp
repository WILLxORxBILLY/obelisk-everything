#define CERT
#include "cut.h"
// One toll on reaching the eighth turn. t=8 is the already-paid state.
I toll;
unordered_map<U,I> cacheT;
I priced(S s,H h,int f,int b,int t){
 if(b<distK[f])return BIG;
 if(h.count()==16){
    I v=terminal[f];
    if(t!=8&&distK[f]>t)v+=toll;
    return v;
 }
 if(b<4&&!room(s,h,f,b))return BIG;
 U k=indexKey(s,h,f,t,b);
 auto it=cacheT.find(k);if(it!=cacheT.end())return it->second;
 int r=__builtin_ctz(h.count());
 if(r<2&&!feasible(s,h,f,b))return cacheT[k]=BIG;
 I w=lowerPrice(s,h,f);
 if(s.count()==1&&r>=2){
    if(w>=(b+1)*W+minCost)return BIG;
    if(t!=8&&w>=(t+1)*W+minCost)w+=toll;
    return w;
 }
 I best=BIG;
 vector<pair<int,int>> tests;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    if(p==s)return cacheT[k]=priced(s,grow(h,x),f,b,t);
    if(b)tests.emplace_back(-int(p.count()),x);
 }
 sort(tests.begin(),tests.end());
 for(auto [unused,x]:tests){
    S p=s&hits[x];I v=priced(s^p,h,f,b-1,t);
    if(v>=BIG)continue;
    v+=priced(p,grow(h,x),f,b,t);
    if(v<best){best=v;if(best==w)break;}
 }
 if(r>0&&b&&best>w){
    I step=W;if(!t)step+=toll;step*=s.count();
    vector<pair<I,int>> follow;
    for(int g:chart[f].to)if(g!=f&&distK[g]<b){
       I l=step+lowerPrice(s,h,g);
       if(l<best&&(r!=1||feasible(s,h,g,b-1)))follow.emplace_back(l,g);
    }
    sort(follow.begin(),follow.end());
    for(auto [l,g]:follow)if(l<best){
       I v=step+priced(s,h,g,b-1,t==8||!t?8:t-1);
       if(v<best){best=v;if(best==w)break;}
    }
 }
 assert(best>=w);return cacheT[k]=best;
}
int main(int argc,char**argv){
 start("possible.ids",argv[1]);
 ifstream in(argv[1]);Q g;I d;in>>g>>d>>toll;
 assert(d==W&&toll>0&&bias[0]==0);
 for(int f=0;f<12096;f++){
    assert(distK[f]<=10&&terminal[f]>=minCost+distK[f]*W&&terminal[f]<minCost+(distK[f]+1)*W);
    for(int j:chart[f].to)assert(terminal[f]<=W+terminal[j]);
 }
 int refine=0;
 for(int f:roots){
    I expected=rate+270*bias[label[f]];
    auto options=candidates(f,false);
    int scanned=0,tried=0;
    I lower=options.front().estimate;
    if(lower<expected){
       ++refine;
       for(auto o:candidates(f,true)){
          if(o.estimate>=expected)break;
          scanned++;
          int j=o.path[3];
          if(!feasible(o.s,zero,j,17-o.k))continue;
          tried++;
          I v=early(o.path,o.s)+priced(o.s,zero,j,17-o.k,4);
          if(v<expected){
             cerr<<"FAILED "<<f<<" shortfall "<<Q(I(expected-v),W).get_d()<<" word";
             for(int a:o.path)cerr<<" "<<a;
             cerr<<" missed "<<o.k<<" residual "<<o.s.count()<<endl;
             return 1;
          }
       }
    }
    cout<<f<<" "<<scanned<<" "<<tried<<" "<<expected<<" "<<expected-lower<<endl;
 }
 cerr<<"PASS "<<N<<" starts "<<refine<<" refined "<<cacheT.size()<<" toll states\n";
}
