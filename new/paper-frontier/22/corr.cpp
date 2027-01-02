#include "../20/action.hpp"
struct Search:Action{
 using Action::Action;
 U *seen;size_t capT;
 static constexpr U MASK=(1ULL<<41)-1;
 U key(U y){
   U h=(y^(y>>21))*0x9e3779b97f4a7c15ULL;
   return (h^(h>>32))&(capT-1);
 }
 int lookup(U y,int cost=255){
   size_t j=key(y);
   while(seen[j]&&(seen[j]&MASK)!=y)j=(j+1)&(capT-1);
   if(seen[j])return (seen[j]>>41)-1;
   if(cost<255)seen[j]=y|(U(cost+1)<<41);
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
 seen=(U*)calloc(capT,sizeof(U));assert(seen);
 vector<U> curr{0},next;lookup(0,0);U total=1;
 cout<<r<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<endl;
 for(int t=1;t<=H;t++){
  next.clear();
  for(U x:curr){
   int i=f[x&2047],j=u[(x>>11)&1023],l=v[(x>>21)&1023],o=w[(x>>31)&1023];
   for(int m=i|j|l|o;m;m&=m-1){
    int p=low(m);U y=x^edge[p][((i>>p)&1)|(((j>>p)&1)<<1)|(((l>>p)&1)<<2)|(((o>>p)&1)<<3)];
    if(lookup(y,t)!=255)continue;
    next.push_back(y);
    if(lookup(y^r)!=255)center.push_back(y);
   }
  }
  total+=next.size();cout<<t<<" "<<next.size()<<" "<<total<<" "<<center.size()<<endl;
  curr.swap(next);
  assert(!curr.empty()&&total<capT*0.85);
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
 using Key=pair<U,int>;
 using Set=vector<pair<Mat,int>>;
 map<Key,Set> cache;
 const Set& paths(U x,int b){
   auto [it,ok]=cache.try_emplace({x,b}); Set&ans=it->second;
   if(!ok)return ans;
   if(!x)ans={{0,0}};
   if(!b)return ans;
   for(int i=0;i<11;i++){
     U y=step(x,i);
     if(lookup(y)>=b)continue;
     for(auto [z,l]:paths(y,b-1))ans.emplace_back(add(z,i),l+1);
   }
   sort(ans.begin(),ans.end());
   ans.erase(unique(ans.begin(),ans.end(),[](auto a,auto b){return a.first==b.first;}),ans.end());
   return ans;
 }
 struct Hash{
  size_t operator()(Mat x) const{
   U h=(U(x)*0x9e3779b97f4a7c15ULL)^(U(x>>64)*0xd6e8feb86659fd93ULL);
   return h^(h>>29);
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
 void solve(int H,int bound){
   if(E.empty())base();
   U num=0,total=0,largest=0;int price=1000,raw=1000;
   for(auto x:center){
     int i=lookup(x),j=lookup(x^rad[0]);if(i+j>bound||i>H||j>H)continue;
     int a=min(H,bound-j),b=min(H,bound-i);assert(a>=i&&b>=j);
     const auto &P=paths(x,a),&Q=paths(x^rad[0],b);
     largest=max<U>(largest,max(P.size(),Q.size()));
     num++;
     for(auto [y,s]:P)for(auto [z,t]:Q){
       if(s+t>bound)continue;
       total++;int ell=E.at(diff(y,z));
       price=min(price,ell+s+t);raw=min(raw,ell);
     }
     if(num%10000==0)cout<<"progress "<<num<<" "<<total<<" "<<largest<<" "<<price<<endl;
     if(cache.size()>100000)cache.clear();
   }
   cout<<"complete "<<bound<<" "<<num<<" "<<total<<" "<<largest<<" "<<price<<" "<<raw<<endl;
 }
};
int main(int argc,char**argv){
 assert(argc==3||argc==4);
 int b=atoi(argv[1]),h=(b+1)/2;
 Search H("J?AA@AOU@I?");H.build(argc==4 ? max(h,atoi(argv[3])) : h,atoi(argv[2]));for(int i=126;i<=b;i++) H.solve((i+1)/2,i);return 0;
}
