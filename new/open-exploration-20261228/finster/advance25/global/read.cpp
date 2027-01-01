#include <fstream>
// Deterministic proof checker. Replays every terminal shape box without
// trusting the search order, exclusion choices or claimed margins.
#define main discover_main
#include "run.cpp"
#undef main
struct Checker {
 const vector<unsigned char>& data;
 size_t pc=0;
 long n=0,skip=0,near=0,calls=0;
 double worst=-1;
 void parse(Box*z,Taylor&t,int d=0,int rebuild=1){
  assert(pc<data.size() && d<=90);
  int k=data[pc++];
  if(k==6||k==7){
   Region r;bool inside=r.x.set(z[0])&&r.y.set(z[1]);
   if(k==6){assert(!inside);skip++;}
   else{assert(inside&&r.x.local()&&r.y.local());near++;}
   return;
  }
  if(k==9){assert(!rebuild);parse(z,t,d,1);return;}
  if(rebuild){
   for(int i=0;i<2;i++)for(auto u:z[i].z){
    I sum=I(u.l())+I(u.h);
    assert(sum.l()==sum.h);
   }
   t.make(z[0],z[1]);
  }
  if(k<6){
   I &x=z[k/3].z[k%3],old=x;
   I mid=(I(x.l())+I(x.h))*.5;
   assert(x.h+x.n>=0x1p-46&&mid.l()==mid.h&&x.l()<mid.l()&&mid.h<x.h);
   Taylor c;
   for(int s:{-1,1}){
    x=s==-1?I(old.l(),mid.h):I(mid.h,old.h);
    c.child(t,k,s);
    parse(z,c,d+1,0);
   }
   x=old;
   return;
  }
  Region r;
  assert(k>=16 && k<=51 && r.x.set(z[0])&&r.y.set(z[1]));
  r.setup(t,z);
  Trial a;
  int s=-1;
  assert(a.run(r,s)&&-a.worst>=ldexp(1.,16-k));
  n++;worst=max(worst,a.worst);calls+=a.calls;
 }
};
int main(int argc,char**argv){
 assert(argc==5);vector<bool> need(269745);{ifstream f(argv[4]);int i;while(f>>i){assert(i>=0&&i<269745&&!need[i]);need[i]=true;}assert(f.eof()&&count(need.begin(),need.end(),true)==5671);}
 readmat(argv[1]);prepare();
 assert(fesetround(FE_UPWARD)==0);
 vector<Box> grid;
 for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=-7;k<10;k++){
  Box p{{I(i/16.,(i+1)/16.),I(j/32.,(j+1)/32.),I(k/16.,(k+1)/16.)}};
  if(intersects(p))grid.push_back(trim(p));
 }
 assert(grid.size()==734);
 FILE*in=fopen(argv[2],"rb");FILE*table=fopen(argv[3],"r");assert(in&&table);
 vector<vector<unsigned char>> ledger;
 vector<pair<int,int>> pairs;
 vector<int> modes;vector<double> margins;
 for(int i=0;i<734;i++)for(int j=i;j<734;j++){
  uint32_t h[2];
  assert(fread(h,4,2,in)==2 && h[0]==ledger.size() && h[1]<=10000000);
  ledger.emplace_back(h[1]);
  assert((h[1]==0)==(h[0]==8742||h[0]==8743||h[0]==9464||!need[h[0]]));assert(fread(ledger.back().data(),1,h[1],in)==h[1]);
  int k,m;double r;
  assert(fscanf(table,"%d%d%la",&k,&m,&r)==3 && k==(int)h[0] && (m==92||m==112) && r>=eps);
  modes.push_back(m);margins.push_back(r);pairs.emplace_back(i,j);
 }
 int e;assert(fgetc(in)==EOF&&!ferror(in)&&fscanf(table,"%d",&e)==EOF);
 fclose(in);fclose(table);
 assert(ledger.size()==269745);
 vector<int> order(ledger.size());
 for(int i=0;i<(int)order.size();i++)order[i]=i;
 sort(order.begin(),order.end(),[&](int a,int b){return ledger[a].size()>ledger[b].size();});
 long n=0,a=0,b=0,c=0;double w=-1;
 #pragma omp parallel for schedule(dynamic,1) reduction(+:n,a,b,c) reduction(max:w)
 for(int u=0;u<(int)order.size();u++){
  int i=order[u]; if(ledger[i].empty())continue;
  assert(fesetround(FE_UPWARD)==0&&(_mm_getcsr()&0xe040)==0x4000);
  feclearexcept(FE_ALL_EXCEPT);
  stage=modes[i]/10;retry=modes[i]%10>0;tight=modes[i]%10>1;
  Checker q{ledger[i]};
  Box z[]={grid[pairs[i].first],grid[pairs[i].second]};
  Taylor t;
  q.parse(z,t);
  assert(q.pc==ledger[i].size()&&-q.worst==margins[i]);
  assert(!fetestexcept(FE_INVALID|FE_OVERFLOW|FE_DIVBYZERO|FE_UNDERFLOW));
  n+=q.n;a+=q.skip;b+=q.near;w=max(w,q.worst);c+=q.calls;
 }
 int gaps=0;for(auto &x:ledger)if(x.empty())gaps++;
 printf("Full trees %d, unchanged or separately tested %d.",269745-gaps,gaps);
 printf(" Accepted %ld, excluded %ld, delegated %ld. Slab calls at accepted leaves %ld. Least %a\n",n,a,b,c,-w);
 return gaps==264077?0:1;
}
