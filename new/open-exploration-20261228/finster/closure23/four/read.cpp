// Independent ledger consumer. Direct binomial half-split, one floor per result.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cstdlib>
using std::array;
using I=int64_t;
using Box=array<array<I,600>,7>;
constexpr int pascal[6][6]={{1},{1,1},{1,2,1},{1,3,3,1},{1,4,6,4,1},{1,5,10,10,5,1}};
constexpr int deg[5]={4,4,5,1,1};
std::ifstream tree;long long leaves=0,branches=0,both=0;I least=INT64_MAX;
int height=0;
void require(bool ok){if(!ok){std::cerr<<"invalid certificate\n";std::exit(3);}}
void visit(const Box &v,int dep){
 height=std::max(height,dep);
 int k=tree.get();require(dep<=90&&k>=0&&k<54);
 if(k>=5){
  ++leaves;
  int a=(k-5)/7,b=(k-5)%7,t=tree.get();
  require(t>=1&&t<256);
  if(a!=b)++both;
  for(int u=0;u<600;++u) {
   I L=t*v[a][u]+(256-t)*v[b][u];
   require(L>=0);least=std::min(least,L);
  }
  return;
 }
 ++branches;
 int s=1;for(int j=k+1;j<5;++j)s*=deg[j]+1;
 for(int bit=0;bit<2;++bit){
  Box next;
  for(int p=0;p<7;++p)for(int u=0;u<600;++u){
   int i=u/s%(deg[k]+1),e=bit?deg[k]-i:i,b=bit?u:u-i*s;
   I r=0;
   for(int q=0;q<=e;++q)r+=pascal[e][q]*v[p][b+q*s];
   I den=I(1)<<e;
   next[p][u]=r>=0?r/den:-((-r+den-1)/den);
  }
  visit(next,dep+1);
 }
}
int main(int argc,char **argv){
 require(argc==2);
 tree.open(argv[1],std::ios::binary);
 Box v;
 for(auto& a:v)for(I& d:a){require(bool(std::cin>>d));require(d<(I(1)<<50)&&d>-(I(1)<<50));}
 visit(v,0);
 require(tree.get()==EOF&&tree.eof()&&!tree.bad()&&leaves==1+branches);
 std::cout<<"accepted "<<leaves<<" mixed "<<both<<" depth "<<height<<" least scaled "<<least<<"\n";
}
