#include "bound.h"
struct Job{
 long cells=0,slabs=0,tabs=0,leaves=0;
 int md=0;
 long limit;
 double worst=-1;
 vector<unsigned char> tree;
 bool visit(Box*z,Taylor&t,int depth,int since,int sgn){
  if(++cells>limit||depth>90)return false;
  md=max(md,depth);
  Region r;
  if(!r.x.set(z[0])||!r.y.set(z[1])){tree.push_back(6);return true;}
  if(r.x.local()&&r.y.local()){tree.push_back(7);return true;}
  if(since<0){
   for(int k=0;k<2;k++)for(auto u:z[k].z){
    auto b=I(u.h)+I(u.l());
    assert(b.l()==b.h);
   }
   t.make(z[0],z[1]);tabs++;since=0;}
  r.setup(t,z);
  Trial a;
  bool ok=a.run(r,sgn);slabs+=a.calls;
  if(ok){
   leaves++;worst=max(worst,a.worst);
   assert(a.worst<=-eps&&a.worst>=-1);tree.push_back(16-ilogb(-a.worst));return true;
  }
  if(since>=6&&r.maxerr>(tight?0.000000001:0.000001)){
   tree.push_back(9);return visit(z,t,depth,-1,sgn);
  }
  int cut=0;double best=-1;
  for(int i=0;i<6;i++){
   double h=z[i/3].r(i%3)*(i%3==1?2:1);
   double val=a.score[i]+.18*h*h;
   if(val>best){best=val;cut=i;}
  }
  tree.push_back(cut);
  auto &q=z[cut/3].z[cut%3];
  I old=q;
  if(q.h+q.n<0x1p-46)return false;
  double m=(q.h-q.n)*.5;
  if(!(m>q.l()&&m<q.h&&m-q.l()==q.h-m))return false;
  Taylor child;
  for(int d:{-1,1}){
   q=d<0?I(old.l(),m):I(m,old.h);
   child.child(t,cut,d);
   if(!visit(z,child,depth+1,since+1,sgn))return false;
  }
  q=old;return true;
 }
};
bool intersects(const Box&p){
 double d=clamp(0.,p.z[2].l(),p.z[2].h);
 double w=clamp(d,p.z[0].l(),p.z[0].h);
 double x=.5*(1-w*w)-d*d+w*d-2*p.z[1].l();
 return 3*d*d<=1&&x>=0&&x*x>=d*d*(1-2*d*d);
}
Box trim(Box p){
 for(int l=0;l<3;l++){
  I old=p.z[l];double step=(old.h+old.n)/32;
  int a=0,b=32;
  for(;a<31;a++){
    p.z[l]=I(old.l(),old.l()+(a+1)*step);
    if(intersects(p))break;
  }
  for(;b>a+1;b--){
    p.z[l]=I(old.l()+(b-1)*step,old.h);
    if(intersects(p))break;
  }
  p.z[l]=I(old.l()+a*step,old.l()+b*step);
 }
 assert(intersects(p));return p;
}
int main(int argc,char**argv){
 assert(argc>=5);
 readmat(argv[1]);prepare();
 fesetround(FE_UPWARD);
 vector<Box> boxes;
 for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=-7;k<10;k++){
  Box p{{I(i/16.,(i+1)/16.),I(j/32.,(j+1)/32.),I(k/16.,(k+1)/16.)}};
  double d=clamp(0.,p.z[2].l(),p.z[2].h);
  double w=clamp(d,p.z[0].l(),p.z[0].h);
  double x=.5*(1-w*w)-d*d+w*d-j/16.;
  if(3*d*d<=1&&x>=0&&x*x>=d*d*(1-2*d*d))boxes.push_back(trim(p));
 }
 assert(boxes.size()==734);
 vector<pair<int,int>> ls;
 for(int i=0;i<734;i++)for(int j=i;j<734;j++)ls.push_back({i,j});
 int from=atoi(argv[2]),step=atoi(argv[3]),fail=0;
 vector<int> ids;
 if(step==0){int i;while(scanf("%d",&i)==1){assert(0<=i&&i<(int)ls.size());ids.push_back(i);}}
 else {assert(step>0&&from>=0);for(int i=from;i<(int)ls.size();i+=step)ids.push_back(i);}
 int count=ids.size();
 FILE*out=argc>5?fopen(argv[5],"wb"):nullptr;
 if(argc>5)assert(out);
 assert(count>0);

 auto start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:fail)
 for(int q=0;q<count;q++){
  int id=ids[q]; stage=argc>6?atoi(argv[6]):6;
  if(id<0||id>=(int)ls.size())continue;
  retry=step==0&&from>=0;tight=retry&&from>0;
  assert(fesetround(FE_UPWARD)==0&&fegetround()==FE_UPWARD&&(_mm_getcsr()&0xe040)==0x4000);feclearexcept(FE_ALL_EXCEPT);
  auto [i,j]=ls[id];
  Box z[]={boxes[i],boxes[j]};
  Taylor t;Job job;job.limit=atol(argv[4]);
  bool ok=job.visit(z,t,0,-1,1);
  assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
  if(!ok)fail++;
  #pragma omp critical
  {
   if(ok&&out){
    uint32_t header[]={(uint32_t)id,(uint32_t)job.tree.size()};
    assert(fwrite(header,4,2,out)==2&&fwrite(job.tree.data(),1,job.tree.size(),out)==job.tree.size());
   }
   printf("%d %d %d %d %ld %ld %ld %d %ld %a",id,i,j,ok,job.cells,job.slabs,job.tabs,job.md,job.leaves,-job.worst);
   if(!ok)for(auto&b:z)for(auto&r:b.z)printf(" %.8g:%.8g",r.l(),r.h);
   puts("");fflush(stdout);
  }
 }
 fprintf(stderr,"%d failed %.2f s\n",fail,omp_get_wtime()-start);
 if(out)assert(!fclose(out));
 return fail!=0;
}
