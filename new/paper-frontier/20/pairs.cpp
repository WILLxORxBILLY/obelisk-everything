#include "pack.cpp"
int main(int argc,char**argv){
 string s,w;int r,t;int budget=atoi(argv[1]);
 while(cin>>s>>r>>t>>w){
  Pack a(s);a.roots();int k=a.greedy(r,budget,w);cout<<s<<" "<<r<<" "<<k<<" "<<w<<endl;
 }
}
