#include "../discovery-expend/geometry.h"
// Free negative information relaxation along a putative final support.
long long paths[8],full[8],ranks[8][5],single[8];
int chartPath[8];
void test(int d,int f,string word,S blind){
    chartPath[d]=f;
    paths[d]++;
    for(int v:chart[f].v)blind&=~hits[v];
    if(blind.none()){
        full[d]++;
        for(int i=0;i<270;i++){
            S s;s.set();H h;h.set(0);
            for(int k=0;k<=d;k++){
                auto&g=chart[chartPath[k]];
                for(int x:g.v)if(!support[i][x])s&=~hits[x];
                for(int x:g.v)if(!h[x]&&(s&hits[x])==s)h=grow(h,x);
            }
            ranks[d][__builtin_ctz(h.count())]++;
            if(s.count()==1)single[d]++;
            if(h.count()==16)cout<<word<<" "<<i<<"\n";
        }
    }
    if(d<5)for(int j=0;j<8;j++)test(d+1,chart[f].to[j],word+char(48+j),blind);
}
int main(){
    setup();S s;s.set();test(0,0,"",s);
    for(int d=0;d<=5;d++){
      cerr<<d<<" "<<paths[d]<<" "<<full[d]<<" "<<single[d];
      for(auto x:ranks[d])cerr<<" "<<x;cerr<<"\n";
    }
}
