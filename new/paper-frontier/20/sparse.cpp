#include "action.hpp"
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int bound=atoi(argv[1]),n=0,c=0,d=0;
 string s;map<int,int> hist;
 while(cin>>s){
  n++;
  Action A(s);if(A.k!=1)continue;
  int r=A.rad[0];if(!A.q(r)||parity(r))continue;
  c++;A.roots();string word;
  if(A.cnt!=1023){d++;continue;}
  int t=A.plane(r,bound,word);
  assert(int(word.size())==t&&t<999);
  for(int j=0;j<11;j++){
    int x=0;
    for(char l:word){int i=l-48;x^=((j==i)^parity(A.g[i]&x))<<i;}
    assert(x==((r>>j&1)*r));
  }
  if(t>bound){hist[t]++;cout<<s<<" "<<r<<" "<<t<<" "<<word<<"\n";}
 }
 cerr<<n<<" "<<c<<" "<<d<<endl;
 for(auto [t,c]:hist)cerr<<t<<" "<<c<<"\n";
}
