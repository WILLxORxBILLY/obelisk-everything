#define main corridor_cli
#include "../22/corr.cpp"
#undef main
int main(int argc,char**argv){
 Search h("J?AA@AOU@I?");for(int i=0;i<11;i++)h.tri[i]=1<<i;
 using M=Search::Mat;
 vector<M> Q{0}; h.E.reserve(3000000);h.E[0]=0;
 int W[11]={32,1,0,32768,0,0,0,0,1024,1048576,0};
 map<int,map<int,int>> hist;
 for(int j=0;j<(int)Q.size();j++){
   auto x=Q[j];int d=h.E.at(x);hist[d>>25][d&0xffffff]++;
   if((d>>25)>=29)continue;
   for(int i:{0,1,3,4,6,8,9}){
     auto y=h.add(x,i);int v=d+(1<<25)+W[i];auto [it,b]=h.E.emplace(y,v);
     if(b)Q.push_back(y);else it->second=min(it->second,v);
   }
 }
 set<pair<int,M>>seen;
 for(int n:{5,6})for(int B=1;B<(1<<(n-2));B++)if(weight(B)>=n-3)
 for(int C=1;C<(1<<(weight(B)-1));C++){
  if(n==6&&weight(C)!=2)continue;
  if(n==6&&B==15&&C!=5)continue;
  vector<string> chain(n+1,"");int b=0;
  for(int i=0;i<n;i++){
   chain[i]="9";
   if(i+1<n)chain[i]+="3";
   if(B>>i&1){chain[i]+="8";if(C>>b++&1)chain[i]+="0";}
  }
  auto rec=[&](auto&& self,int j,string w)->void{
   if(w.size()+n+1-j>27)return;
   if(j==n+1){
    if(w.size()<24)return;
    M r=0,s=0;int score=0;
    for(char c:w){r=h.add(r,c-48);score+=W[c-48]+(1<<25);}
    if(h.E.at(r)!=score)return;
    for(auto it=w.rbegin();it!=w.rend();it++)s=h.add(s,*it-48);
    assert(h.E.at(s)==score);
    if(seen.emplace(w.size(),min(r,s)).second)cout<<n<<" "<<B<<" "<<C<<" "<<w<<'\n';
    return;
   }
   for(string a:{"1","4","14","61","614"})self(self,j+1,w+a+chain[j]);
  };rec(rec,0,"");
 }
 // Single-zero six-nine cases.
 string a,b,c,w;
 while(cin>>a>>b>>c>>w)if(a=="31"){
   M r=0,s=0;
   for(char x:w)r=h.add(r,x-48);
   for(auto it=w.rbegin();it!=w.rend();it++)s=h.add(s,*it-48);
   assert(w.size()>=24);
   if(seen.emplace(w.size(),min(r,s)).second)cout<<6<<" "<<b<<" "<<c<<" "<<w<<'\n';
 }
}
