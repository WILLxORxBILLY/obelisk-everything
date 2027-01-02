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
 vector<string> alphabet={"1","4","14","61","614"};
 int count=0;
 for(int A=0;A<128;A++)if(weight(A)>=3)
 for(int B=0;B<(1<<(weight(A)-1));B++)if(weight(B)>=2)
 for(int C=1;C<(1<<(weight(B)-1));C*=2){
  string chain[8]={"9","9","9","9","9","9","9","9"};int a=0,b=0;
  for(int i=0;i<7;i++)if(A>>i&1){
   chain[i]+="3";
   if(B>>a++&1){chain[i]+="8";if(C>>b++&1)chain[i]+="0";}
  }
  auto rec=[&](auto&& self,int j,string w)->void{
   if(w.size()+9-j>atoi(argv[1]))return;
   if(j==9){
    M r=0;int score=0;for(char c:w){r=h.add(r,c-48);score+=W[c-48]+(1<<25);}
    if(h.E.at(r)==score){count++;cout<<A<<" "<<B<<" "<<C<<" "<<w<<endl;}
    return;
   }
   for(auto g:alphabet){
    if(j>0&&j<8&&!(A>>(j-1)&1)&&g!="14"&&g!="614")continue;
    self(self,j+1,w+g+(j==8?"":chain[j]));
   }
  };rec(rec,0,"");
 }
 cout<<"count "<<count<<endl;
}
