#define main corridor_cli
#include "../22/corr.cpp"
#undef main
int main(){
 Search h("J?AA@AOU@I?");for(int i=0;i<11;i++)h.tri[i]=1<<i;
 using M=Search::Mat;
 vector<M> Q{0}; h.E.reserve(3000000);h.E[0]=0;
 int W[11]={1,0,0,4096,0,0,0,0,64,262144,0};
 map<int,map<int,int>> hist;
 for(int j=0;j<(int)Q.size();j++){
   auto x=Q[j];int d=h.E.at(x);hist[d>>24][d&0xffffff]++;
   if((d>>24)>=24)continue;
   for(int i:{0,1,3,4,6,8,9}){
     auto y=h.add(x,i);int v=d+(1<<24)+W[i];auto [it,b]=h.E.emplace(y,v);
     if(b)Q.push_back(y);else it->second=min(it->second,v);
   }
 }
 // Gaps 0..3 omit a three. 4..6 omit one of the internal eights.
 // Test all ordered doubles, including 161, and every insertion slot.
 for(int miss=0;miss<7;miss++){
  int tried=0,count=0;set<M> distinct;
  for(int bits=0;bits<(miss<4?128:64);bits++){
   string w;int a=0,b=0;
   for(int j=0;j<6;j++){
    w+=((bits>>j)&1?"1":"4");
    if(miss<4&&j&&j-1==miss)w+=bits&64?"1":"4";
    if(j==5)break;
    w+="9";
    if(j==4||j==miss)continue;
    w+="3";
    if(++a==(miss<4?3:4)||miss==3+a)continue;
    w+="8";
    if(++b==1)w+="0";
   }
   assert(w.size()==18&&b==2);
   for(int s=0;s<=18;s++){
    string word=w.substr(0,s)+"6"+w.substr(s);
    M r=0;int score=0;
    for(char c:word){r=h.add(r,c-'0');score+=W[c-'0']+(1<<24);}
    tried++;
    if(h.E.at(r)==score){
     count++;
     if(distinct.insert(r).second)cout<<"example "<<miss<<" "<<word<<endl;
    }
   }
  }
  cout<<"total "<<miss<<" "<<tried<<" "<<distinct.size()<<" "<<count<<endl;
 }
}
