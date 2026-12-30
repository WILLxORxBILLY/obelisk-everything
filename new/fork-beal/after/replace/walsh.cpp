// Count all 4^M seeds by grouping each pair as 00, 11 or {01,10}.
// No Monte Carlo and no assumptions of independent Walsh scores.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cassert>
using namespace std;
using Row=array<int,16>;
uint64_t hist[17][17], wins[16];
int M;
void visit(int n,Row& v,uint64_t mult){
  if(n<M) {
    for(int i=-2;i<=2;i+=2){
      v[n]=i;
      visit(n+1,v,i ? mult : mult*2);
    }
    return;
  }
  Row a=v;
  for(int h=1;h<M;h*=2)for(int j=0;j<M;j+=2*h) for(int i=0;i<h;i++){
    int u=a[j+i],w=a[j+i+h];a[j+i]=u+w;a[j+i+h]=u-w;
  }
  int best=0,next=-100;
  for(int j=1;j<M;j++){
    if(a[j]>a[best]){next=a[best];best=j;}
    else next=max(next,a[j]);
  }
  int d=a[best]-next;
  assert(0<=d&&d<=4*M&&d%4==0);
  hist[M][d/4]+=mult;
  if(d>0)wins[best]+=mult;
}
int main(){
  for(M=4;M<=16;M*=2){
    Row v{};fill(wins,wins+16,0);
    visit(0,v,1);
    uint64_t cnt=0;
    printf("%d",M);
    for(int d=0;d<=M;d++){
      printf(" %llu",(unsigned long long)hist[M][d]);cnt+=hist[M][d];
    }
    assert(cnt==(uint64_t(1)<<(2*M)));
    for(int i=0;i<M;i++)assert(wins[i]*M+hist[M][0]==cnt);
    puts("");
  }
}
