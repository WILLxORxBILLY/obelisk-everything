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
   if((d>>24)>=27)continue;
   for(int i:{0,1,3,4,8,9}){
     auto y=h.add(x,i);int v=d+(1<<24)+W[i];auto [it,b]=h.E.emplace(y,v);
     if(b)Q.push_back(y);else it->second=min(it->second,v);
   }
 }
 for(auto &[d,z]:hist){
    cout<<d<<" max "<<(z.rbegin()->first>>18);
    for(auto [u,n]:z)if((u>>18)>=5&&d<=21)cout<<" "<<(u>>18)<<"/"<<(u>>12&63)<<"/"<<(u>>6&63)<<"/"<<(u&63)<<"="<<n;
    cout<<endl;
 }
}
