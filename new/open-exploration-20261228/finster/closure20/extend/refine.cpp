// Refine only terminal boxes below the new dyadic floor.
// Tags inherit left-to-right preorder in the original 1/8 ledger.
#define main previous_main
#include "run.cpp"
#undef main
struct Need{Box z[2];int group,pos,tag;};
vector<Need> need;
long long hist[52]={};
void walk(int id,Box*z,vector<unsigned char>&t,size_t& pc,int depth){
 assert(pc<t.size() && depth<=90);
 int k=t[pc++];assert(k<=51);
 if(k<6){
  I& u=z[k/3].z[k%3]; I old=u;
  I mid=(I(u.l())+I(u.h))*.5;
  assert(mid.l()==mid.h&&u.l()<mid.l()&&mid.h<u.h);
  u=I(old.l(),mid.h);walk(id,z,t,pc,depth+1);
  u=I(mid.h,old.h);walk(id,z,t,pc,depth+1);
  u=old;
 }else if(k==9)walk(id,z,t,pc,depth);
 else if(k==6||k==7)++hist[k];
 else{
   assert(k>=16);
   ++hist[k];
   if(ldexp(1.,16-k)<eps)need.push_back({{z[0],z[1]},id,(int)pc-1,k});
 }
}
int main(int argc,char**argv){
 assert(argc==4);
 readmat(argv[1]);prepare();assert(fesetround(FE_UPWARD)==0);
 vector<Box> grid;
 for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=-7;k<10;k++){
  Box p{{I(i/16.,(i+1)/16.),I(j/32.,(j+1)/32.),I(k/16.,(k+1)/16.)}};
  if(intersects(p))grid.push_back(trim(p));
 }
 assert(grid.size()==734);
 FILE*in=fopen(argv[2],"rb");assert(in);
 int id=0;
 for(int i=0;i<734;i++)for(int j=i;j<734;j++){
  uint32_t h[2];
  assert(fread(h,4,2,in)==2 && h[0]==(unsigned)id && h[1]>0 && h[1]<=10000000);
  vector<unsigned char> tree(h[1]);
  assert(fread(tree.data(),1,h[1],in)==h[1]);
  size_t pc=0;Box z[]={grid[i],grid[j]};walk(id++,z,tree,pc,0);assert(pc==tree.size());
 }
 assert(fgetc(in)==EOF&&!ferror(in));fclose(in);
 printf("roots %d new floor %a to refine %zu\n",id,eps,need.size());fflush(stdout);
 int n=need.size(),bad=0;
 vector<Job> out(n);
 #pragma omp parallel for schedule(dynamic,2) reduction(+:bad)
 for(int j=0;j<n;j++){
   assert(fesetround(FE_UPWARD)==0&&(_mm_getcsr()&0xe040)==0x4000);
   feclearexcept(FE_ALL_EXCEPT);
   retry=true;tight=true;
   auto& a=out[j];a.limit=40000;
   Box z[]={need[j].z[0],need[j].z[1]};Taylor t;
   if(!a.visit(z,t,0,-1,1)){bad++;a.tree.clear();}
   assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
 }
 FILE*f=fopen(argv[3],"wb");assert(f);long accepted=0,depth=0;
 for(int i=0;i<n;i++){
  auto& a=out[i];unsigned h[3]={(unsigned)need[i].group,(unsigned)need[i].pos,(unsigned)a.tree.size()};
  assert(fwrite(h,4,3,f)==3);
  if(h[2])assert(fwrite(a.tree.data(),1,h[2],f)==h[2]);
  accepted+=a.leaves;depth=max(depth,(long)a.md);
 }
 assert(fclose(f)==0);
 for(int i=16;i<=51;i++)printf("%d %lld\n",i-16,hist[i]);
 printf("bad %d accepted %ld max depth %ld\n",bad,accepted,depth);
 return bad?1:0;
}
