// Lower dyadic Bernstein coefficients. Every averaging step rounds down.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cstdlib>
using I=int64_t; constexpr int n=600,d=7,sz[]={5,5,6,2,2},st[]={120,24,4,2,1};
struct Box { I f[d][n]; };
int axis[]={2,0,1,2,3,4,2,0,1,2,0,1,3,4};
long long count=0,hist[d][d]={},nodes=0;int maxdep=0;
std::ofstream ledger;
int combo(const I* a,const I* b){
  int lo=1,hi=255;
  for(int i=0;i<n;i++){
   if(b[i]<0) {
    if(a[i]<=0)return 0;
    if(hi*a[i]+(256-hi)*b[i]<0)return 0;
    if(lo*a[i]+(256-lo)*b[i]<0)lo=1+int((-256*b[i]-1)/(a[i]-b[i]));
   }else if(a[i]<0){
    if(lo*a[i]+(256-lo)*b[i]<0)return 0;
    if(hi*a[i]+(256-hi)*b[i]<0)hi=int(256*b[i]/(b[i]-a[i]));
   }
  }
  return lo;
}
void accept(int j,int k,int t){
 ++count;++hist[j][k];ledger.put(5+j*d+k);ledger.put(t);
}
static int path[100];void visit(const Box &x,int dep){
 ++nodes;maxdep=std::max(maxdep,dep);
 int low[d];
 for(int i=0;i<d;i++){
  int j=0;
  while(j<n&&x.f[i][j]>=0)j++;
  if(j==n)return accept(i,i,1);
  low[i]=j;
 }
 for(int i=0;i<d;i++)for(int j=0;j<i;j++){
  if(x.f[j][low[i]]<=0||x.f[i][low[j]]<=0)continue;
  int t=combo(x.f[i],x.f[j]);if(t)return accept(i,j,t);
 }
 if(dep>=90||nodes>10000000){std::cerr<<"unproved at depth "<<dep<<" nodes "<<nodes<<"\n";for(int i=0;i<dep;i++)std::cerr<<path[i];std::cerr<<"\n";std::exit(2);}
 int k=axis[dep%14],s=st[k],p=sz[k];
 ledger.put(k);
 Box l,h;
 for(int i=0;i<d;i++)for(int r=0;r<n;r+=p*s)for(int b=r;b<r+s;b++) {
   I a[6];
   for(int j=0;j<p;++j)a[j]=x.f[i][b+s*j];
   for(int z=0;z<p;++z){
      l.f[i][b+s*z]=a[0];h.f[i][b+s*(p-z-1)]=a[p-z-1];
      for(int j=0;j<p-z-1;++j)a[j]=(a[j]+a[j+1])>>1;
   }
 }
 path[dep]=0;visit(l,dep+1);path[dep]=1;visit(h,dep+1);
}
int main(int argc,char**argv){
 if(argc!=2)return 3;
 ledger.open(argv[1],std::ios::binary);
 Box x;
 for(auto&a:x.f)for(I&v:a)if(!(std::cin>>v)||v>=(I(1)<<50)||v<=-(I(1)<<50))return 3;
 visit(x,0);ledger.close();if(!ledger)return 4;
 std::cout<<"visited "<<nodes<<" accepted "<<count<<" maximum depth "<<maxdep<<"\n";
 for(int i=0;i<d;i++)for(int j=0;j<=i;j++)if(hist[i][j])std::cout<<i<<" "<<j<<" "<<hist[i][j]<<"\n";
}
