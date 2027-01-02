// Independent scalar evaluation, inversion, all guard checks and silent lengths.
#define main corridor_cli
#include "corr.cpp"
#undef main
int main(){
 Search h("J?AA@AOU@I?");
 h.build(18,18);
 h.base();
 using Mat=Search::Mat;
 auto matrix=[&](string w){
    Mat x=0;for(char c:w)x=h.add(x,c-48);return x;
 };
 auto act=[&](int y,string w){
    int x=0;for(char c:w){int j=c-48;x^=(((y>>j)&1)^parity(h.g[j]&x))<<j;}return x;
 };
 mt19937 gen(713);
 for(int j=0;j<300;j++){
    string a,b;
    for(int i=0;i<j%35;i++)a+=char(48+gen()%11);
    for(int i=0;i<j%31;i++)b+=char(48+gen()%11);
    Mat x=h.diff(matrix(a),matrix(b));reverse(b.begin(),b.end());
    for(int i=0;i<11;i++){
      int y=1<<i,v=0;
      for(int k=0;k<11;k++)v|=parity(h.row(x,k)&y)<<k;
      assert(v==(act(y,a+b)^(parity(y&1181)*1181)));
    }
    if(a.size()<=18){
      U y=0;for(char c:a)y=h.step(y,c-48);
      assert(h.lookup(y)<=int(a.size()));
      if(a.size()<=6){
        auto &P=h.paths(y,a.size());
        assert(any_of(P.begin(),P.end(),[&](auto z){return z.first==matrix(a)&&z.second<=int(a.size());}));
      }
    }
 }
 ifstream wfile("../20/trees.txt");string s,key,w;for(int i=0;i<3;i++)getline(wfile,s);
 istringstream row(s);for(int i=0;i<4;i++)row>>key;row>>w;
 assert(w.size()==169&&matrix(w)==h.R);
 string silent="09143861";
 string a=w.substr(0,87),b=w.substr(87);reverse(b.begin(),b.end());
 // Insert a known silent word after the target. Recover it in the join.
 b=silent+b;
 U left=0,right=1181;
 for(char c:a)left=h.step(left,c-48);
 for(char c:b)right=h.step(right,c-48);
 assert(left==right);
 reverse(silent.begin(),silent.end());
 Mat z=h.diff(matrix(a),matrix(b));
 assert(z==matrix(silent));
 cout<<"witness correction "<<h.E.at(z)<<endl;
 // No omitted letter can leave this transformation unchanged.
 for(int j=0;j<169;j++)assert(matrix(w.substr(0,j)+w.substr(j+1))!=h.R);
 cout<<"300 compositions, 169 deletions passed"<<endl;
}
