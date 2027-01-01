// Bound the price derivative on each charged edge using a joint Taylor range.
#define main old_main
#include "run.cpp"
#undef main
int main(int argc,char**argv){
 assert(argc==2);
 readmat(argv[1]);prepare();
 assert(fesetround(FE_UPWARD)==0 && (_mm_getcsr()&0xe040)==0x4000);
 feclearexcept(FE_ALL_EXCEPT);
 vector<Box> grid;
 for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=-7;k<10;k++){
  Box p{{I(i/16.,(i+1)/16.),I(j/32.,(j+1)/32.),I(k/16.,(k+1)/16.)}};
  if(intersects(p))grid.push_back(trim(p));
 }
 assert(grid.size()==734);
 int id=0,edge=-1;
 assert(scanf("%d",&edge)==1);
 puts("id,left,right,penalty_x_2pow32");
 for(int i=0;i<734;i++)for(int j=i;j<734;j++,id++){
  if(id!=edge)continue;
  Taylor t;Box z[]={grid[i],grid[j]};
  t.make(z[0],z[1]);Region r;
  assert(r.x.set(z[0])&&r.y.set(z[1]));
  r.setup(t,z);
  auto A=r.a;
  double s=r.H.h;
  // s_21=e1 e2-e3 is the sum of distinct x_i^2 x_j terms and 2 e3.
  double v=(A[0].val.ab()+A[1].val.ab()+A[2].val.ab())*s*s*s
      +(A[3].val.ab()+A[4].val.ab()+0x1.47ae147ae147cp-8)*s*s
      +A[5].val.ab()+A[6].val.h+A[7].val.ab()*r.x.e.h*r.y.e.h;
  double pay=ceil(max(v,0.)*0x1p32);
  assert(isfinite(pay)&&pay<0x1p53);
  printf("%d,%d,%d,%lld\n",id,i,j,(long long)pay);
  int k=scanf("%d",&edge);
  if(k==EOF)edge=-1;else assert(k==1&&edge>id);
 }
 assert(edge==-1&&!ferror(stdin));
 assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
}
