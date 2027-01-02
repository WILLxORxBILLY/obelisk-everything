#define CERT
#include "target.h"
// Componentwise guaranteed endpoint counts. Count in support units.
Row plusRow(Row a,const Row&b){for(int i=0;i<N;i++)a[i]+=b[i];return a;}
void intersect(Row&a,const Row&b){if(a.empty())a=b;else for(int i=0;i<N;i++)a[i]=min(a[i],b[i]);}
unordered_map<U,Row> mandatory;
Row need(S s,H h,int f){
 if(h.count()==16&&label[f]>=0){Row t(N);t[label[f]]=1;return t;}
 U k=key(s,h,f,0);
 auto i=mandatory.find(k);if(i!=mandatory.end())return i->second;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    Row t=need(p,grow(h,x),f);
    if(p!=s)t=plusRow(t,need(s^p,h,f));
    return mandatory[k]=t;
 }
 assert(h.count()>=4);I v=lowerPrice(s,h,f);
 Row t;
 for(int g:chart[f].to)if(lowerPrice(s,h,g)+W*s.count()==v)intersect(t,need(s,h,g));
 assert(!t.empty());return mandatory[k]=t;
}
int main(){
 start("possible.ids","seed");
 for(int f:roots){
    I best=rate+270*bias[label[f]];
    auto l=candidates(f,false);
    bool refine=l.front().estimate<best;
    if(refine)l=candidates(f,true);
    Row all;int n=0;
    for(auto o:l){
       if(o.estimate>best)break;
       int d=o.path[3];
       if(refine){
          if(!feasible(o.s,zero,d,17-o.k))continue;
          I actual=early(o.path,o.s)+paid(o.s,zero,d,17-o.k);
          assert(actual>=best);
          if(actual!=best)continue;
       }
       S s=full;Row row(N);
       for(int i=0;i<3;i++){
          int j=o.path[i];S p;
          for(int x:chart[j].v)if((o.s&hits[x]).none())p|=s&hits[x];
          if(p.any())row=plusRow(row,need(p,zero,j));
          s^=p;
       }
       assert(s==o.s);
       if(o.estimate==best)row=plusRow(row,need(s,zero,d));
       intersect(all,row);n++;
    }
    assert(n>0);
    int m=accumulate(all.begin(),all.end(),0);
    if(m!=270||n>1)cerr<<f<<" words "<<n<<" guaranteed "<<m<<endl;
    cout<<f;for(int z:all)cout<<" "<<z;cout<<endl;
 }
}
