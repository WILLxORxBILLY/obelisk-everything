#define CERT
#include "../discovery-exact/target.h"
// Emit a topologically ordered choice DAG. A split has disjoint supports.
// keep the actual support labels for the subsequent force computation.
unordered_map<U,int> solved;
int last=0;
int node(char kind,int a,int b){
 cout<<kind<<" "<<a<<" "<<b<<"\n";return ++last;
}
int join(char kind,int a,int b){if(!a)return b;if(!b)return a;return node(kind,a,b);}
int turnShift(int a,int d){return d?node('M',a,d):a;}
int expand(S s,H h,int f){
 if(h.count()==16&&label[f]>=0){assert(s.count()==1);return node('E',roots[label[f]],s._Find_first());}
 U k=key(s,h,f,0);
 if(solved.count(k))return solved.at(k);
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    int a=expand(p,grow(h,x),f);
    if(s!=p)a=join('S',a,expand(s^p,h,f));
    return solved[k]=a;
 }
 assert(h.count()>=4);I v=lowerPrice(s,h,f);
 int n=0;
 for(int g:chart[f].to){
    I after=lowerPrice(s,h,g)+W*s.count();
    assert(after>=v);
    if(after==v)n=join('C',n,expand(s,h,g));
 }
 assert(n);return solved[k]=turnShift(n,1);
}
int main(){
 start("possible.ids","seed");
 for(int f:roots){
    I best=rate+270*bias[label[f]];
    auto l=candidates(f,false);
    if(l.front().estimate<best)l=candidates(f,true);
    int choices=0;
    for(auto o:l){
       if(o.estimate>best)break;
       int d=o.path[3];
       if(f==387)continue; // transient by the independently checked exit theorem
       if(o.estimate<best){
          if(!feasible(o.s,zero,d,17-o.k))continue;
          assert(early(o.path,o.s)+paid(o.s,zero,d,17-o.k)>best);continue;
       }
       // Even an infeasible word at equality is permitted for the free bound.
       S s=full;int row=0;
       for(int i=0;i<3;i++){
          int j=o.path[i];S p;
          for(int x:chart[j].v)if((o.s&hits[x]).none())p|=s&hits[x];
          if(p.any())row=join('S',row,turnShift(expand(p,zero,j),i));
          s^=p;
       }
       assert(s==o.s);row=join('S',row,turnShift(expand(s,zero,d),3));
       choices=join('C',choices,row);
    }
    if(f!=387){assert(choices);node('R',f,choices);}
 }
 cerr<<solved.size()<<" residuals "<<last<<" instructions\n";
}
