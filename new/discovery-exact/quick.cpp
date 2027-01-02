#include "speed.h"
int main(){
 init("possible.ids");
 for(int f:roots){
   Cost w{0,INF};
   for(int a:chart[f].to) for(int b:chart[a].to)for(int c:chart[b].to){
      if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
      Cost z{};S s=full;int d=0;
      for(int j:{f,a,b,c}){
        S r=s&vis[j];
        if(r.any()){
          auto u=shift(freeValue(r,zero,j),d*r.count());
          z=z.e?add(z,u):u;
        }
        s^=r;d++;
      }
      w=best(w,z);
   }
   assert(w.e);startNode.push_back(w.e);
   if(startNode.size()%10==1)cerr<<startNode.size()<<" roots "<<tables.size()<<" states "<<graph.size()<<" expressions "<<touches<<" scanned\n";
 }
 cerr<<"total "<<tables.size()<<" states "<<graph.size()<<" expressions "<<touches<<" scanned\n";
 Q gain=optimum();closure();
 cout<<gain<<" "<<unit<<"\n";
 for(int f:roots)cout<<f<<" "<<val[label[f]+1]<<"\n";
}
