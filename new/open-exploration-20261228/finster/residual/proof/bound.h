#include "core.h"
thread_local bool tight=false;
double sum6(V x){return ((x[0]+x[1])+(x[2]+x[3]))+(x[4]+x[5]);}
I third(){return I(0x1.5555555555555p-2,0x1.5555555555556p-2);}
struct Pole{
 Region&R;
 double sign,tm,shift,pr1,pr2;
 Jet A,B,C,D,E,F,G,M,g,h,f0;
 I s;
 double pl;
 bool p1,p2;
 Pole(Region&r,double eps):R(r),sign(eps){
  auto k=r.a;
  A=k[0]*eps;B=k[1]*eps;C=k[2]*eps;D=k[3];E=k[4];F=k[5];G=k[6];
  M=A*2-B;g=A-B+C;h=constj(2)-D+E;
  f0=prod(F,r.J)-G;
  tm=min(r.H.h,(1+r.ww*eps).h);
  s=I(r.L.l(),r.H.h);
  shift=g.val.ab()*(r.b-rt(r.Y)).h*.5;
  p1=(D.val+A.val*I(0,tm)).l()<0;
  p2=(D.val+E.val+B.val*I(0,tm)).l()<shift;
  pr1=sum6(vp((D.h+A.h*I(0,tm)).h));
  pr2=sum6(vp((D.h+E.h+B.h*I(0,tm)).h))+shift;
  pl=(h.val-M.val*s).l();
 }
 bool valid(){
  return h.val.l()>=0&&pl>0&&(h.val+(g.val*.5-M.val)*s).l()>0
       &&(288*h.val+(176*g.val-288*M.val)*s).l()>0;
 }
 V price(V q,V f,double S)const{
  V s=v(S),b=v(min(S,tm));
  V l=q*s,r=(s-b)*(q+f*b);
  V m=vmax(vp(l),r);
  V slope=f*s-q;
  __mmask8 test=_mm512_cmp_pd_mask(f,v(0),_CMP_GT_OQ)
    &_mm512_cmp_pd_mask(slope,v(0),_CMP_GT_OQ)
    &_mm512_cmp_pd_mask(f*(v(2)*b-s)+q,v(0),_CMP_GT_OQ);
  V a=vp(q+f*s);
  return _mm512_mask_max_pd(m,test,m,_mm512_maskz_div_pd(test,a*a,v(4)*f));
 }
 struct End{V f[8],err;};
 void end(double S,int mode,double eta,End&o)const{
  I s=S,z=s*s,j=z*s;
  Jet P=h-M*S;
  I r2,r3,c2=0,c3=0;
  Jet t{};
  if(mode==0){r2=.375*z;r3=j*.0625;}
  else if(mode==1){
   I t3=third();
   r2=z*t3;r3=j*t3*t3*t3;
   I inv=I(-(-1./S),1./S);
   c2=32*t3*inv*inv;c3=176*t3*t3*t3*inv;
   t=R.Q;
  }else{
   r2=z*.25;r3=0;
   c2=1;c3=s*.5;t=R.T;
  }
  W loss=D.h*z+A.h*j+F.h*(sign*S)-f0.h+P.h*r2+g.h*r3;
  if(mode)loss=loss+prod(P,t).h*c2+prod(g,t).h*c3;
  if(tight){
   I u=r2+t.val*c2,w=r3+t.val*c3;
   loss=D.h*(z-u)+E.h*u+A.h*(j-2*s*u+w)+B.h*(s*u-w)+C.h*w
         +F.h*(sign*s-R.J.val)+G.h-F.g*R.J.g;
   if(mode)loss=loss+t.h*(P.val*c2+g.val*c3)+t.g*(P.g*c2+g.g*c3);
  }
  o.err=vp(loss.n+R.cost.h);
  double rem=mode>=2?sq(g.val*(R.U-R.Y)-eta).h/(4*P.val.l()):0;
  for(int i=0;i<8;i++){
   auto&r=R.u[i];
   W a=r.a*sign,b=r.b*sign,g=a-b+r.c*sign;
   W p=2-r.d+r.e-(a*2-b)*S;
   W up=r.g+r.f*(sign*S-r.ww)+(r.d-.875)*z+a*j+p*r2+g*r3;
   if(mode==1)up=up+(p*c2+g*c3)*r.Z;
   if(mode>=2)up=up+(p+g*c3)*(r.U+r.VV);
   V v0=up.h+mag(r.r)*r.ee.h+v(rem);
   if(mode==3)v0+=v(eta*.5)*(v(S)-v(4)*rootdown(-r.U.n));
   V price0=v(0);
   if(p1)price0=v(2)*price(r.d.n+v(pr1),a.n,S);
   if(p2)price0=vmax(price0,price(r.d.n+r.e.n+v(pr2),b.n,S));
   o.f[i]=v0+price0*v(S);
  }
 }
};
constexpr double eps=0x1p-35;
thread_local bool retry=false;
#ifdef WITNESS
struct Evidence {
 double value,cur,a,b,eta,sign;
 int mode;
 V x[16];
 void save(double bnd,const V *z,double c,double lo,double hi,double e,double sg,int m){
  if(bnd<=-eps && bnd>value){
   value=bnd;cur=c;a=lo;b=hi;eta=e;sign=sg;mode=m;
   for(int i=0;i<16;i++)x[i]=z[i];
  }
 }
} ev;
#endif
struct Trial{
 V score=v(0);
 int calls=0;
 double worst=-1;
 double limit=1;
 int depth=0;
 double test(const Pole&p,double a,double b,int mode,double eta,bool dual,V&err,double &sp){
  auto&r=p.R;
  Pole::End l,h;
  p.end(a,mode,eta,l);p.end(b,mode,eta,h);
  err=vmax(l.err,h.err);
  double le=sum6(l.err),he=sum6(h.err);
  I u=mode==0?I(.375):mode==1?third():I(.25);
  I t=mode==0?I(.0625):mode==1?third()*third()*third():I(0);
  I cur=.875-p.D.val-p.h.val*u+3*I(a,b)*(p.M.val*u-p.A.val-p.g.val*t);
  double wid=b-a, c=max(0.,cur.h)*wid*wid;
  sp=c*.25;
  auto peak=[&](V x0,V x1){
   V m=vmax(x0,x1);
   if(c>0){
    V q=vp(v(c)+(-vmax(-x0,-x1)-m));
    m+=divup(q*q,v(4*c));
   }
   return m;
  };
  V y=v(-1e100);
  V x[16];
  for(int i=0;i<8;i++){
   x[i]=l.f[i]+v(le);x[8+i]=h.f[i]+v(he);
   y=vmax(y,peak(x[i],x[8+i]));
  }
  double best=big(y);
#ifdef WITNESS
  ev.save(best,x,c,a,b,eta,p.sign,mode);
#endif
  if(best<=-eps||!dual)return best;
  for(int which:{0,1,2,3,4,0}){
   V q[16]={};
   if(which==0&&a>=r.L.h)continue;
   if(which==1&&b<=r.H.l())continue;
   if(which==2&&(a>=r.L.h||r.x.t.l()<0||r.y.t.l()<0))continue;
   if(which>=3){
    double minG=1e10;
    for(int i=0;i<8;i++)minG=min(minG,-big(-r.u[i].shape[which-3]));
    if(minG>=0)continue;
   }
   for(int i=0;i<8;i++){
    auto&u=r.u[i];
    if(which==0){q[i]=v(a)-u.L;q[i+8]=v(b)-u.L;}
    if(which==1){q[i]=u.H-v(a);q[i+8]=u.H-v(b);}
    if(which==2){q[i]=v(a*a*a*a)+v(256)*u.Z.n;q[i+8]=v(b*b*b*b)+v(256)*u.Z.n;}
    if(which>=3)q[i]=q[i+8]=u.shape[which-3];
   }
   // Any nonnegative multiple works. Locate it by the intersection
   // of the upper envelopes with negative and positive slopes.
   auto solve=[&](double k){
    V f=v(-1e50),g=f;
    for(int i=0;i<16;i++){
     V t=fma8(v(k),q[i],x[i]);
     auto m=_mm512_cmp_pd_mask(q[i],v(0),_CMP_GE_OQ);
     g=_mm512_mask_max_pd(g,m,g,t);
     f=_mm512_mask_max_pd(f,~m,f,t);
    }
    return big(f)>big(g);
   };
   if(!solve(0))continue;
   double lo=0,hi=which==2?512:1;
   for(int it=0;it<(which==2?20:(tight?17:12));it++){
    double mid=(lo+hi)*.5;
    if(solve(mid))lo=mid;else hi=mid;
   }
   double opt=0;
   for(double k:{lo,hi}){
    V z=v(-1e100);
    for(int i=0;i<8;i++)z=vmax(z,peak(fma8(v(k),q[i],x[i]),fma8(v(k),q[i+8],x[i+8])));
    if(big(z)<best){opt=k;best=big(z);}
    if(best<=-eps){
#ifdef WITNESS
     V xx[16];for(int i=0;i<16;i++)xx[i]=fma8(v(opt),q[i],x[i]);
     ev.save(best,xx,c,a,b,eta,p.sign,mode);
#endif
     return best;
    }
   }
   if(opt)for(int i=0;i<16;i++)x[i]=fma8(v(opt),q[i],x[i]);
  }
  return best;
 }
 bool slab(const Pole&p,double a,double b,int dep){
  calls++;
  auto&r=p.R;
  int first=(a>=3*r.b.h||a>1.02)?2:(a>0&&a>r.L.h*.82?1:0);
  int order[4]={first,first==2?1:2,first==0?1:0,3};
  double best=1e50,sm=0;V z=v(0);
  for(int m:order){
   if(m==1&&a<=0)continue;
   double eta=0;
   if(m==3){
    if(r.b.l()<=0||a<3*r.b.h+r.Y.h/r.b.h)continue;
    auto avg=[](I x){return (x.h-x.n)*.5;};
    eta=avg(p.h.val-p.M.val*((a+b)*.5))*(4*avg(r.b)-(a+b)*.5)+avg(p.g.val)*avg(r.U-r.Y);
    if(!(eta>0))continue;
   }
   double sp;V err;
   double y=test(p,a,b,m,eta,dep>=1,err,sp);
   if(y<=-eps){worst=max(worst,y);return true;}
   if(y<best){best=y;sm=sp;z=err;}
  }
  if(retry ? (dep>=(tight?21:15) || (dep>=3 && best>2*sm+(tight?.000002:.0001) && b-a<.08 && (sum6(z)+r.maxerr)*2>best && sum6(z)>best*.12)) : dep>=11||(dep>=2&&best>2*sm+0.0001&&b-a<.08&&(sum6(z)+4*r.maxerr>best*.6||a>r.L.h+.12))){
   score=z;
   if(a<r.L.h+.04&&a<.9&&(!retry||a<.16))score+=mag(r.Q.g)*v(.42/(.001+b*b));
   return false;
  }
  double mid=(a+b)*.5;
  return slab(p,a,mid,dep+1)&&slab(p,mid,b,dep+1);
 }
 bool run(Region&r,int &sgn){
  for(int i=0;i<2;i++){
   Pole p(r,i?-sgn:sgn);
   if(!p.valid()||!slab(p,r.L.l(),r.H.h,0)){if(i)sgn=-sgn;return false;}
  }
  return true;
 }
};
