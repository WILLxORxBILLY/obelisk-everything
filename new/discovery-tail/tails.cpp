#define CERT
#include "../discovery-exact/target.h"
// Each bin bounds both the number of outcomes and their possible identities.
struct Bin { int lo=0,hi=0; S must,may; };
using Law=vector<Bin>;
void append(Law& a,const Law& b,int shift=0){
 if(a.size()<b.size()+shift)a.resize(b.size()+shift);
 for(size_t i=0;i<b.size();i++){
    auto &x=a[i+shift];auto &y=b[i];
    x.lo+=y.lo;x.hi+=y.hi;x.must|=y.must;x.may|=y.may;
 }
}
void alternatives(Law&a,Law b){
 if(a.empty()){a=move(b);return;}
 a.resize(max(a.size(),b.size()));b.resize(a.size());
 for(size_t i=0;i<a.size();i++){
    auto&x=a[i];auto&y=b[i];
    x.lo=min(x.lo,y.lo);x.hi=max(x.hi,y.hi);
    x.must&=y.must;x.may|=y.may;
 }
}
unordered_map<U,Law> stored;
long turns=0,ties=0,reads=0;
Law tail(S s,H h,int f){
 if(h.count()==16){
    assert(s.count()==1);
    Law l(distK[f]+1);l.back()={1,1,s,s};return l;
 }
 U k=key(s,h,f,0);
 if(stored.count(k))return stored.at(k);
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    reads++;
    Law l=tail(p,grow(h,x),f);
    if(p!=s)append(l,tail(s^p,h,f));
    return stored[k]=l;
 }
 assert(h.count()>=4);
 I v=lowerPrice(s,h,f);Law l;int n=0;
 for(int g:chart[f].to){
    I child=lowerPrice(s,h,g);
    assert(child+W*s.count()>=v);
    if(child+W*s.count()==v){
       Law z;append(z,tail(s,h,g),1);alternatives(l,move(z));n++;
    }
 }
 assert(n);turns++;ties+=n>1;
 return stored[k]=l;
}
void emitLaw(int f,int n,int size,Law& l){
 for(size_t i=0;i<l.size();i++)if(l[i].hi){
    auto &x=l[i];
    assert(x.must.count()<=x.lo&&x.lo<=x.hi&&x.hi<=x.may.count());
    cout<<f<<" "<<n<<" "<<size<<" "<<i<<" "<<x.lo<<" "<<x.hi<<" "<<x.must<<" "<<x.may<<"\n";
 }
}
int main(){
 start("possible.ids","seed");
 for(int f=0;f<12096;f++){
    assert(distK[f]<=10&&terminal[f]>=distK[f]*W+minCost&&terminal[f]<(distK[f]+1)*W+minCost);
    for(int g:chart[f].to)assert(terminal[f]<=W+terminal[g]);
 }
 for(int f:roots){
    I best=rate+270*bias[label[f]];
    auto l=candidates(f,false);
    bool refine=l.front().estimate<best;
    if(refine)l=candidates(f,true);
    Law all;int n=0,m=270;
    for(auto o:l){
       if(o.estimate>best)break;
       int d=o.path[3];
       if(refine){
          if(!feasible(o.s,zero,d,17-o.k))continue;
          I actual=early(o.path,o.s)+paid(o.s,zero,d,17-o.k);
          assert(actual>=best);
          if(actual!=best)continue;
       }
       S s=full;Law law;
       for(int i=0;i<3;i++){
          int j=o.path[i];S p;
          for(int x:chart[j].v)if((o.s&hits[x]).none())p|=s&hits[x];
          if(p.any())append(law,tail(p,zero,j),i);
          s^=p;
       }
       assert(s==o.s);
       if(o.estimate==best)append(law,tail(s,zero,d),3);
       else m=min(m,270-int(s.count()));
       alternatives(all,move(law));n++;
    }
    assert(n>0);emitLaw(f,n,m,all);
    int fixed=0,identified=0;for(auto&bin:all){fixed+=bin.lo;identified+=bin.must.count();}
    if(fixed!=270||all.size()>=9)cerr<<f<<" options "<<n<<" fixed "<<fixed<<" identified "<<identified<<" peak "<<all.size()-1<<endl;
    cout.flush();
 }
 cerr<<stored.size()<<" states "<<reads<<" splits "<<turns<<" moves "<<ties<<" tied\n";
}
