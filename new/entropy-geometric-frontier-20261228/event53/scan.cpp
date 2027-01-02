// Read compiled local embeddings. Check full histories at every attainable cut.
// Reconstruct the gate order solely from the twelve direct dependencies.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Z=uint64_t;
constexpr Z b(int i){return Z(1)<<i;}
int forms[8]={22,41,73,134,97,146,148,104},dual[256],charge_[256];
int B(int x,int y){return popcount(unsigned(dual[x]&y))&1;}
struct Slot {
 int dim,tag,ids[10],actors[10],table[1024]{},rev[256]{};
 int local(Z m)const{int a=0;for(int i=0;i<dim;i++)a|=((m>>ids[i])&1)<<i;return a;}
 Z lift(int g)const{Z x=0;for(int j=0;j<dim;j++)if(rev[g]&b(j))x|=b(ids[j]);return x;}
};
int main(){
 for(int x=0;x<256;x++){
  int q=popcount(unsigned(x));
  for(int j=0;j<8;j++)if(x&b(j)){
    dual[x]^=forms[j];
    q+=popcount(unsigned(forms[j]&x&(b(j)-1)));
  }
  charge_[x]=q&1;
 }
 Z parents[36]{},xs=0,us=0;
 for(int k:{0,12,24}){
  xs|=b(k);us|=b(k+3);
  parents[k+3]=6ULL<<k; parents[k+4]=8ULL<<k;parents[k+5]=17ULL<<k;
  parents[k+7]=64ULL<<k;parents[k+8]=128ULL<<k;parents[k+9]=256ULL<<k;parents[k+11]=1536ULL<<k;
 }
 vector<Z> block;
 for(Z m=0;m<4096;m++){
  bool ok=true;
  for(int i=0;i<12;i++)if((m&b(i))&&(parents[i]&~m))ok=false;
  if(ok)block.push_back(m);
 }
 assert(block.size()==143);
 int mismatches[6][2]={{0,13},{1,24},{2,30},{6,14},{12,25},{18,26}};
 for(int cnt:{5,4}){
  Slot slots[5]{};int owner[36]{},pos[36]{};
  for(int j=0;j<cnt;j++){
   auto& s=slots[j];int sz;cin>>s.tag>>s.dim>>sz;
   for(int i=0;i<s.dim;i++){
    int id; cin>>id>>s.actors[i];s.ids[i]=id;owner[id]=j;pos[id]=i;
   }
   for(int i=0;i<sz;i++){
    int m,x;cin>>m>>x;
    assert(cin&&charge_[x]);s.table[m]=x;s.rev[x]=m;
   }
  }
  int cuts=0,edges=0,viable=0,oldEdges=0,refused=0;
  for(Z a:block)for(Z c:block)for(Z d:block){
   Z m=a|(c<<12)|(d<<24),used=0,ready=0,decoded=0;
   ++cuts;
   int v[5],l[5],balance=0;
   for(int j=0;j<cnt;j++){
    auto &s=slots[j];v[j]=s.table[l[j]=s.local(m)];assert(v[j]);
    decoded|=s.lift(v[j]);
    if(s.tag==0)balance-=B(2,v[j])^B(2,1);
    if(s.tag==1 && cnt==5 && j==3)
     for(int k:{7,29,27})balance+=B(k,v[j])^B(k,1);
    if(s.tag==2)balance+=(B(2,v[j])^B(2,1))-(B(4,v[j])^B(4,1));
   }
   assert(decoded==m && balance==popcount(m&xs)-popcount(m&us));
   for(int i=0;i<36;i++){
    if(m&b(i))used|=parents[i];
    else if(!(parents[i]&~m))ready|=b(i);
   }
   Z live=m&~used;bool valid=balance!=3;
   for(auto& pair:mismatches)if(live&b(pair[0])&&live&b(pair[1]))valid=false;
   viable+=valid;
   int fromReady=0;
   for(int k:{0,12,24})fromReady+=int(bool(ready&(14ULL<<k)))-int(bool(ready&b(k)));
   assert(fromReady==balance);
   refused+=36-popcount(ready);
   for(Z e=ready;e;e&=e-1){
    int i=countr_zero(e),j=owner[i],k=pos[i];
    auto &s=slots[j];int y=s.table[l[j]|b(k)],x=v[j];
    int t=(s.tag==2?x^y:s.actors[k]);
    assert(y&&charge_[t]&&B(t,x)&&B(t,y)&&((t^x)==y));
    assert(((m^s.lift(x))|s.lift(y))==(m|b(i)));++edges;
    if(valid){
     bool accept=!(balance==2&&(xs&b(i)));
     for(auto& pair:mismatches)
      if((i==pair[0]&&(live&b(pair[1])))||(i==pair[1]&&(live&b(pair[0]))))accept=false;
     oldEdges+=accept;
    }
   }
  }
  assert(cuts==2924207&&edges==23986677&&viable==1588775&&oldEdges==11156145);
  cout<<cnt<<" slots | "<<cuts<<" cuts | "<<edges<<" commits | "<<refused<<" declined | nominal "<<viable<<" viable | "<<oldEdges<<" allowed\n";
 }
}
