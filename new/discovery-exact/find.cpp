#include "target.h"
int main(){
 start("possible.ids","quick.out");
 for(int f:roots){
    Option o;
    I v=choose(f,o,false);
    I floor=270*(rate+bias[label[f]]);
    if(v-floor>1000){
       v=choose(f,o,true);
       assert(v<BIG);
       auto [a,b,c,d]=o.path;
       cout<<f<<" "<<b<<" "<<c<<" "<<d<<" residual "<<o.s.count()<<" k "<<o.k<<" penalty "<<(v-floor)/double(W)<<" extra "<<(v-o.estimate)/double(W)<<endl;
       S s=full;for(int j:{a,b,c}){
          cout<<" options";for(int x:chart[j].v)if((hits[x]&o.s).none()&&(s&hits[x]).any())cout<<" "<<x<<"["<<(s&hits[x]).count()<<"]";
          cout<<endl;for(int x:chart[j].v)if((hits[x]&o.s).none())s&=~hits[x];
       }
    }
 }
 for(int i=0;i<5;i++)cerr<<i<<" "<<tried[i]<<"\n";
}
