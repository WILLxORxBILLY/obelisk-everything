#include "core.h"
thread_local int stage=0;
thread_local bool tight=false;
double sum6(V x){return ((x[0]+x[1])+(x[2]+x[3]))+(x[4]+x[5]);}
I third(){return I(0x1.5555555555555p-2,0x1.5555555555556p-2);}
struct Pole{
 Region&R; double mu=0;I theta2,theta3;double top=0;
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
 void charge(double m){
  mu=m;g=g-constj(m); Jet c=sign>0?R.cap:R.capn; G=G+c*m;f0=f0-c*m;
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
  if(mode==5){r2=z*.25;r3=0;}
  else if(mode==4){r2=theta2*z;r3=theta3*j;}
  else if(mode==0){r2=.375*z;r3=j*.0625;}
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
  if(mode==4)loss=loss+R.Q.h*top;
  I fac;
  if(mode==5){
    fac=I(-(-2*top/S),2*top/S);
    loss=loss+prod(g+prod(P,constj(fac)),R.cap).h;
  }
  o.err=vp(loss.n+R.cost.h);
  double rem=(mode==2||mode==3)?sq(g.val*(R.U-R.Y)-eta).h/(4*P.val.l()):0;
  for(int i=0;i<8;i++){
   auto&r=R.u[i];
   W a=r.a*sign,b=r.b*sign,g=a-b+r.c*sign;
   W p=2-r.d+r.e-(a*2-b)*S;
   W up=r.g+r.f*(sign*S-r.ww)+(r.d-I(0x1.bae147ae147adp-1,0x1.bae147ae147afp-1))*z+a*j+p*r2+g*r3;
   if(mode==1)up=up+(p*c2+g*c3)*r.Z;
   if((mode==2||mode==3))up=up+(p+g*c3)*(r.U+r.VV);
   if(mu>0)up=up+((sign>0?R.ce[i]:R.cen[i])-spread(r3)-r.Z*c3*(mode==1?1.:0.)-(r.U+r.VV)*c3*((mode==2||mode==3)?1.:0.))*mu;
   if(mode==4)up=up+r.Z*top;
   if(mode==5)up=up+(g+p*fac)*R.ce[i];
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
  if(mode==4){u=p.theta2;t=p.theta3;}
  I cur=I(0x1.bae147ae147adp-1,0x1.bae147ae147afp-1)-p.D.val-p.h.val*u+3*I(a,b)*(p.M.val*u-p.A.val-p.g.val*t);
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
 bool exterior(const Pole&p,double a,double b,double baseline,int depth){
  Region&r=p.R;
  I s(a,b);
  double uv=min(r.U.h/a,b*.25);
  double shift=p.shift;
  Pole pn(r,-p.sign);
  double reserve=-1e100;
  if(!pn.valid())return false;
  auto maxcorr=[](double c,I w){
   // supremum of (1+z)(c-wz), -1 <= z <= 1
   double lo=0;
   for(double f:{w.l(),w.h}){
    lo=max(lo,2*(c-f));
    if(f>0&&c+f>0&&3*f-c>=0)lo=max(lo,(c+f)*(c+f)/(4*f));
   }
   return lo;
  };

  bool high=r.x.w.l()+r.y.w.l()>1.1;
  if(stage==0)return false;
  if(stage==1&&p.sign<0)return false;
  if(stage==2&&p.sign<0&&b>=.60)return false;
  if(stage==3&&((p.sign>0)==high))return false;
  if(stage>=4&&p.sign<0&&(!high||b>=.80))return false;
  if(stage>=4&&p.sign>0&&high&&a<.80)return false;
  high=stage>=3&&p.sign<0;
  double allowance=0;
  auto paid3=[&](double mu){
    allowance=0;
    double delta=min(shift,p.g.val.ab()*uv);
    double tr=mu*uv;
    double m=max(tr+2*p.D.val.n+2*p.A.val.ab()*b,tr+p.D.val.n+p.E.val.n+delta+p.B.val.ab()*b);
    if(m>0)return false;
    if(a>p.tm)allowance=-(m*(I(a)-p.tm).l()*a);
    return true;
  };
  auto paid=[&](double mu){
   if(stage>=3&&paid3(mu))return true;
   if(high)return false;
   double tr=mu*uv;
   double delta=min(shift,p.g.val.ab()*uv);
   if(stage<3)delta=shift;
   double spend=b*b*max(maxcorr(tr+2*p.D.val.n,2*p.A.val*s),maxcorr(tr+p.D.val.n+p.E.val.n+delta,p.B.val*s));
   if(stage>=5&&p.g.val.l()>=0){
     double c=tr+p.D.val.n+p.E.val.n;
     double t0=max(maxcorr(c,p.B.val*s),maxcorr(c+(p.g.val.h-mu*.5)*uv,p.B.val*s+I(mu*.5)*uv));
     spend=min(spend,b*b*max(maxcorr(tr+2*p.D.val.n,2*p.A.val*s),t0));
   }
   if(!spend&&(stage!=2||(a>=.6&&p.sign>0)))return true;
   if(reserve< -1e90){
     for(int m:{2,1,0}){
      V err;double sp;
      double h=test(pn,a,b,m,0,false,err,sp);
      reserve=max(reserve,-h);
      if(spend+eps<=reserve)break;
     }
   }
   return spend+eps<=reserve;
  };
  if(stage>=8&&p.sign>0&&a>1.05&&r.U.h<.15){
    double t=r.U.h/a/a;
    double k=1+2.1*t;
    if(t<.04)k=1+t*(1.01+3*t);
    if(k>=1+k*k*t){
       I mu=p.g.val+2*k*(p.h.val*I(-(-1./b),1./a)-p.M.val);
       if(mu.l()>=0&&paid(mu.h)){
          V err;double sp; Pole q=p;q.top=k;
          double h=test(q,a,b,5,0,depth>=1,err,sp);
          if(h-allowance<=-eps){worst=max(worst,-eps);return true;}
       }
    }
  }
  if(stage>=9&&p.sign>0&&a>1.05&&r.U.h<.15){
    I P=p.h.val-p.M.val*s, L=rt(r.U)-rt(r.Y);
    if(P.l()>0){
      double maxpaid=min((p.D.val.l()-p.A.val.ab()*b)*2,(p.D.val.l()+p.E.val.l()-min(shift,p.g.val.ab()*uv)-p.B.val.ab()*b));
      double w=min(96.,.99999*maxpaid/max(uv,0x1p-30));
      for(double m:{w,8.,24.,4.}){
        if(m<=0||!paid3(m))continue;
        Pole q=p; q.charge(m);
        I J=P+q.g.val*s*.5;
        double extra=(pos(-J)*sq(L)).l();
        V err;double sp;
        double h=test(q,a,b,2,0,true,err,sp);
        if(h-extra-allowance<=-eps){worst=max(worst,-eps);return true;}
      }
    }
  }
  double g=p.g.val.l(),pl=(p.h.val-p.M.val*s).l();
  double maxmu=g+2*pl/b;
  int first=(a>=3*r.b.h||a>1.02)?2:1;
  for(double m:{0.,.25,.6,1.25,2.3,3.5,4.25,4.75,5.,5.25,5.5,6.,7.,8.,9.,12.,15.}){
    double mu=min(m,maxmu*.999);
    if(stage<6&&m>3.5&&m!=5.5&&m!=9&&m!=15)continue;
    if(stage<3&&m>5.5)break;
    if(m==0&&(!high||a<=p.tm))continue;
    if(mu<0)break;
    if(!paid(mu))break;
    Pole q=p;q.charge(mu);
    if((q.h.val+(q.g.val*.5-q.M.val)*s).l()<=0)continue;
    for(int mode:{first,3-first}){
      V err; double sp;
      double h=test(q,a,b,mode,0,depth>=2,err,sp);
      if(h-allowance<=-eps){worst=max(worst,-eps);return true;}
    }
    if(mu<m)break;
  }
  if(stage==1||high||depth<2||a<.03||baseline>0.16)return false;
  // Test smaller caps in the normalized square root of the larger pair product.
  auto slice=[&](double l,double h){
    if(l*a>r.b.h && (I(l)*a).l()>r.b.h)return true;
    uv=min(r.U.h/a,h*h*b);
    if(stage>=4&&l!=0){
       I y=l>1./3?I(l):h<1./3?I(h):third();
       pn.theta2=2*y-3*sq(y);pn.theta3=sq(y)*(1-2*y);
       I fac=pn.h.val+(2*I(l,h)*pn.g.val-pn.M.val)*s;
       pn.top=max(0.,fac.h)/sq(I(l)*a).l();
       V err;double sp;
       reserve=-test(pn,a,b,4,0,false,err,sp);
    }
    double left=0,right=maxmu*.999;
    if(!(right>0))return false;
    if(paid(right))left=right;
    else for(int j=0;j<9;j++){
       double t=(left+right)*.5;
       if(paid(t))left=t;else right=t;
    }
    if(left==0&&!paid(0))return false;
    for(double rate:{1.,.72,.4,0.}){
       Pole q=p;
       q.charge(left*rate);
       if((q.h.val+(q.g.val*.5-q.M.val)*s).l()<=0)continue;
       int mode=l==0?1:4;
       if(l!=0){
         assert(l>=.30&&h<=.5);
         I y=l>1./3?I(l):h<1./3?I(h):third();
         q.theta2=2*y-3*sq(y);q.theta3=sq(y)*(1-2*y);
         I fac=q.h.val+(2*I(l,h)*q.g.val-q.M.val)*s;
         q.top=max(0.,fac.h)/sq(I(l)*a).l();
       }
       V err;double sp;
       double h0=test(q,a,b,mode,0,depth>=2,err,sp);
       if(h0<=-eps)return true;
    }
    return false;
  };
  if(!slice(0,.3046875))return false;
  for(double l=.3046875;l<.5;l+=.0390625){
    if(!slice(l,l+.0390625)){
       if(stage<3)return false;
       for(double y=l;y<l+.0390625;y+=.009765625)
          if(!slice(y,y+.009765625))return false;
    }
  }
  worst=max(worst,-eps);
  return true;
 }

 bool lowend(const Pole&p,double upto,V&err,double &res){
  Region&r=p.R;
  I L=r.L,s(L.l(),upto);
  if(L.l()<.3||upto<r.L.l()||r.x.t.l()<=0||r.y.t.l()<=0||r.x.m.l()<=0||r.y.m.l()<=0)return false;
  if((p.D.val+p.A.val*I(0,upto)).l()<0||(p.D.val+p.E.val+p.B.val*I(0,upto)).l()<(stage<11?p.shift:min(p.shift,p.g.val.ab()*rt(sq(I(upto))-sq(L)).h*.25)))return false;
  I D=p.D.val,A=p.A.val,B=p.B.val,C=p.C.val,E=p.E.val,F=p.F.val;
  I K(0x1.bae147ae147adp-1,0x1.bae147ae147afp-1);
  I inv=I(-(-1./upto),1./s.l());
  I d2=(D*2+E+2-3*K)*third(),d3=(10*A+8*B+C)*third()*third()*third();
  I a2=32*p.h.val*third(),a1=(176*p.g.val*third()*third()-32*p.M.val)*third();
  I slope=F*p.sign+s*(2*d2+3*s*d3)-r.Z*inv*inv*inv*(2*a2+s*a1);
  if(slope.h>0)return false;
  Jet q=(p.D*5+p.E*3)*.125+constj(I(.75)-K);
  Jet j=(p.A*5+p.B*5+p.C)*.0625;
  I L2=sq(L), L3=L2*L;
  W grad{},half{},pair{};
  auto reciprocal=[](I u){assert(u.l()>0);return I(-(-1./u.h),1./u.l());};
  for(int k=0;k<2;k++){
   auto&t=k?r.y:r.x;
   I it=reciprocal(t.t), iq=reciprocal(t.q);
   I x[3]={-t.w*it,(t.t-t.m)*iq,-2*t.d*it},y[3]={-.5*it,-iq,-it};
   for(int a=0;a<3;a++){
      int i=3*k+a;
      double rad=r.rad[i];
      I z=x[a]*rad;
      I g=L*.25*z,h=L*(y[a]*.25*rad*rad-.09375*sq(z));
      grad.h[i]=g.h;grad.n[i]=g.n;half.h[i]=h.h;half.n[i]=h.n;
      I t=sq(g);pair.h[i]=t.h;pair.n[i]=t.n;
   }
  }
  W val=p.G.h+p.F.h*(p.sign*L-r.J.val)-p.F.g*r.J.g+q.h*L2+j.h*L3;
  val=val+grad*(p.F.g*p.sign+q.g*(L*2)+j.g*(L2*3))+half*(F*p.sign+q.val*L*2+j.val*L2*3)+pair*(q.val+j.val*L*3);
  err=vp(val.n+r.cost.h);
  V peak=v(-1e100);
  double loss=sum6(err);
  for(auto&u:r.u){
     W L=rt(rt(u.Z))*4;
     W q=(u.d*5+u.e*3)*.125+(I(.75)-K);
     W j=(u.a*5+u.b*5+u.c)*(.0625*p.sign);
     W h=u.g+u.f*(L*p.sign-u.ww)+L*L*(q+j*L);
     peak=vmax(peak,h.h+mag(u.r)*u.ee.h+v(loss));
  }
  res=big(peak);
  return true;
 }

 bool slab(const Pole&p,double a,double b,int dep){
  calls++;
  auto&r=p.R;
  int first=(a>=3*r.b.h||a>1.02)?2:(a>0&&a>r.L.h*.82?1:0);
  int order[4]={first,first==2?1:2,first==0?1:0,3};
  double best=1e50,sm=0;V z=v(0);
  if(stage>=7&&a<r.L.h&&r.L.l()>.39&&b<(stage<11?.66:1.25)){
   double h;V er;
   if(lowend(p,b,er,h)){
     if(h<=-eps){worst=max(worst,h);return true;}
     if(h<best){best=h;sm=0;z=er;}
   }
  }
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
  if(dep>=1&&a>0&&b-a<.26&&best<.18&& (best>sum6(z)*.25||dep>=5) &&exterior(p,a,b,best,dep))return true;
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
