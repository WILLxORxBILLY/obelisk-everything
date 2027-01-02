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
 int bound=argc>1?atoi(argv[1]):21;
 vector<string> alphabet={"1","4","14","61","614"};
 for(int miss=0;miss<=9;miss++){
  int count=0; set<M> distinct;
  string chain[5]={"9","9","9","9","9"};int a=0,b=0;
  for(int j=0;j<4;j++){
   if(j==miss)continue;
   chain[j]+="3";
   if(++a==(miss<4?3:4)||miss==3+a)continue;
   chain[j]+="8";
   if(++b==(miss<7?2:3)||miss==6+b)continue;
   chain[j]+="0";
  }
  auto visit=[&](auto&& self,int j,string word,string l)->void{
   if(word.size()+6-j>bound)return;
   if(j==6){
    M r=0;int score=0;for(char c:word){r=h.add(r,c-'0');score+=W[c-'0']+(1<<25);}
    if(h.E.at(r)==score){count++;distinct.insert(r);cout<<miss<<" "<<l<<" "<<word<<endl;}
    return;
   }
   for(auto g:alphabet){
    if(miss<4&&j==miss+1&&g!="14"&&g!="614")continue;
    self(self,j+1,word+g+(j==5?"":chain[j]),l+g+".");
   }
  };visit(visit,0,"","");
  cout<<"total "<<miss<<" "<<distinct.size()<<" "<<count<<endl;
 }
}
