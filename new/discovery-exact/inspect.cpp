#include "fibres.h"
int main(){
 init("possible.ids");
 for(int f:{73,387,759,2062}){
 for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
    if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
    S s=full;int d=0;
    for(int j:{f,a,b,c}){
       cout<<j<<" "<<s.count()<<" ";
       for(int x:chart[j].v)for(int y:chart[j].v)if(x<y){
           S p=s&hits[x]&hits[y];if(p.any())cout<<x<<"+"<<y<<"["<<p.count()<<"] ";
       }
       cout<<endl;s&=~vis[j];d++;
    }
 }
 }
}
