#include "parser.h"
int main(int argc,char**argv){
 assert(argc==3);
 readmat(argv[1]);prepare();
 assert(fesetround(FE_UPWARD)==0);
 vector<Box> grid;
 for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=-7;k<10;k++){
  Box p{{I(i/16.,(i+1)/16.),I(j/32.,(j+1)/32.),I(k/16.,(k+1)/16.)}};
  if(intersects(p))grid.push_back(trim(p));
 }
 assert(grid.size()==734);
 ifstream f(argv[2],ios::binary);assert(f);
 stage=12;tight=retry=true;
 long n=0;
 for(int i=12;i<=13;i++)for(int j=i;j<=13;j++){
  uint32_t a[2];
  assert(f.read((char*)a,8) && a[0]==uint32_t(i*734-i*(i-1)/2+j-i) && a[1]<=10000);
  vector<unsigned char> b(a[1]);assert(f.read((char*)b.data(),a[1]));
  assert((_mm_getcsr()&0xe040)==0x4000);feclearexcept(FE_ALL_EXCEPT);
  Checker q{b};Taylor t;Box z[]={grid[i],grid[j]};
  q.parse(z,t);
  assert(q.pc==b.size() && -q.worst>=eps);
  assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
  n+=q.n;
  printf("%d %d %u tags %zu accepted %ld excluded %ld local %ld calls %ld margin %a\n",i,j,a[0],b.size(),q.n,q.skip,q.near,q.calls,-q.worst);
 }
 assert(f.peek()==EOF&&!f.bad()&&n==305);
}
