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
   if((d>>25)>=30)continue;
   for(int i:{0,1,3,4,6,8,9}){
     auto y=h.add(x,i);int v=d+(1<<25)+W[i];auto [it,b]=h.E.emplace(y,v);
     if(b)Q.push_back(y);else it->second=min(it->second,v);
   }
 }
 vector<pair<int,int>> parent{{0,0}};
 {vector<M> u{0};set<M> seen{0};
  for(int j=0;j<(int)u.size();j++)for(int i:{1,3,4,6,8,9}){
   M v=h.add(u[j],i);if(!seen.insert(v).second)continue;
   u.push_back(v);parent.push_back({j,i});
  }
 }
 assert(parent.size()==51840);
 vector<M> L(51840),R(51840);
 string word;int all=0,ok=0;
 while(cin>>word){
  all++;L[0]=R[0]=0;int p=word.find('5');assert(p>=0);
  int score=0;
  for(int j=0;j<p;j++)L[0]=h.add(L[0],word[j]-48);
  for(int j=word.size()-1;j>p;j--)R[0]=h.add(R[0],word[j]-48);
  for(char c:word)if(c!='5')score+=(1<<25)+W[c-48];
  bool good=true;
  for(int j=0;j<51840;j++){
   auto [k,i]=parent[j];if(j){L[j]=h.add(L[k],i);R[j]=h.add(R[k],i);}
   auto a=h.E.find(L[j]);if(a==h.E.end()||a->second>=score)continue;
   auto b=h.E.find(R[j]);if(b!=h.E.end()&&a->second+b->second<score){good=false;break;}
  }
  if(good){cout<<word<<endl;ok++;}
 }
 cout<<"counts "<<all<<" "<<ok<<endl;
}
