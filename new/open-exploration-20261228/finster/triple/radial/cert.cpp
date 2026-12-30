// Integer enclosure of a bivariate Taylor test. C++17 with checked __int128.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
using namespace std;
using I=long long; using W=__int128;
#ifndef UNIT
#define UNIT 10485760000000000LL
#endif
constexpr I S=UNIT;
I checked(W x){if(x>9000000000000000000LL || x< -9000000000000000000LL)throw overflow_error("fixed point range");return I(x);}
I down(W x,I b=S){if(b<=0) throw domain_error("division");return checked(x/b-(x%b<0));}
I up(W x,I b=S){return -down(-x,b);}
I root(W x){if(x<=0)throw domain_error("sqrt"); I t=S;while(W(t)*t<x)t*=2;
 while(true){I r=checked((t+x/t)/2);if(r>=t)return t;t=r;}}
struct A{
 I l,h;
 A(I n=0):l(checked(W(n)*S)),h(l){}
 A(I l,I h):l(l),h(h){if(h<l)throw logic_error("bounds");}
};
A operator+(A a,A b){return {checked(W(a.l)+b.l),checked(W(a.h)+b.h)};}
A operator-(A a){return {-a.h,-a.l};}
A operator-(A a,A b){return a+(-b);}
A operator*(A a,A b){
 W c[]={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};
 return {down(*min_element(c,c+4)),up(*max_element(c,c+4))};}
A inv(A x){if(x.l<=0)throw domain_error("reciprocal");return {down(W(S)*S,x.h),up(W(S)*S,x.l)};}
A rt(A x){return {root(W(x.l)*S),root(W(x.h)*S)+1};}
A hull(A a,A b){return {min(a.l,b.l),max(a.h,b.h)};}
struct J{
 A v,x,y,xx,xy,yy;
 J(I a=0):v(a){}
 J(A a,A b=0,A c=0,A d=0,A e=0,A f=0):v(a),x(b),y(c),xx(d),xy(e),yy(f){}
};
J operator+(J a,J b){return {a.v+b.v,a.x+b.x,a.y+b.y,a.xx+b.xx,a.xy+b.xy,a.yy+b.yy};}
J operator-(J a){return {-a.v,-a.x,-a.y,-a.xx,-a.xy,-a.yy};}
J operator-(J a,J b){return a+(-b);}
J operator*(J a,J b){
 return {a.v*b.v,a.x*b.v+a.v*b.x,a.y*b.v+a.v*b.y,
 a.xx*b.v+a.v*b.xx+2*a.x*b.x,a.xy*b.v+a.v*b.xy+a.x*b.y+a.y*b.x,
 a.yy*b.v+a.v*b.yy+2*a.y*b.y};}
