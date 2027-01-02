#include <immintrin.h>
#include "../20/action.hpp"
// Dense connected, rank-ten trace census. Stopping early requires an actual lift.
struct Test:Action{
 using Action::Action;
 int liftprice(int x,int y){
   // y = Gamma x. Always use valid transvections, including detours.
   if(!x||!y)return 999;
   unsigned state=131*(x+33*y);
   for(int k=0;k<4;k++){
    int v=x,w=y,avoid=0;
    for(int t=0;t<14;t++){
     if(!(v&(v-1)))return 2*t+1;
     int a=v&w;
     if(a==avoid)a=w&~v;
     if(!a)break;
     state=state*1664525+1013904223;
     int p=_pdep_u32(1<<((state>>16)%weight(a)),a);
     avoid=v&p?0:p;
     v^=p;w^=g[low(p)];
    }
   }
   return 999;
 }
 int greedy(int r){
   int tries=0;
   for(int i=0;i<9;i++){
    int x=1<<i;
    for(int f=(2047&~g[i])&~((2<<i)-1);f;f&=f-1){
     int j=low(f),y=1<<j;
     int a=liftprice(r^x^y,g[i]^g[j]);if(a>100)continue;
     for(int m=(f&(f-1))&~g[j];m;m&=m-1){
      int k=low(m),z=1<<k;
      int b=liftprice(r^x^z,g[i]^g[k]);
      int c=liftprice(r^y^z,g[j]^g[k]);
      int d=liftprice(x^y^z,g[i]^g[j]^g[k]);
      int val=3+a+b+c+d;
      if(val<=125)return val;
      if(++tries==6)return 999;
     }
    }
   }
   return 999;
 }
};
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 U count=0,rank=0,eligible=0,cheap=0,uncovered=0,large=0;
 string s;map<int,U> hist;
 while(cin>>s){
  Test A(s);count++;
  if(A.k!=1)continue;rank++;
  int r=A.rad[0];if(parity(r)||!A.q(r))continue;eligible++;
  int p=A.greedy(r);
  if(p<999){cheap++;hist[p]++;continue;}
  A.roots();
  if(A.cnt!=1023){cout<<"partial "<<s<<" "<<r<<" "<<A.cnt<<endl;uncovered++;continue;}
  string word;int t=A.plane(r,159,word);hist[t]++;
  assert(t<999&&word.size()==t);
  if(t>159){cout<<s<<" "<<r<<" "<<t<<" "<<word<<endl;large++;}
 }
 cerr<<"counts "<<count<<" "<<rank<<" "<<eligible<<" "<<cheap<<" "<<uncovered<<" "<<large<<endl;
 for(auto [t,n]:hist)cerr<<t<<" "<<n<<endl;
}
