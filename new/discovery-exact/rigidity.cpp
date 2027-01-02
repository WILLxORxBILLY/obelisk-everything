#define CERT
#include "target.h"
// Only follow equality edges of the unrestricted exact free tables.
unordered_map<U,int> tight;
int depth(S s,H h,int f){
 if(h.count()==16)return distK[f];
 U k=key(s,h,f,0);
 auto it=tight.find(k);if(it!=tight.end())return it->second;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x];if(p.none())continue;
    int d=depth(p,grow(h,x),f);
    if(p!=s)d=max(d,depth(s^p,h,f));
    return tight[k]=d;
 }
 assert(h.count()>=4);I v=lowerPrice(s,h,f);int d=100;
 for(int g:chart[f].to)if(lowerPrice(s,h,g)+W*s.count()==v)d=min(d,1+depth(s,h,g));
 assert(d<100);return tight[k]=d;
}
int main(){
 start("possible.ids","seed");
 for(int j=0;j<12096;j++){
    assert(distK[j]<=10&&terminal[j]>=distK[j]*W+minCost&&terminal[j]<=(distK[j]+1)*W+minCost);
    for(int g:chart[j].to)assert(terminal[j]<=terminal[g]+W);
 }
 for(int f:{759,2062}){
    I best=rate+270*bias[label[f]];
    int scanned=0,possible=0,solutions=0;
    for(auto o:candidates(f,true)){
       if(o.estimate>best)break;
       scanned++;
       auto [a,b,c,d]=o.path;
       if(!feasible(o.s,zero,d,17-o.k))continue;
       possible++;
       assert(o.estimate==best);
       assert(paid(o.s,zero,d,17-o.k)==lowerPrice(o.s,zero,d));
       int m=0;FOR(i,o.s)m+=o.k+int((o.s&adj[i]).count())-15;
       int t=3+depth(o.s,zero,d);
       cout<<a<<" "<<b<<" "<<c<<" "<<d<<" prior "<<o.k<<" survivors "<<o.s.count()<<" surplus "<<m<<" compulsory_peak "<<t<<endl;
       solutions++;
    }
    assert(solutions);cerr<<f<<" competitive "<<scanned<<" feasible "<<possible<<" tight "<<solutions<<endl;
 }
}
