#include <array>
#include <cassert>
#include <cstdio>
#include <algorithm>
#include <cmath>
#include <cstdint>
using namespace std;
using Z=int64_t;
constexpr Z Q=1000000, target=941000, j=980000;
Z down(Z x,Z y){assert(y>0);return x/y-(x%y<0);}
Z d(Z x,Z y){return down(x*Q,y);}
Z m(Z x,Z y){return down(x*y,Q);}
Z u(Z x,Z y){return -m(-x,y);}
Z s(Z x){assert(x>=0);Z k=sqrt((double)x*Q);while(k*k>x*Q)--k;while((k+1)*(k+1)<=x*Q)++k;assert(k*k<=x*Q&&(k+1)*(k+1)>x*Q);return k;}
using Vec=array<Z,4>;
int test(Vec lo,Vec hi){
 auto [v,h,z,a]=lo;auto [V,H,Zz,A]=hi;
 Z R=A-Q,g=d(z,R),D=V+H-Q;
 if(D<g+2*j)return 1;
 Z P=Q+a+m(Q-(3*A+4)/5,V)+m(Q+a/5,h);
 Z base=m(140000,z);
 if(base>=target||m(140000,Q+m(a,v)/5)>=target)return 2;
 Z B=s(m(a,v)),b=s(u(A,V))+1;
 Z x=d(g,D+1+s(u(D,D)-m(g,g)));
 assert(x>=0 && x<Q);
 Z w=-d(-4*(Q-x),s(m(9*Q-x,Q-x))+m(4440000,x)-440000);
 Z c=d(Q,2*Q+u(720000,w)),e=d(Q,Q+u(860000,w));
 Z X=Q+m(a,v)/5-Zz;
 if(base+m(c,P-Zz)>=target||base+m(e,X)>=target||base+m(e,X+m(400000,B))/2>=target)return 3;
 if(z>=Q&&B>0){
  Z l=s(z),k=s(Zz)+1;
  for(Z t:{530000,600000,470000,420000,700000}){
    if(3*l+Q<u(b,t))continue;
    Z J=m(400000,m(t,B))-u(200000+u(t,t),k-Q);
    if(J>0 && base+m(e,d(m(B+l+Q,J),u(Q+t,Q+t)))>=target)return 4;
  }
 }
 if(v>0){
  Z f=D-2*j;
  Z M=max(j-(s(u(H,u(f,f)-m(g,g)))+2)/2,-1-s(u(D+Q,u(H,H-j))));
  Z L=m(800000,m(s(a),s(v)+(M<0?d(M,s(v)):d(M,s(V)+1))));
  if(L<=0)return 0;
  Z arg=P+L-Zz;
  if(base+m(c,arg)/2>=target)return 5;
  if(arg>0){
    Z ell=-d(-2*(target-base),arg);
    if(ell>=500000 || ell<c)return 0;
    Z y=d(2*c,ell)-Q;
    if(y<0||y>Q)return 0;
    Z w0=Q+m(B,y),w1=Q+B;
    Z b0=m(w0,w0)-Zz,b1=m(w0,w1)-Zz,b2=m(w1,w1)-Zz;
    if(b0<=0)return 0;
    Z T=u(360000,u(R,D)-z),f=500000-c,k=500000-ell;
    if(m(e,m(b0,f))>=u(T,c)&&m(e,2*m(b1,f)+m(b0,k))>=u(T,2*c+ell)&&
        m(e,m(b2,f)+2*m(b1,k))>=u(T,c+2*ell)&&m(e,m(b2,k))>=u(T,ell))return (int)ell;
  }
 }
 return 0;
}
Z count_[8]={},maxD=0;
void walk(Vec lo,Vec hi,Z dep){
 int a=test(lo,hi);
 if(a){putchar(a>6?6:a);if(a>6){putchar(a>>16);putchar((a>>8)&255);putchar(a&255);}count_[a>6?6:a]++;maxD=max(maxD,dep);return;}
 Z w=0;int i=-1;
 for(int j=0;j<4;j++){Z z=(hi[j]-lo[j])*(j==3?2:1);if(z>w&&hi[j]-lo[j]>1)i=j,w=z;}
 if(i<0){for(auto x:lo)printf("%ld ",x);puts("FAIL");exit(2);}
 putchar(i+7);Vec x=lo,y=hi;x[i]=y[i]=(lo[i]+hi[i])/2;
 walk(lo,y,dep+1);walk(x,hi,dep+1);
}
int main(){
 walk({0,j,0,2000000},{16*Q,16*Q,7*Q,2500000},0);
 for(auto x:count_)fprintf(stderr,"%ld ",x);
 fprintf(stderr,"depth %ld\n",maxD);
}
