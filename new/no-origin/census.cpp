// Exact quotient by all vertex permutations. Each output row is a representative,
// orbit cardinality, then destination IDs for hot ordered pairs in lexical order.
#include <iostream>
#include <vector>
#include <cassert>
#include <cstdint>
using namespace std;
int n,rule[8],v[8],incoming[8],id;
unsigned edge[8][8],rep,orbit;
vector<uint16_t> owner;
void mark(int k,int freeSet,unsigned h){
 if(!freeSet){
  if(!owner[h]){owner[h]=id; ++orbit;}
  else assert(owner[h]==id);
  return;
 }
 for(int left=freeSet;left;left&=left-1){
  int a=__builtin_ctz(left);v[k]=a;unsigned u=h;
  for(int m=incoming[k];m;m&=m-1)u|=edge[a][v[__builtin_ctz(m)]];
  mark(k+1,freeSet^(1<<a),u);
 }
}
int main(){
 for(int &r:rule){cin>>r;assert(cin);}
 for(n=1;n<=8;++n){
  int t=0;
  for(int i=0;i<n;i++)for(int j=0;j<i;j++)edge[i][j]=edge[j][i]=1u<<t++;
  unsigned limit=1u<<t;
  owner.assign(limit,0);vector<pair<unsigned,unsigned>> shapes;
  id=0;
  for(rep=0;rep<limit;rep++)if(!owner[rep]){
   ++id;assert(id<=65535);orbit=0;
   for(int i=0;i<n;i++){
    incoming[i]=0;
    for(int j=0;j<i;j++)if(rep&edge[i][j])incoming[i]|=1<<j;
   }
   mark(0,(1<<n)-1,0);
   shapes.push_back({rep,orbit});
  }
  cerr<<"ports "<<n<<" shapes "<<id<<'\n';
  for(auto [g,mass]:shapes){
   cout<<n<<" "<<g<<" "<<mass;
   for(int a=0;a<n;a++)for(int j=0;j<n;j++)if(g&edge[a][j]){
    unsigned h=g;
    for(int k=0;k<n;k++)if(k!=j && k!=a){
     int b=!!(g&edge[j][k]), c=!!(g&edge[a][k]);
     if(rule[b+2*c+4]!=b)h^=edge[j][k];
    }
    assert(owner[h]);cout<<" "<<owner[h]-1;
   }
   cout<<'\n';
  }
 }
}
