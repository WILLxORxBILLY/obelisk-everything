// Bidirectional BFS with a single table by radical translation.
// Four guard columns in row form. Each bitplane stores masks, with
// quotient coordinates for three live differences.
#include "../20/action.hpp"
struct Search:Action{
 using Action::Action;
 U *seen;size_t capT;
 U key(U y){
   U h=(y^(y>>21))*0x9e3779b97f4a7c15ULL;
   return (h^(h>>32))&(capT-1);
 }
 bool record(U y,bool insert){
   size_t j=key(y);
   while(seen[j]&&seen[j]!=y+1)j=(j+1)&(capT-1);
   if(seen[j])return true;
   if(insert)seen[j]=y+1;
   return false;
 }
 void run(int a,int b,int c,int d,int power){
 int r=rad[0];assert(k==1&&n==11&&r>>10&&Q(r)&&q(r)&&parity(a&r));
 for(int *h:{&b,&c,&d})if(parity(*h&r))*h^=a;
 auto pack=[&](int x){return x^((x>>10)*r);};
 int f[2048],u[1024],v[1024],w[1024];
 U edge[11][16];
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
 vector<U> curr{0},next;record(0,true);U total=1;
 cout<<r<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<endl;
 for(int t=1;;t++){
  next.clear();bool odd=false,even=false;
  for(U x:curr){
   int i=f[x&2047],j=u[(x>>11)&1023],l=v[(x>>21)&1023],o=w[(x>>31)&1023];
   for(int m=i|j|l|o;m;m&=m-1){
    int p=low(m);U y=x^edge[p][((i>>p)&1)|(((j>>p)&1)<<1)|(((l>>p)&1)<<2)|(((o>>p)&1)<<3)];
    if(record(y,true))continue;
    next.push_back(y);
    if(record(y^r,false))even=true;
   }
  }
  if(even)for(U x:curr)if(record(x^r,false))odd=true;
  total+=next.size();cout<<t<<" "<<next.size()<<" "<<total<<" "<<(even?2*t-odd:0)<<endl;
  if(even)break;
  curr.swap(next);
  assert(!curr.empty()&&total<capT*0.8);
 }
 }
};
int main(int argc,char**argv){
 Search H(argv[1]);H.run(atoi(argv[2]),atoi(argv[3]),atoi(argv[4]),atoi(argv[5]),atoi(argv[6]));
}
