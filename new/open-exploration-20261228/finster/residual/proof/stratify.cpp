// Independent partition on the largest diagonal task. Its tree is compatible
// with the same replay checker. Produce one subtree per dyadic sector.
#define main search_main
#include "run.cpp"
#undef main
int main(int argc,char**argv){
 assert(argc==3);
 readmat(argv[1]);prepare();assert(fesetround(FE_UPWARD)==0);
 Box p=trim(Box{{I(11./16,12./16),I(3./32,4./32),I(0,1./16)}});
 FILE*f=fopen(argv[2],"wb");assert(f);
 int fail=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(+:fail)
 for(int q=0;q<512;q++){
  int id=511-q;
  assert(fesetround(FE_UPWARD)==0&&(_mm_getcsr()&0xe040)==0x4000);
  retry=tight=true;
  feclearexcept(FE_ALL_EXCEPT);
  Box z[]={p,p};
  for(int k=0;k<9;k++){
   I&u=z[(k%6)/3].z[k%3];
   double mid=(u.h-u.n)*.5;
   u=(id>>(8-k))&1?I(mid,u.h):I(u.l(),mid);
  }
  Taylor t; Job job;job.limit=2000000;
  bool ok=job.visit(z,t,0,-1,1);
  assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
  if(!ok)fail++;
  #pragma omp critical
  {
   if(ok){
    uint32_t header[]={(uint32_t)id,(uint32_t)job.tree.size()};
    assert(fwrite(header,4,2,f)==2&&fwrite(job.tree.data(),1,job.tree.size(),f)==job.tree.size());
   }
   printf("%d %d %ld %ld %ld %d %ld %a\n",id,ok,job.cells,job.slabs,job.tabs,job.md,job.leaves,-job.worst);
   fflush(stdout);
  }
 }
 assert(!fclose(f));return fail!=0;
}
