#define main setup_main
#include "wider.cpp"
#undef main
using M=Search::Mat;
using List=vector<M>;
struct Layer {
 unordered_map<U,int> ix;
 vector<U> keys;
 vector<List> values;
};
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
 M scatter[2048]={};
 for(int x=1;x<2048;x++)scatter[x]=scatter[x&(x-1)]|(M(1)<<(11*low(x)));
 auto deltaOf=[&](M x,M y){
   M r=x;
   for(int j=0;j<11;j++){
     int t=1<<j;
     for(int m=h.g[j];m;m&=m-1)t^=h.row(x,low(m));
     r^=scatter[h.row(y,j)]*t;
   }
   return r;
 };
 Layer prev;
 for(int d=0;d<=H;d++){
  ifstream f(prefix+to_string(d),ios::binary);assert(f);
  Layer cur;U total=0,big=0;
  while(f.read((char*)&x,sizeof x))cur.keys.push_back(x);
  cur.values.resize(cur.keys.size());
  cur.ix.reserve(cur.keys.size()*2);
  for(int i=0;i<(int)cur.keys.size();i++)cur.ix.emplace(cur.keys[i],i);
  const auto &old=prev;
  #pragma omp parallel for schedule(dynamic,2048)
  for(int t=0;t<(int)cur.keys.size();t++){
   U x=cur.keys[t];
   auto &v=cur.values[t];if(x==0)v.push_back(0);
   for(int p=0;p<11;p++){
    auto it=old.ix.find(h.step(x,p));if(it==old.ix.end())continue;
    for(auto y:old.values[it->second]){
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
     M delta=deltaOf(mat(y),mat(v[l]));
     if(h.E.at(delta)<=cost(y)-cost(v[l])){drop=true;break;}
    }
    if(!drop)v[keep++]=y;
   }
   v.resize(keep);
   assert(!v.empty());v.shrink_to_fit();
  }
  for(int t=0;t<(int)cur.keys.size();t++){
   auto x=cur.keys[t];auto &v=cur.values[t];total+=v.size();big=max(big,U(v.size()));
   if(wants.count({x,d}))save.emplace(make_pair(x,d),v);
  }
  cout<<"layer "<<d<<" "<<cur.keys.size()<<" "<<total<<" "<<big<<endl;
  swap(prev,cur);
 }
 assert(wants.size()==save.size());
 U count=0,num=0,big=0;int price=1000,raw=1000;
 for(auto [x,i,j]:meet){
   auto &P=save.at({x,i});auto &Q=save.at({x^h.rad[0],j});
   big=max<U>(big,max(P.size(),Q.size()));
   for(auto y:P)for(auto z:Q){
     int t=cost(y)+cost(z);if(t>b)continue;
     int ell=h.E.at(deltaOf(mat(y),mat(z))^h.R);
     price=min(price,ell+t);raw=min(raw,ell);count++;
   }
   if(++num%10000==0)cout<<"progress "<<num<<" "<<count<<" "<<big<<" "<<price<<endl;
 }
 cout<<"complete "<<b<<" "<<num<<" "<<count<<" "<<big<<" "<<price<<" "<<raw<<endl;
}
