// Move letters through a segment by their actual transvection action.
// A step is permitted only if the transported direction is again simple.
#include "action.hpp"
struct Slide:Action{
 using Action::Action;
 mt19937 rng;
 void verify(string w,int r){
  for(int j=0;j<n;j++){
   int x=0;for(char c:w){int i=c-48;assert(i>=0&&i<n);x^=((i==j)^parity(g[i]&x))<<i;}
   assert(x==((r>>j&1)*r));
  }
 }
 string walk(string w,int steps){
  int r=rad[0];verify(w,r);string best=w;int stall=0;
  for(int iter=0;iter<steps;iter++){
   int m=w.size(),j=rng()%m;
   rotate(w.begin(),w.begin()+j,w.end());
   if(rng()&1)reverse(w.begin(),w.end());
   int x=1<<(w[0]-48),k=-1,y=-1;
   for(int b=1;b<m;b++){
    int i=w[b]-48;
    if(x==(1<<i)){
     w.erase(b,1);w.erase(0,1);k=-2;break;
    }
    x^=parity(g[i]&x)<<i;
    if(!(x&(x-1))&&(x!=1<<(w[0]-48)||k<0||rng()%5==0))k=b,y=low(x);
   }
   if(k>0){w.erase(0,1);w.insert(k,1,'0'+y);}
   if(w.size()<best.size()){best=w;verify(w,r);stall=0;}
   if(++stall>3000){w=best;stall=0;}
   if((rng()%90==0&&w.size()<best.size()+6)||rng()%1100==0){
    int i=rng()%n;
    w.insert(0,2,'0'+i);
    rotate(w.begin(),w.begin()+1,w.end());
   }
  }
  return best;
 }
};
int main(int argc,char**argv){
 string s,w;int r,P,b;
 while(cin>>s>>r>>P>>b>>w){
  Slide a(s);a.rng.seed(20);w=a.walk(w,atoi(argv[1]));
  cout<<s<<" "<<r<<" "<<w.size()<<" "<<w<<endl;
 }
}

