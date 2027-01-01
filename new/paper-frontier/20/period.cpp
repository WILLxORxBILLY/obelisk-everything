// Search small odd orders of short products. Successes prove upper bounds only.
#include "action.hpp"
struct Hunt:Action{
 using Action::Action;
 int w[63],len,best=1000,full,anchor;
 string ans;
 long long tries=0;
 void test(){
  tries++;
  int T[12]={},V[12]={},d=0;
  for(int j=0;j<n;j++){
   int i=1<<j,x=i;
   for(int t=0;t<len;t++)x^=parity(g[w[t]]&x)<<w[t];
   V[j]=T[j]=x;
  }
  for(int i=2;i*len<best;i++){
   bool ok=true;
   for(int j=0;j<n;j++){
     int v=0;for(int a=V[j];a;a&=a-1)v^=T[low(a)];
     V[j]=v;if(v!=1<<j)ok=false;
   }
   if(ok){
    if(i%2){
     ans.clear();best=i*len;
     for(int t=0;t<best;t++)ans.push_back(48+w[t%len]);
     for(int j=0;j<n;j++){
      int x=0;for(int t=0;t<best;t++){int a=w[t%len];x^=((j==a)^parity(x&g[a]))<<a;}
      assert(x==((rad[0]>>j&1)*rad[0]));
     }
    }
    return;
   }
  }
 }
 void dfs(int t,int seen,int forb,int one,int zero){
   if(t==len){test();return;}
   int need=full^seen;
   int mask=full&~(forb|zero|one|(1<<anchor));
   if(weight(need)==len-t)mask&=need;
   for(;mask;mask&=mask-1){
     int i=low(mask),b=1<<i,v=g[i];
     w[t]=i;
     dfs(t+1,seen|b,((forb|(b-1))&~v),(one&~v)|(zero&v),(zero&~v)|b);
   }
 }
 void run(string s,int lim){
   full=M-1;best=251;assert(k==1);
   for(len=n;len<=lim&&len*3<best;len+=2){
    for(anchor=0;anchor<n;anchor++)if(weight(g[anchor])<=2){
     w[0]=anchor;
     dfs(1,1<<anchor,0,0,1<<anchor);
    }
    if(len>=19&&best<145)break;
   }
   cout<<s<<" "<<tries<<" "<<best<<" "<<ans<<endl;
 }
};
int main(int argc,char**argv){string s;while(cin>>s){Hunt H(s);H.run(s,atoi(argv[1]));}}

