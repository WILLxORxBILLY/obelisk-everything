#include "../20/action.hpp"
struct Search:Action{
 using Action::Action;
 unsigned *seen;size_t capT;
 static constexpr U MASK=(1ULL<<41)-1;
 U key(U y){
  U h=((y^(y>>21))*0x9e3779b97f4a7c15ULL)&MASK;
  return h^(h>>19);
 }
 unsigned pos(U h){
  unsigned j=h&(capT-1),v=(h>>31);
  while(seen[j]&&(seen[j]&0xfffff)!=v){
   j=(j+1)&(capT-1);v+=1024;assert(v<(1u<<20));
  }
  return j;
 }
 int lookup(U y,int cost=255){
  U h=key(y);unsigned j=pos(h);
  if(seen[j])return ((seen[j]>>20)&127)-1;
  if(cost<255)seen[j]=unsigned(h>>31)|(((j-h)&(capT-1))<<10)|((cost+1)<<20);
  return 255;
 }
 int f[2048],u[1024],v[1024],w[1024];
 U edge[11][16];
 U step(U x,int p){
  int i=f[x&2047],j=u[(x>>11)&1023],l=v[(x>>21)&1023],o=w[(x>>31)&1023];
  return x^edge[p][((i>>p)&1)|(((j>>p)&1)<<1)|(((l>>p)&1)<<2)|(((o>>p)&1)<<3)];
 }
 vector<U> center;
 void build(int H,int power){
 int a=4,b=128,c=1024,d=32;
 int r=rad[0];assert(k==1&&n==11&&r>>10&&Q(r)&&q(r)&&parity(a&r));
 for(int *h:{&b,&c,&d})if(parity(*h&r))*h^=a;
 auto pack=[&](int x){return x^((x>>10)*r);};
 for(int j=0;j<2048;j++){
  f[j]=a^mul(j);
  if(j<1024){u[j]=b^mul(j);v[j]=c^mul(j);w[j]=d^mul(j);}
 }
 for(int i=0;i<11;i++)for(int j=0;j<16;j++){
  U t=pack(1<<i);
  edge[i][j]=((j&1)<<i)|((j&2)?t<<11:0)|((j&4)?t<<21:0)|((j&8)?t<<31:0);
 }
 capT=1ULL<<power;
 seen=(unsigned*)calloc(capT,sizeof(unsigned));assert(seen);
 vector<U> curr{0},next;lookup(0,0);U total=1;
 cout<<r<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<endl;
 for(int t=1;t<=H;t++){
  next.clear();
  U buf[512];int count=0;auto flush=[&](){for(int kk=0;kk<count;kk++){U y=buf[kk];if(lookup(y,t)!=255)continue;next.push_back(y);if(lookup(y^r)!=255)center.push_back(y);}count=0;};for(U x:curr){
   int i=f[x&2047],j=u[(x>>11)&1023],l=v[(x>>21)&1023],o=w[(x>>31)&1023];
   for(int m=i|j|l|o;m;m&=m-1){
    int p=low(m);U y=x^edge[p][((i>>p)&1)|(((j>>p)&1)<<1)|(((l>>p)&1)<<2)|(((o>>p)&1)<<3)];
    buf[count++]=y;__builtin_prefetch(seen+(key(y)&(capT-1)));__builtin_prefetch(seen+(key(y^r)&(capT-1)));if(count==512)flush();
   }
  }
  flush();total+=next.size();cout<<t<<" "<<next.size()<<" "<<total<<" "<<center.size()<<endl;
  curr.swap(next);if(t==H){vector<U>().swap(curr);vector<U>().swap(next);}
  assert((t==H||!curr.empty())&&total<capT*0.85);
 }
 }
 using Mat=__uint128_t;
 Mat tri[11],R;
 Mat add(Mat x,int a){
   Mat b=tri[a];for(int m=g[a];m;m&=m-1)b^=x>>(11*low(m));
   return x^((b&2047)<<(11*a));
 }
 int row(Mat x,int a){return (x>>(11*a))&2047;}
 Mat diff(Mat x,Mat y){
   // apply x then inverse(y) then target. inverse(y) is transpose.
   Mat z=R;
   for(int i=0;i<11;i++){
     int h=row(x,i);
     for(int j=0;j<11;j++)if(row(y,j)>>i&1){
       h^=1<<j;for(int m=g[j];m;m&=m-1)h^=row(x,low(m));
     }
     z^=Mat(h)<<(11*i);
   }
   return z;
 }
 struct Hash{
  size_t operator()(Mat x) const{
   U h=(U(x)*0x9e3779b97f4a7c15ULL)^(U(x>>64)*0xd6e8feb86659fd93ULL);
   return h^(h>>27);
  }
 };
 unordered_map<Mat,int,Hash>E;
 void base(){
   R=0;int r=rad[0];
   for(int i=0;i<11;i++){
     tri[i]=1<<i;
     if((r>>i)&1)R|=Mat(r)<<(11*i);
   }
   vector<Mat> q{0};E.reserve(3000000);E[0]=0;
   for(int j=0;j<(int)q.size();j++){
     Mat x=q[j];int d=E.at(x);
     for(int i:{0,1,3,4,6,8,9}){
       Mat y=add(x,i);
       if(E.emplace(y,d+1).second)q.push_back(y);
     }
   }
   cout<<"silent "<<q.size()<<" "<<E.at(q.back())<<endl;
   assert(E.size()==2903040&&E.at(q.back())==63);
 }
 void save(const string& prefix,int bound){
  int h=(bound+1)/2;
  vector<vector<U>> need(h+1);
  auto request=[&](U x,int d){
   auto &s=seen[pos(key(x))];if(!s)return;
   int a=((s>>20)&127)-1;
   if(a>d)return;
   assert(d-a<=bound-126&&d-a<31);
   if((s>>27)==d-a+1)return;
   s=(s&((1u<<27)-1))|(unsigned(d-a+1)<<27);
   need[d].push_back(x);
  };
  ofstream centers(prefix+"meet");
  for(auto x:center){
   int a=lookup(x),b=lookup(x^rad[0]);if(a+b>bound||a>h||b>h)continue;
   int i=min(h,bound-b),j=min(h,bound-a);
   request(x,i);request(x^rad[0],j);
   centers<<x<<" "<<i<<" "<<j<<"\n";
  }
  // Seeds with smaller allowances must be inserted in layer order.
  for(int d=h;d>=0;d--){
   auto &v=need[d];sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());
   cout<<"need "<<d<<" "<<v.size()<<endl;
   ofstream f(prefix+to_string(d),ios::binary);f.write((char*)v.data(),v.size()*sizeof(U));
   if(d)for(U x:v)for(int i=0;i<11;i++)request(step(x,i),d-1);
   vector<U>().swap(v);
  }
 }
};
int main(int argc,char**argv){
 Search h("J?AA@AOU@I?");
 int b=atoi(argv[1]);h.build((b+1)/2,31);h.save(argv[2],b); if(argc>3){for(size_t j=0;j<h.capT;j++)h.seen[j]&=(1u<<27)-1; h.save(argv[3],141);}return 0;
}
