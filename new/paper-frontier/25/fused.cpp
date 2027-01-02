#define main setup_main
#include "deep.cpp"
#undef main
#include <omp.h>
#include <immintrin.h>
using M=Search::Mat;
constexpr M mask=(M(1)<<121)-1;
inline int cost(M x){return x&127;}
inline M mat(M x){return x>>7;}
inline U mix(U x){return ((x^(x>>29))*0x9e3779b97f4a7c15ULL);}
struct Slice {
 const M *data=nullptr;int n=0;
 const M *begin()const{return data;}
 const M *end()const{return data+n;}
};
struct Pool {
 vector<unique_ptr<M[]>> blocks;
 static constexpr int size=65536;
 int used=size;
 Slice save(const vector<M>&v){
   int n=v.size();assert(n&&n<size);
   if(used+n>size){blocks.emplace_back(new M[size]);used=0;}
   M *p=blocks.back().get()+used;used+=n;
   copy(v.begin(),v.end(),p);return {p,n};
 }
};
struct Layer {
 vector<U> keys;
 vector<int> index;
 vector<Slice> lists;
 vector<Pool> pool;
 int bits=0;
 void load(const string&name){
   ifstream f(name,ios::binary|ios::ate);assert(f);
   auto n=U(f.tellg());assert(n%8==0&&n&&n<(1ULL<<32));
   keys.resize(n/8);f.seekg(0);f.read((char*)keys.data(),n);assert(f);
   lists.resize(keys.size());pool.resize(omp_get_max_threads());
   while((1ULL<<bits)<keys.size()*2)bits++;
   index.resize(1ULL<<bits);
   for(int i=0;i<int(keys.size());i++){
    unsigned j=bucket(keys[i]);
    while(index[j])j=(j+1)&(index.size()-1);
    index[j]=i+1;
   }
 }
 unsigned bucket(U x)const{return mix(x)>>(64-bits);}
 int find(U x)const{
   unsigned j=bucket(x);
   while(index[j]){
    int i=index[j]-1;if(keys[i]==x)return i;
    j=(j+1)&(index.size()-1);
   }
   return -1;
 }
 Slice at(U x)const{int i=find(x);assert(i>=0);return lists[i];}
};
constexpr M inside(){
 M both=0;int k=0;
 for(int i:{0,1,3,4,6,8,9})k|=1<<i;
 for(int i=0;i<11;i++)if(k>>i&1)both|=M(k)<<(11*i);
 return both;
}
constexpr M K=inside();
inline U pack(M x){
 assert(!(x&~K));
 return _pext_u64(U(x),U(K))|(_pext_u64(U(x>>64),U(K>>64))<<__builtin_popcountll(U(K)));
}
struct Dict {
 int bits;vector<U> slots;
 Dict(int power):bits(power),slots(1ULL<<power){}
 U pos(U key)const{
   U i=mix(key)>>(64-bits);
   while(slots[i]&&((slots[i]>>7)!=key))i=(i+1)&(slots.size()-1);
   return i;
 }
 void put(M x,int len){U k=pack(x);slots[pos(k)]=(k<<7)|(len+1);}
 int get(M x)const{U v=slots[pos(pack(x))];return v?(v&127)-1:999;}
};
M scatter[2048];
inline M delta(M x,M y){
 // x * transpose(y) via rows of I + Gamma x
 constexpr int g[11]={288,576,1152,768,512,1025,2,1028,9,26,164};
 M r=x;
 #pragma GCC unroll 11
 for(int j=0;j<11;j++){
    int t=1<<j;
    for(int e=g[j];e;e&=e-1)t^=int(x>>(11*low(e)));
    r^=scatter[int(y>>(11*j))&2047]*(t&2047);
 }
 return r;
}
inline int columns(M x){
 x|=x>>66;x|=x>>33;x|=x>>22;x|=x>>11;
 return weight(int(x)&2047);
}
int main(int argc,char**argv){
 assert(argc==3);
 Search h("J?AA@AOU@I?");h.build(0,1);free(h.seen);h.base();
 string prefix=argv[2];int b=atoi(argv[1]),H=(b+1)/2;
 assert(b%2==1&&b<=143);
 int maxSlack=b-126;
 for(int x=1;x<2048;x++)scatter[x]=scatter[x&(x-1)]|(M(1)<<(11*low(x)));
 Dict full(23),small(20);
 int inserted=0;
 for(auto [x,l]:h.E){full.put(x,l);if(l<=maxSlack){assert(++inserted<700000);small.put(x,l);}}
 for(auto [x,l]:h.E){assert(full.get(x)==l);if(l<=maxSlack)assert(small.get(x)==l);}
 h.E.clear();h.E.rehash(0);
 Layer prev;
 for(int d=0;d<=H;d++){
  Layer cur;cur.load(prefix+to_string(d));U total=0,big=0;
  const auto &old=prev;
  #pragma omp parallel reduction(+:total) reduction(max:big)
  {
   auto &pool=cur.pool[omp_get_thread_num()];
   vector<M>v;
   #pragma omp for schedule(dynamic,1024)
   for(int t=0;t<int(cur.keys.size());t++){
    U x=cur.keys[t];v.clear();if(x==0)v.push_back(0);
    if(d){
     U pred[11];int idx[11];
     for(int p=0;p<11;p++){pred[p]=h.step(x,p);__builtin_prefetch(&old.index[old.bucket(pred[p])]);}
     for(int p=0;p<11;p++){idx[p]=old.find(pred[p]);if(idx[p]>=0)__builtin_prefetch(old.lists[idx[p]].data);}
     for(int p=0;p<11;p++)if(idx[p]>=0){
      for(auto y:old.lists[idx[p]]){
       M z=h.add(mat(y),p);assert(z<=mask);
       v.push_back((z<<7)|(cost(y)+1));
      }
     }
    }
    sort(v.begin(),v.end());
    v.erase(unique(v.begin(),v.end(),[](M a,M b){return mat(a)==mat(b);}),v.end());
    sort(v.begin(),v.end(),[](M a,M b){return cost(a)<cost(b);});
    size_t keep=0;
    for(M y:v){
     bool drop=false;
     for(size_t l=0;l<keep&&cost(v[l])<cost(y);l++){
      int gap=cost(y)-cost(v[l]);assert(gap<=maxSlack);
      if(columns(mat(y^v[l]))>gap)continue;
      if(small.get(delta(mat(y),mat(v[l])))<=gap){drop=true;break;}
     }
     if(!drop)v[keep++]=y;
    }
    v.resize(keep);cur.lists[t]=pool.save(v);
    total+=keep;big=max(big,U(keep));
   }
  }
  cout<<"layer "<<d<<" "<<cur.keys.size()<<" "<<total<<" "<<big<<endl;
  if(d<H){prev=move(cur);continue;}
  // For odd budget and all meetings in B_H only the two final layers are needed.
  ifstream f(prefix+"meet");assert(f);
  U x,num=0,count=0,largest=0;int i,j,price=999,raw=999;
  while(f>>x>>i>>j){
   assert(i==H&&(j==H||j==H-1));
   auto P=cur.at(x),Q=(j==H?cur:prev).at(x^h.rad[0]);
   largest=max<U>(largest,max(P.n,Q.n));
   for(auto y:P)for(auto z:Q){
    int t=cost(y)+cost(z);if(t>b)continue;
    int ell=full.get(delta(mat(y),mat(z))^h.R);assert(ell<=63);
    if(ell+t<price&&ell+t<169)cerr<<"short "<<x<<" "<<i<<" "<<j<<" "<<U(y>>64)<<" "<<U(y)<<" "<<U(z>>64)<<" "<<U(z)<<endl;
    price=min(price,ell+t);raw=min(raw,ell);count++;
   }
   if(++num%10000==0)cout<<"progress "<<num<<" "<<count<<" "<<largest<<" "<<price<<endl;
  }
  assert(num&&f.eof());
  cout<<"complete "<<b<<" "<<num<<" "<<count<<" "<<largest<<" "<<price<<" "<<raw<<endl;
 }
}