J applyfn(J a,A v,A d,A e){return {v,d*a.x,d*a.y,d*a.xx+e*a.x*a.x,d*a.xy+e*a.x*a.y,d*a.yy+e*a.y*a.y};}
J operator/(J a,J b){A v=inv(b.v),w=a.v*v,X=(a.x-w*b.x)*v,Y=(a.y-w*b.y)*v;return {w,X,Y,(a.xx-w*b.xx-2*X*b.x)*v,(a.xy-w*b.xy-X*b.y-Y*b.x)*v,(a.yy-w*b.yy-2*Y*b.y)*v};}
J rt(J x){A v=rt(x.v),d=inv(2*v);return applyfn(x,v,d,-2*d*d*d);}
J sq(J x){return x*x;}
J q(I n,I d=1){return J(A(down(W(n)*S,d),up(W(n)*S,d)));}
using Vec=array<J,5>;
struct Fit{
 J w=q(477847,1000000),u=9*w/25,p=q(0,1000000),r=q(0,1000000),
 a=q(-8430188,1000000),b=q(-3620337,1000000),e=q(641489,1000000),g=q(1122345,1000000);
 J v=(23*w-4)/40;
 Vec W0={1,w,rt(w-q(1,10)-4*v/7),rt(w),rt(v)};
 Vec D0={rt(u),25*u/9,rt(q(1187,1050)*u),rt(317*u/144),rt(281*u/144)};
 Vec W1={a/2,p,(-a/10-w+p-4*e/7-q(11,25))/(2*W0[2]),(-23*w/40+p+q(17,100))/(2*W0[3]),e/(2*W0[4])};
 Vec D1={b/(2*D0[0]),r,(-q(1471,600)*u-2*b/25+r/2-16*g/175)/(2*D0[2]),(-q(9347,3600)*u-b/10+5*r/4-3*g/5)/(2*D0[3]),g/(2*D0[4])};
 I c[5]={262695,0,-78040,17682,-71989},d[5]={-119363,0,23874,15322,-68558};
 Vec coeff[6], rev[6];
 Fit(){
  for(int j=0;j<5;j++){
   J w=W0[j],z=D0[j],s=W1[j]/5,t=D1[j]/5,l=q(2*c[j]-d[j],2000000),m=q(d[j],1000000);
   coeff[0][j]=w;coeff[1][j]=s;coeff[2][j]=3*(z-w)-2*s-t+l;
   coeff[3][j]=2*(w-z)+s+t-2*l+m;coeff[4][j]=l-2*m;coeff[5][j]=m;
   rev[0][j]=z;rev[1][j]=-t;rev[2][j]=3*(w-z)+2*t+s+l+m;
   rev[3][j]=2*(z-w)-t-s-2*l-3*m;rev[4][j]=l+3*m;rev[5][j]=-m;
  }
 }
 Vec get(J i) const {
  if(i.v.l>S/10){Vec r=rev[5]; for(int k=4;k>=0;k--)for(int j=0;j<5;j++)r[j]=r[j]*(1-5*i)+rev[k][j];return r;}
  Vec r=coeff[5];
  for(int k=4;k>=0;k--)for(int j=0;j<5;j++)r[j]=r[j]*(5*i)+coeff[k][j];return r;
 }
};
const Fit fit;
struct Level{
 J i,P,T,M,N,D,U,k,c,h,z,o;
 Level(J x):i(x),P((10+10*x*x-27*x)/100),T(q(1,5)-P),M(x+P),N(T+x*M),D(-T*T+x*M*M+N*P){
  auto v=fit.get(x);U=sq(v[0]);k=v[1];c=v[2];h=v[3];z=v[4];o=q(2232817,1000000)*(x-q(1,10));}
};
using Tests=array<J,29>;
Tests test(J x,J y){
 Level a(x),b(y);
 J C=a.c*b.c*(1+a.o*b.o)/rt((1+sq(a.o))*(1+sq(b.o))),H=a.h*b.h,Z=a.z*b.z,d=(a.k+b.k)/2;
 J q0=rt((1+x)*(1+y))/2,t0=rt((1-x)*(1-y))/2,l=q0-t0,B=q0+t0,t=1+l,G=(20+20*x*y-27*(x+y))/100;
 J premium=(sq(x-y)+25*(sq(x*(q(1,5)-x))+sq(y*(q(1,5)-y))))*q(1,10000);
 J W=(a.U*a.D+b.U*b.D)/2-d*G-C*l-H*(l*l-q(1,5))-Z*(l*l*l-3*l/7)-premium;
 J v=C+2*l*H+Z*(3*l*l-q(3,7)),w=-H-3*l*Z;
 J B1=-(a.U*a.N+b.U*b.N)/2+d*(l+B)-v;
 J Vp=W+(1-l)*(B1+(1-l)*(d+w-Z*(1-l)));
 J f=1+y-x,g=1+x-y,c=H/3+l*Z;
 J W1=v-l*(a.U*f*(q(1,5)+x)+b.U*g*(q(1,5)+y));
 J W2=w-c+(a.U*f*(2*a.T-b.P*f)+b.U*g*(2*b.T-a.P*g))/2;
 J J4=W+t/2*(W1+t/2*(W2+t*Z));
 J aa=q(1,5)+x,bb=q(1,5)+y;
 J V=W+l*l*(a.U*aa*aa/b.P+b.U*bb*bb/a.P)/2;
 J V1=v-l*(a.U*a.T*aa/b.P+b.U*b.T*bb/a.P);
 J V2=w+(a.U*a.T*a.T/b.P+b.U*b.T*b.T/a.P)/2;
 J Vm=V+t*(V1+t*(V2+Z*t)),disc=4*Z*(V1+2*V/(1-l))-sq(V2-V/sq(1-l));
 J R1=-V1-2*V2*t-3*Z*t*t,R2=V2+4*Z*t-c;
 J J1=Vm+R1*t/6,J2=Vm+R1*t/3+R2*t*t/12,J3=Vm+t/2*(R1+t/2*(R2-t*Z));
 return {W,Vp,Vm,disc,-V2-2*Z*t,8*Z*(W1+2*W/t)-sq(W2),-W2-2*Z*t,
 (Vm+J1)/2,(Vm+2*J1+J2)/4,(Vm+3*J1+3*J2+J3)/8,(J1+2*J2+J3)/4,(J2+J3)/2,J3,J4,B1,
 Z,a.k,b.k,a.T*t/2-aa*l,b.T*t/2-bb*l,11*d/10-H/3-Z,d*q0*2*Z-c*c,d/2-c,a.P,b.P,V,W+t/2*(W1+t/2*(W2+c+t*Z/2)),4*Z*(W1+2*W/t)-sq(W2+c),-W2-c-Z*t};
}
Tests run(A x,A y){return test(J(x,1,0),J(y,0,1));}
A point(I x){return {x,x};}
I num=0;
bool convex(J f){return f.xx.l>0&&(f.xx*f.yy-f.xy*f.xy).l>0;}
void cover(I x,I y,I h,string path){
 int fail=-1;
 try{
 A X(x-h,x+h),Y(y-h,y+h);
 Tests t=run(X,Y),p=run(point(x),point(y));
 A R(-h,h),Q(0,up(W(h)*h));
 I score=S;
 bool anchor=false;Tests tc;I at= x+y>S/5 ? S/5:0;
 int br=0;
 for(int k=0;k<int(t.size());k++){
  J a=t[k],b=p[k];A s=b.v+R*b.x+R*b.y+Q*(a.xx+a.yy)*inv(2)+R*R*a.xy;
  I margin=max(s.l,a.v.l);
  if(margin<=0&&((!at&&(k==0||k==1||k==2||k==25))||(at&&(k==0||k==1||k==3)))){
   if(abs(x-at)+abs(y-at)<S/40){
    if(!anchor){tc=run(hull(X,point(at)),hull(Y,point(at)));anchor=true;}
    if(convex(tc[k])){br|=1<<(k==25?4:k);margin=min(tc[k].xx.l,(tc[k].xx*tc[k].yy-tc[k].xy*tc[k].xy).l);}
   }
  }
  if(k==3||k==5||k==27){if(margin<=0)continue;br|=k==3?32:(k==5?64:128);k++;}
  if(margin<=0){fail=k;break;}score=min(score,margin);
 }
 if(fail<0){cout<<path<<","<<br<<","<<score<<"\n";num++;return;}
 }catch(const domain_error&){fail=99;}catch(const overflow_error&){fail=98;}
 if(h%2||path.size()>21) {cerr<<"reject "<<fail<<" at "<<x<<" "<<y<<" "<<h<<"\n";throw runtime_error("unproved");}
 h/=2;for(int a=0;a<4;a++)cover(x+((a&1)?h:-h),y+((a&2)?h:-h),h,path+char(48+a));
}
int main(){
 cout<<"path,branches,minimum_test\n";cover(S*9/100,S*9/100,S*13/100,"");
 cerr<<"accepted "<<num<<" cells; scale "<<S<<"\n";
}
