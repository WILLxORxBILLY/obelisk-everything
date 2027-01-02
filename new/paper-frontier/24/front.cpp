#define main setup_main
#include "wider.cpp"
#undef main
using M=Search::Mat;
using List=vector<M>;
using Layer=unordered_map<U,List>;
constexpr M mask=(M(1)<<121)-1;
int cost(M x){return x&127;}
M mat(M x){return x>>7;}
int main(int argc,char**argv){
 assert(argc==3);
 Search h("J?AA@AOU@I?");h.build(0,1);free(h.seen);h.base();
 string prefix=argv[2];int b=atoi(argv[1]),H=(b+1)/2;
 vector<tuple<U,int,int>> meet;ifstream info(prefix+"meet");U x;int i,j;
 set<pair<U,int>> wants;
 while(info>>x>>i>>j){
  meet.emplace_back(x,i,j);wants.emplace(x,i);wants.emplace(x^h.rad[0],j);
 }
 assert(!meet.empty());
 map<pair<U,int>,List> save;
 Layer prev;
 for(int d=0;d<=H;d++){
  ifstream f(prefix+to_string(d),ios::binary);assert(f);
  Layer cur;U total=0,big=0;
  while(f.read((char*)&x,sizeof x)){
   auto &v=cur[x];if(x==0)v.push_back(0);
   for(int p=0;p<11;p++){
    auto it=prev.find(h.step(x,p));if(it==prev.end())continue;
    for(auto y:it->second){
      M z=h.add(mat(y),p);assert(z<=mask);
      v.push_back((z<<7)|(cost(y)+1));
    }
   }
   sort(v.begin(),v.end());
   v.erase(unique(v.begin(),v.end(),[](M a,M b){return mat(a)==mat(b);}),v.end());
   // Ignore a candidate only when a strictly shorter lift reaches it
   // by prepending a silent correction for no more than the difference.
   sort(v.begin(),v.end(),[](M a,M b){return cost(a)<cost(b);});
   size_t keep=0;
   for(M y:v){
    bool drop=false;
    for(size_t l=0;l<keep&&cost(v[l])<cost(y);l++){
     M delta=h.diff(mat(y),mat(v[l]))^h.R;
     if(h.E.at(delta)<=cost(y)-cost(v[l])){drop=true;break;}
    }
    if(!drop)v[keep++]=y;
   }
   v.resize(keep);
   assert(!v.empty());v.shrink_to_fit();total+=v.size();big=max(big,U(v.size()));
   if(wants.count({x,d}))save.emplace(make_pair(x,d),v);
  }
  cout<<"layer "<<d<<" "<<cur.size()<<" "<<total<<" "<<big<<endl;
  prev.swap(cur);
 }
 assert(wants.size()==save.size());
 U count=0,num=0,big=0;int price=1000,raw=1000;
 for(auto [x,i,j]:meet){
   auto &P=save.at({x,i});auto &Q=save.at({x^h.rad[0],j});
   big=max<U>(big,max(P.size(),Q.size()));
   for(auto y:P)for(auto z:Q){
     int t=cost(y)+cost(z);if(t>b)continue;
     int ell=h.E.at(h.diff(mat(y),mat(z)));
     price=min(price,ell+t);raw=min(raw,ell);count++;
   }
   if(++num%10000==0)cout<<"progress "<<num<<" "<<count<<" "<<big<<" "<<price<<endl;
 }
 cout<<"complete "<<b<<" "<<num<<" "<<count<<" "<<big<<" "<<price<<" "<<raw<<endl;
}
