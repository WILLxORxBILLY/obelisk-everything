// Probe the production SIMD implementation, returning hex endpoints only.
#define WITNESS
#include "../proof/bound.h" // includes core.h
void emit(I x){printf(" %a %a",x.l(),x.h);}
int main(int argc,char**argv){
 assert(argc==2);
 readmat(argv[1]);prepare();assert(fesetround(FE_UPWARD)==0);
 int mode;
 while(scanf("%d",&mode)==1){
  Box z[2];for(auto&b:z)for(auto&q:b.z){
    double a,h;assert(scanf("%la%la",&a,&h)==2);q=I(a,h);
  }
  char path[256];assert(scanf("%250s",path)==1);
  Taylor t;
  for(char*op=path;*op;op++){
    if(*op=='*'){t.make(z[0],z[1]);continue;}
    int i=(*op-'A')/2,d=(*op-'A')%2?1:-1;
    auto&q=z[i/3].z[i%3];double m=z[i/3].c(i%3);
    q=d==1?I(m,q.h):I(q.l(),m);
    Taylor child;child.child(t,i,d);t=child;
  }
  Region r;
  assert(r.x.set(z[0])&&r.y.set(z[1]));r.setup(t,z);
  ev.value=-1;
  retry=mode>=2;tight=mode==3;
  int sgn=1;Trial a;
  bool ok=a.run(r,sgn);printf("%d %a",ok,-a.worst);
  assert(ok&&a.worst==ev.value);
  printf(" %a %a %a %a %d %a",ev.a,ev.b,ev.eta,ev.sign,ev.mode,ev.cur);
  for(int i=0;i<16;i++)for(int j=0;j<8;j++)printf(" %a",ev.x[i][j]);
  if(mode){
    for(int k=0;k<8;k++){
      printf(" %a",t.err[k]);emit(r.a[k].val);
      for(int i=0;i<6;i++){emit(lane(r.a[k].g,i));emit(lane(r.a[k].h,i));}
      for(int i=0;i<84;i++)emit(lane(t.c[i],k));
      for(auto& u:r.u){
        W p[8]={u.a,u.b,u.c,u.d,u.e,u.f,u.g,u.r};
        for(int j=0;j<8;j++)emit(lane(p[k],j));
      }
    }
  }
  assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
  puts("");fflush(stdout);
 }
}
