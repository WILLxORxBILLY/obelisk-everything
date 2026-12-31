#ifdef __FAST_MATH__
#error Unsafe floating point options
#endif
#ifdef NDEBUG
#error Assertions required
#endif
// All endpoints stored as (minus lower, upper), in upward rounding.
#include <immintrin.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cfenv>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <vector>
#include <omp.h>
using namespace std;
struct I{
 double n,h;
 I()=default;
 I(double x):n(-x),h(x){}
 I(double x,double y):n(-x),h(y){}
 double l()const{return -n;}
 double ab()const{return max(n,h);}
};
I operator-(I a){return I(-a.h,a.n);}
I operator+(I a,I b){return I(-(a.n+b.n),a.h+b.h);}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){return I(-max({-a.h*b.h,a.n*b.h,a.h*b.n,-a.n*b.n}),max({a.h*b.h,-a.n*b.h,-a.h*b.n,a.n*b.n}));}
I operator*(I a,double b){if(b<0)return (-a)*(-b);return I(-(a.n*b),a.h*b);}
I operator*(double a,I b){return b*a;}
I sq(I a){return I(a.l()>0?-(-a.l()*a.l()):a.h<0?-(-a.h*a.h):0,a.ab()*a.ab());}
double dn(double x){return _mm_cvtsd_f64(_mm_sqrt_round_sd(_mm_setzero_pd(),_mm_set_sd(x),_MM_FROUND_TO_NEG_INF|_MM_FROUND_NO_EXC));}
I rt(I a){return I(dn(max(0.,a.l())),sqrt(max(0.,a.h)));}
I pos(I a){return I(max(0.,a.l()),max(0.,a.h));}
I sym(double x){return I(-x,x);}
using V=__m512d;
V v(double x){return _mm512_set1_pd(x);}
V vmax(V a,V b){return _mm512_max_pd(a,b);}
V va(V a){return _mm512_abs_pd(a);}
double big(V a){return _mm512_reduce_max_pd(a);}
V sw(V a){return _mm512_permute_pd(a,85);}
V fma8(V a,V b,V c){return _mm512_fmadd_pd(a,b,c);}
constexpr int N=112;
struct Box{
 I z[3];
 double c(int k)const{return (z[k].h-z[k].n)*.5;}
 double r(int k)const{return (z[k].h+z[k].n)*.5;}
};
struct Mono{int p[3],deg;};
struct Op{int i,j,k;};
struct Mat{
 int n;
 Mono x[N];
 vector<Op> shift;
 alignas(64) I a[N][N];
 void read(FILE*f){
  assert(fscanf(f,"%d",&n)==1 && n<=N);
  for(int i=0;i<n;i++){
   int *p=x[i].p;
   assert(fscanf(f,"%d%d%d",p,p+1,p+2)==3);
   x[i].deg=p[0]+p[1]+p[2];
   assert(x[i].deg<=9 && (i==0||x[i-1].deg<=x[i].deg));
  }
  for(int k=0;k<3;k++)for(int t=0;t<12;t++)
    for(int j=n-1;j>=0;j--)if(x[j].p[k]>t){
     int i=0;for(;i<j;i++){
      bool match=true;
      for(int d=0;d<3;d++)match&=(x[i].p[d]+(k==d)==x[j].p[d]);
      if(match)break;
     }
     assert(i<j);
     shift.push_back({i,j,k});
    }
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)assert(fscanf(f,"%la%la",&a[i][j].n,&a[i][j].h)==2);
 }
 void move(const I src[][N], I dst[][N],const Box& b)const{
  for(int i=0;i<n;i++)memcpy(dst[i],src[i],((n+3)&-4)*sizeof(I));
  for(auto [i,j,k]:shift){
   double c=b.c(k);
   V a=v(abs(c));
   for(int t=0;t<n;t+=4){
    V x=_mm512_load_pd(&dst[j][t]);
    V y=_mm512_load_pd(&dst[i][t]);
    _mm512_store_pd(&dst[i][t],fma8(c<0?sw(x):x,a,y));
   }
  }
  for(int i=1;i<n;i++){
   double q=1;
   for(int k=0;k<3;k++)for(int j=0;j<x[i].p[k];j++)q*=b.r(k);
   for(int t=0;t<n;t+=4)_mm512_store_pd(&dst[i][t],v(q)*_mm512_load_pd(&dst[i][t]));
  }
 }
} mat[8];
void readmat(char *p){
 FILE*f=fopen(p,"r");assert(f);
 for(auto& m:mat)m.read(f);
 fclose(f);
}
// Normalized Taylor coefficients up to degree three, eight kernels SIMD.
struct Pack{V n,h;};
Pack operator+(Pack a,Pack b){return {a.n+b.n,a.h+b.h};}
Pack operator-(Pack a){return {a.h,a.n};}
Pack operator-(Pack a,Pack b){return a+-b;}
Pack operator*(Pack a,double x){if(x<0)return (-a)*(-x);return {a.n*v(x),a.h*v(x)};}
V mag(Pack a){return vmax(a.n,a.h);}
Pack exact(double a){return {v(-a),v(a)};}
int idx[1<<12],parity[84],deg[84],expo[84][6],nn;
int id(int i){return 1<<(2*i);}
vector<pair<int,int>> shift3[6];
void prepare(){
 for(int d=0;d<=3;d++)for(int i=0;i<4096;i++){
  int s=0;for(int j=0;j<6;j++)s+=((i>>(2*j))&3);
  if(s!=d)continue;
  int t=nn++;idx[i]=t;deg[t]=s;
  for(int j=0;j<6;j++){
   int a=expo[t][j]=(i>>(2*j))&3;
   parity[t]|=(a%2)<<j;
  }
 }
 assert(nn==84);
 for(int j=0;j<6;j++)for(int t=0;t<3;t++)for(int i=4095;i>=0;i--)
  if(idx[i]&&expo[idx[i]][j]>t)shift3[j].push_back({idx[i-id(j)],idx[i]});
}
struct Taylor{
 Pack c[84];
 V err;
 void make(const Box& a,const Box& b){
  memset(this,0,sizeof(*this));
  alignas(64) static thread_local I h[N][N],tr[N][N],z[N][N];
  for(int k=0;k<8;k++){
   auto& M=mat[k];
   M.move(M.a,h,a);
   for(int i=0;i<M.n;i++)for(int j=0;j<M.n;j++)tr[i][j]=h[j][i];
   M.move(tr,z,b);
   V sum=v(0);
   for(int i=0;i<M.n;i++){
    int j=0;
    for(;j<M.n && M.x[i].deg+M.x[j].deg<=3;j++){
     int u=0;
     for(int l=0;l<3;l++)u+=id(l)*M.x[j].p[l]+id(l+3)*M.x[i].p[l];
     c[idx[u]].n[k]=z[i][j].n;
     c[idx[u]].h[k]=z[i][j].h;
    }
    double e=0;
    for(;j<M.n&&j%4;j++)e+=z[i][j].ab();
    for(;j+3<M.n;j+=4){
     V f=_mm512_load_pd(&z[i][j]);
     sum+=vmax(f,sw(f));
    }
    for(;j<M.n;j++)e+=z[i][j].ab();
    err[k]+=e;
   }
   for(int j=0;j<8;j+=2)err[k]+=sum[j];
  }
 }
 void child(const Taylor&p,int dim,int dir){
  *this=p;
  for(auto [i,j]:shift3[dim])c[i]=c[i]+c[j]*(dir*.5);
  for(int i=1;i<84;i++)c[i]=c[i]*((double)1/(1<<expo[i][dim]));
 }
};
// Vector intervals over corner or derivative lanes.
using W=Pack;
W line(V x){return {-x,x};}
W spread(I x){return {v(x.n),v(x.h)};}
I lane(W x,int k){return I(-x.n[k],x.h[k]);}
W operator*(W a,W b){
 return {vmax(vmax(-a.h*b.h,a.n*b.h),vmax(a.h*b.n,-a.n*b.n)),
         vmax(vmax(a.h*b.h,-a.n*b.h),vmax(-a.h*b.n,a.n*b.n))};
}
W operator*(W a,I b){return a*spread(b);}
W operator*(I b,W a){return a*b;}
W operator+(W a,I b){return a+spread(b);}
W operator-(I b,W a){return spread(b)-a;}
W operator-(W a,I b){return a-spread(b);}
V divup(V a,V b){return _mm512_div_pd(a,b);}
V vp(V a){return vmax(v(0),a);}
V root(V a){return _mm512_sqrt_pd(vp(a));}
V rootdown(V a){return _mm512_sqrt_round_pd(vp(a),_MM_FROUND_TO_NEG_INF|_MM_FROUND_NO_EXC);}
W rt(W a){return {-rootdown(-a.n),root(a.h)};}
struct Side{
 I w,m,d,t,q,x,e;
 bool set(const Box&b){
  w=b.z[0];m=b.z[1];d=b.z[2];I d2=sq(d);
  I dd=clamp(0.,d.l(),d.h),u=clamp(dd.h,w.l(),w.h);
  if(((1-sq(u))*.5-sq(dd)+u*dd-2*I(m.l())).h<rt(sq(dd)*(1-2*sq(dd))).l())return false;
  t=(1-sq(w))*.5-d2-m;
  x=t-m+w*d;
  if((3*d2).l()>1||t.h<m.l()||x.h<0 ||
     x.h<rt(d2*pos(1-2*d2)).l() || (sq(w-2*d)+2*d2).l()>1)return false;
  e=rt(sq(x)+d2*(1-d2));
  I p=(1-sq(w))*.5-d2;
  auto f=[p](double a){return a*(p-a);};
  q=I(min(f(m.l()).l(),f(m.h).l()),f(clamp(p.h*.5,m.l(),m.h)).h);
  return true;
 }
 bool local()const{return w.l()>=.697107 && w.h<=.717106 && x.h<=.0099999;}
};
struct Corn{
 W a,b,c,d,e,f,g,r,ww,U,VV,Z,ee;
 V L,H,shape[2];
};
struct Jet{I val; W g,h;}; // h = half pure derivative
Jet prod(Jet a,Jet b){
 return {a.val*b.val,a.g*b.val+b.g*a.val,a.h*b.val+b.h*a.val+a.g*b.g};
}
Jet operator+(Jet a,Jet b){return {a.val+b.val,a.g+b.g,a.h+b.h};}
Jet operator-(Jet a,Jet b){return {a.val-b.val,a.g-b.g,a.h-b.h};}
Jet operator*(Jet a,double b){return {a.val*b,a.g*b,a.h*b};}
Jet constj(I a){return {a,exact(0),exact(0)};}
struct Region{
 Side x,y;
 I U,Y,Z,H,L,b,ww;
 Jet a[8],T,Q,J,cap,capn; W ce[8],cen[8];
 W cost;
 Corn u[8];
 double maxerr,rad[6];
 void setup(const Taylor&t,const Box *box);
};
void Region::setup(const Taylor&t,const Box *box){
 for(int i=0;i<6;i++)rad[i]=box[i/3].r(i%3);
 U=pos(x.t)*pos(y.t);Y=x.m*y.m;Z=pos(x.q)*pos(y.q);
 H=rt((1+sq(x.w))*(1+sq(y.w)));L=4*rt(rt(Z));b=rt(U);ww=x.w*y.w;
 // Truncated jets. Uniform discarded tail can be represented at any
 // evaluation by a CONSTANT offset, also included at all its corners.
 Pack tab[64]={};
 V rad=t.err;
 for(int j=0;j<84;j++){
  if(j)rad+=mag(t.c[j]);
  tab[parity[j]]=tab[parity[j]]+t.c[j];
 }
 Pack range=t.c[0]+Pack{rad,rad};
 maxerr=big(t.err);
 for(int k=0;k<8;k++)a[k]=constj(lane(range,k));
 for(int i=0;i<6;i++){
  int z=id(i);V first=v(0),second=v(0);
  for(int j=7;j<84;j++){
   int e=expo[j][i];
   if(e)first+=mag(t.c[j])*v(e);
   if(e>=2&&deg[j]==3)second+=mag(t.c[j])*v(e==3?3:1);
  }
  Pack g=t.c[idx[z]]+Pack{first,first},h=t.c[idx[z*2]]+Pack{second,second};
  for(int k=0;k<8;k++){
   a[k].g.n[i]=g.n[k];a[k].g.h[i]=g.h[k];
   a[k].h.n[i]=h.n[k];a[k].h.h[i]=h.h[k];
  }
 }
 for(int d=1;d<64;d*=2)for(int i=0;i<64;i++)if(!(i&d)){
  auto u=tab[i],q=tab[i+d];tab[i]=u-q;tab[i+d]=u+q;
 }
 for(int j=0;j<2;j++){
  const Side&s=j?y:x;
  Jet K[3]={constj(s.w),constj(s.m),constj(s.d)};
  for(int l=0;l<3;l++){
   double r=box[j].r(l);
   K[l].g.n[3*j+l]=-r;K[l].g.h[3*j+l]=r;
  }
  Jet m1=constj(.5)-prod(K[0],K[0])*.5-prod(K[2],K[2])-K[1];
  Jet q=prod(m1,K[1]);q.val=s.q;
  if(!j){T=m1;Q=q;J=K[0];}else{
   Jet Y=K[1];Jet m=constj(x.m);m.g.n[1]=-box[0].r(1);m.g.h[1]=box[0].r(1);
   T=prod(T,m1)+prod(Y,m);Q=prod(Q,q);J=prod(J,K[0]);
  }
 }
 // Polynomial majorant for the exterior cube by positive Young weights.
 Jet t1[2],t2[2],v1[2],v2[2],r1[2],r2[2];
 I l1[2],l2[2];
 for(int j=0;j<2;j++){
  const Side&s=j?y:x;
  Jet K[3]={constj(s.w),constj(s.m),constj(s.d)};
  for(int l=0;l<3;l++){
   double r=box[j].r(l);
   K[l].g.n[3*j+l]=-r;K[l].g.h[3*j+l]=r;
  }
  t1[j]=constj(.5)-prod(K[0],K[0])*.5-prod(K[2],K[2])-K[1];
  t2[j]=K[1];v1[j]=K[0]+K[2];v2[j]=K[0]-K[2];
  r1[j]=prod(v1[j],v1[j])+t1[j]*4;r2[j]=prod(v2[j],v2[j])+t2[j]*4;
 }
 auto weight=[](Jet*rad,I*l){
    auto avg=[](I x){return max(.00001,(x.h-x.n)*.5);};
    double w=sqrt(avg(rad[1].val)/avg(rad[0].val));
    l[0]=w*.5;l[1]=I(-(-.5/w),.5/w);
 };
 weight(r1,l1);weight(r2,l2);
 auto yc=[](Jet*x,Jet*r,I*l){return (prod(x[0],x[1])+prod(r[0],constj(l[0]))+prod(r[1],constj(l[1])))*.5;};
 cap=prod(prod(t1[0],t1[1]),yc(v2,r2,l2))+prod(prod(t2[0],t2[1]),yc(v1,r1,l1));
 capn=cap-prod(prod(t1[0],t1[1]),prod(v2[0],v2[1]))-prod(prod(t2[0],t2[1]),prod(v1[0],v1[1]));
 // Upper curvature cost for -|R| e e'. The cusp has a downward jump.
 V e1=v(0),e2=v(0);
 for(int j=0;j<2;j++){
  const Side &s=j?y:x;
  double o=(j?x:y).e.h;
  double h=s.d.ab();I k=1-sq(s.d);
  I dx=s.w-2*s.d;
  double f[3]={(s.d-s.w).ab(),2,rt(1+sq(dx)).h};
  double g[3]={1,0,2+3*h/(k*rt(k)).l()};
  for(int i=0;i<3;i++){
   double r=box[j].r(i);
   e1[3*j+i]=o*f[i]*r;
   e2[3*j+i]=o*g[i]*r*r*.5;
  }
 }
 cost=Pack{v(0),mag(a[7].h)*v(x.e.h*y.e.h)+mag(a[7].g)*e1+v(a[7].val.ab())*e2};
 V p[2][3];
 for(int j=0;j<2;j++)for(int d=0;d<3;d++)for(int k=0;k<8;k++)
  p[j][d][k]=(k>>d&1)?box[j].z[d].h:box[j].z[d].l();
 for(int j=0;j<8;j++){
  Corn&r=u[j]; W K[8],a1,a2,h1,h2;
  for(int k=0;k<8;k++)for(int i=0;i<8;i++){
   K[k].n[i]=tab[8*j+i].n[k]+t.err[k];
   K[k].h[i]=tab[8*j+i].h[k]+t.err[k];
  }
  r.a=K[0];r.b=K[1];r.c=K[2];r.d=K[3];r.e=K[4];r.f=K[5];r.g=K[6];r.r=K[7];
  for(int l=0;l<2;l++){
   auto z=[&](int i){return line(l?v(p[l][i][j]):p[l][i]);};
   W w=z(0),m=z(1),d=z(2),t=(1-w*w)*.5-d*d-m,X=t-m+w*d;
   double a=box[l].r(0),b=box[l].r(2);
   r.shape[l]=X.h-rootdown(-(d*d*(1-d*d*2)).n)+v(.5*a*a+b*b);
   W p1=w+d,p2=w-d;
   W g1=(p1*p1+t*4)*l1[l],g2=(p2*p2+m*4)*l2[l];
   if(!l){a1=p1;a2=p2;h1=g1;h2=g2;}else{
     a1=a1*p1;a2=a2*p2;h1=h1+g1+a1;h2=h2+g2+a2;
   }
   W e=rt(X*X+d*d*(1-d*d));
   if(!l){r.ww=w;r.U=t;r.VV=m;r.ee=e;}else{
    r.ww=r.ww*w;r.U=r.U*t;r.VV=r.VV*m;r.ee=r.ee*e;
   }
  }
  ce[j]=(r.U*h2+r.VV*h1)*.5;
  cen[j]=ce[j]-r.U*a2-r.VV*a1;
  r.Z=r.U*r.VV;
  r.L=(x.t.l()>=0&&y.t.l()>=0)?rootdown(rootdown(-r.Z.n))*v(4):v(0);
  r.H=root((v(1)+p[0][0]*p[0][0])*(v(1)+v(p[1][0][j])*v(p[1][0][j])));
 }
}
