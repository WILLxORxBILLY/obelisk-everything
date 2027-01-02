#include "cost.h"
map<pair<int,int>,int> gap;
I prefix(S s,H h,int f,int b){
 if(h.count()==4){
    I x=paid(s,h,f,b);
    if(x>lowerPrice(s,h,f))gap[{b,x<BIG}]++;
    return x;
 }
 I w=lowerPrice(s,h,f),best=BIG;
 vector<pair<int,int>> q;
 for(int x:chart[f].v)if(!h[x]&&(s&hits[x]).any())q.emplace_back(-int((s&hits[x]).count()),x);
 for(auto [t,x]:q)if(-t==s.count())return prefix(s,grow(h,x),f,b);
 if(!b)return BIG;
 sort(q.begin(),q.end());
 for(auto [t,x]:q){
    S p=s&hits[x];I v=prefix(p,grow(h,x),f,b);
    if(v>=BIG)continue;
    v+=prefix(s^p,h,f,b-1);best=min(v,best);
    if(best==w)break;
 }
 return best;
}
int main(){
 start("possible.ids","quick.out");
 for(int f:roots){
   I floor=BIG,upper=BIG;
   for(int a:chart[f].to)for(int b:chart[a].to)for(int c:chart[b].to){
      if((vis[f]|vis[a]|vis[b]|vis[c])!=full)continue;
      S s=full;int d=0,k=20;I x=0,y=0;
      for(int j:{f,a,b,c}){
        S p=s&vis[j];I charge=W*d*p.count();
        x+=charge+lowerPrice(p,zero,j);
        y=min(BIG,y+charge+prefix(p,zero,j,k));
        s^=p;d++;
        k-=1+(d==1?5:d==2?2:s.count()==48?1:2);
      }
      floor=min(floor,x);upper=min(upper,y);
   }
   assert(abs(floor-270*(rate+bias[label[f]]))<1000);
   cout<<f<<" "<<(upper==BIG?-1.0:double(upper-floor)/W)<<" "<<pay.size()<<" "<<prices.size()<<endl;
 }
 for(auto [k,v]:gap)cerr<<k.first<<" "<<k.second<<" "<<v<<endl;
}
