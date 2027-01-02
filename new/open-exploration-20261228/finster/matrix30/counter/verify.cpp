// Report 199. Directed integer enclosures, no floating-point decisions.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cassert>
#include <cstdlib>
#include <iostream>
using namespace std;
using I=int64_t;
using W=__int128_t;
constexpr I F=100000LL*65536;
constexpr I c(I n){return n*(F/100000);}
I floorq(W n,I d){if(d<=0 || n < -W(100)*F*d || n > W(100)*F*d)abort(); return (n<0)? -I((-n+d-1)/d):I(n/d);}
I lo(I a,I b){return floorq(W(a)*b,F);}
I hi(I a,I b){return -lo(-a,b);}
I sqrtup(W v){
 if(v<0||v>W(64*F)*F)abort();
 I r=8*F;
 while(true){
  I y=(r+I(v/r))/2;
  if(y>=r)break;
  if(!y)return 0;
  r=y;
 }
 return r+(W(r)*r<v);
}
I charge(I p,I k,I a,I x,I y){
 // x..y range of scaled second moment. k upper bound, a cap.
 I w=(x+y)/2;
 I nu=k?clamp((3*floorq(W(min(a,2*k))*F,k)-w)/2,I(0),k):0;
 I fixed=(k?a-floorq(W(nu)*a,k):0);
 // Max nu V - 3/4(V-x/3)^2 at V = min(x, (x+2 nu)/3)
 // tangent at w, valid on the whole interval by concavity
 I slope=nu>=w?nu-2*w/3:(nu+2)/3;
 I intercept=nu>=w?(hi(w,w)+2)/3:(hi(nu,nu)+2)/3;
 auto lower=[&](I t){return lo(lo(c(86000),p)-c(4000)-hi(c(26334),t)-slope,t)-fixed-intercept;};
 return min(lower(x),lower(y));
}
uint64_t tally[5]; int maxdepth;
bool ledger;
struct seg{I l,h;};using Box=array<seg,4>;
int test(Box b){
 auto [h,H]=b[0];auto [p,P]=b[1];auto [x,X]=b[2];auto [z,Z]=b[3];
 if(W(h)*h+W(p)*p>W(F)*F||x>F+P||z>F-p)return 0;
 X=min(X,F+P);Z=min(Z,F-p);
 I d=min(H,sqrtup(W(X)*Z)),g=F/2-lo(c(36000),h)+hi(c(7000),d);
 I C=lo(c(86000),F+p)-c(4000)-hi(c(26334),X);
 I D=lo(c(86000),F-P)-c(4000)-hi(c(26334),Z);
 I beta=c(48720);
 // signed mean reserve to reinforce the second diagonal
 for(I j:{I(0),c(15000),c(30000),c(48720)}) {
 I lost=hi(j,hi(H,H));
 I reserve=lo(lo(c(24250),p),p)-lost;
 if(reserve<0&& -reserve>z)continue;
 I add=reserve<0?floorq(W(reserve)*F,z):Z?floorq(W(min(reserve,2*Z))*F,Z):2*F;
 I D1=D+add;
 I det=lo(C,D1)-hi(g,g);
 I l=det-hi(hi(beta,D1),F-p),r=det-hi(hi(beta-j,C),F+P),t=hi(hi(beta,g),H);
 if(C>0&&D1>0&&det>0&&l>0&&r>0&&W(l)*r>W(t)*hi(hi(beta-j,g),H))return 1;
 }
 I psq=lo(p,p);
 I a=hi(beta,hi(H,H));
 I v=lo(c(24250),psq)-hi(2*g,d);
 auto simple=[&](I p,I x,I X){I f=lo(c(86000),p)-c(4000)-hi(c(26334),X); return lo(f,f>=0?x:X)-a;};
 if(v+simple(F+p,x,X)+simple(F-P,z,Z)>0)return 2;
 auto k=[&](I u){
  I t=F-hi(c(23250),F-h)+lo(c(172000),u);
  I e=hi(c(242340),F-psq-lo(h,h));
  return (sqrtup(W(t)*t+W(e)*F)-t+1)/2;
 };
 if(v+charge(F+p,k(p),a,x,X)+charge(F-P,k(-P),a,z,Z)>0)return 3;

 I k0=k(-P);
 for(I j:{c(12500),c(25000),c(37500),c(50000)}) {
  I nu=hi(k0,j);
  I w=(z+Z)/2;
  I slope=nu>=w?nu-2*w/3:(nu+2)/3;
  I intercept=nu>=w?(hi(w,w)+2)/3:(hi(nu,nu)+2)/3;
  I reserve=lo(c(24250),psq)-intercept;
  if(reserve<0&& -reserve>z)continue;
  I add=reserve<0?floorq(W(reserve)*F,z):Z?floorq(W(min(reserve,2*Z))*F,Z):2*F;
  I D1=D+add-slope;
  I det=lo(C,D1)-hi(g,g);
  I b1=hi(beta,F-j);
  I l=det-hi(hi(beta,D1),F-p),r=det-hi(hi(b1,C),F+P),t=hi(hi(beta,g),H);
  if(C>0&&D1>0&&det>0&&l>0&&r>0&&W(l)*r>W(t)*hi(hi(b1,g),H))return 4;
 }
 return -1;
}
void walk(Box b,int depth=0){
 maxdepth=max(maxdepth,depth);
 int code=test(b);
 if(code>=0){
  ++tally[code];
  if(ledger) cout<<code;
  return;
 }
 if(ledger) cout<<'(';
 int j=0;
 for(int i=1;i<4;i++)if(b[i].h-b[i].l>b[j].h-b[j].l)j=i;
 I s=(b[j].h+b[j].l)/2;
 if(s==b[j].l||depth>=92){
  for(auto a:b)cerr<<a.l<<".."<<a.h<<" ";
  cerr<<"F="<<F<<endl;exit(1);
 }
 Box u=b;u[j].h=s;b[j].l=s;
 walk(u,depth+1);walk(b,depth+1);
 if(ledger)cout<<')';
}
int main(int argc,char**){
 ledger=argc>1;
 walk({{{0,F},{0,F},{0,2*F},{0,F}}});
 if(ledger)return 0;
 cout<<"Report 199 | infeasible, Schur, cap, tangent, mixed: ";
 for(auto t:tally)cout<<t<<" ";
 cout<<"depth "<<maxdepth<<endl;
}
