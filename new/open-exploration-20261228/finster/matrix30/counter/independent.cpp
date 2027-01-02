// Independent rational leaf reader. The tree supplies only the split path and rule family.
// Radical proposals are certified by integer cross multiplication in mpq_class.
#include <gmpxx.h>
#include <iostream>
#include <array>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <stdexcept>
#include <string>
using namespace std;
using Q=mpq_class;
using Box=array<pair<long,long>,4>;
static constexpr long S=6553600000L;
static long countLeaf[5]={};
static Q minimum[5]={10,10,10,10,10};
static const Q B(609,1250),K(43,50),F(13167,50000),P(97,400);
void require(bool valid) { if(!valid) throw runtime_error("independent rational verification failed"); }
Q root(const Q &a) {
    require(a>=0);
    if(a==0)return 0;
    const long scale=1000000000000L;
    Q y(static_cast<long>(sqrt(a.get_d())*scale)+2,scale);
    y.canonicalize();
    require(y>0 && y*y>=a);
    return y;
}
struct Part {
    Q l,r,c,k,w;
    void init(Q h,Q p,Q d) {
        c=K*(1+p)-Q(1,25);
        Q t=1-Q(93,400)*(1-h)+Q(43,25)*p;
        k=(root(t*t+d)-t)/2;
        w=(r+l)/2;
        require(k>=0);
    }
    // For a concave F_nu, the tangent has slope nu-2y/3, intercept y^2/3.
    Q support(const Q &a) const {
        Q nu=0;
        if(k>0) {
            nu=(3*a/k-w)/2;
            if(nu<0)nu=0;
            if(nu>k)nu=k;
        }
        Q y=min(nu,w),s=c-nu+2*y/3;
        Q u=l*(s-F*l),v=r*(s-F*r);
        Q fee=0;
        if(k>0)fee=a*(1-nu/k);
        return min(u,v)-y*y/3-fee;
    }
};
Q readq(long n){Q a(n,S);a.canonicalize();return a;}
Q check(int kind,Box I) {
    Q h=readq(I[0].first),H=readq(I[0].second),p=readq(I[1].first),Pmax=readq(I[1].second);
    Part x,z;
    x.l=readq(I[2].first);x.r=min(Q(1+Pmax),readq(I[2].second));
    z.l=readq(I[3].first);z.r=min(Q(1-p),readq(I[3].second));
    Q d=1-h*h-p*p;
    if(kind==0) {require(d<0||x.l>x.r||z.l>z.r);return 1;}
    require(d>=0&&x.l<=x.r&&z.l<=z.r);
    d*=Q(12117,5000);
    x.init(h,p,d);z.init(h,-Pmax,d);
    Q contact=min(H,root(x.r*z.r));
    Q G=Q(1,2)-Q(9,25)*h+Q(7,100)*contact;
    Q pay=P*p*p,cap=B*H*H;
    if(kind==2||kind==3) {
        return pay-2*G*contact+x.support(cap)+z.support(cap);
    }
    Q A=x.c-F*x.r;
    require(A>0);
    // Invert the positive diagonal scale before testing the 2x2 Schur complement.
    for(int i=0;i<4;i++){
        Q b=B,j=0,offset=0,fee=0;
        if(kind==1){
            j=i==3?B:Q(3,20)*i;
            b-=j;fee=j*H*H;
        }else{
            j=Q(i+1,8);j.canonicalize();b*=1-j;
            Q nu=j*z.k,y=min(nu,z.w);
            offset=nu-2*y/3;fee=y*y/3;
        }
        Q base=pay-fee;
        if(base<0&&z.l==0)continue;
        Q boost=2;
        if(base<0)boost=base/z.l;
        else if(z.r>0)boost=min(Q(2),Q(base/z.r));
        Q D=z.c-F*z.r-offset+boost;
        Q det=A*D-G*G;
        if(D<=0||det<=0)continue;
        Q l=1-B*D*(1-p)/det, r=1-b*A*(1+Pmax)/det;
        Q gap=l*r-B*b*(G*H)*(G*H)/(det*det);
        if(l>0&&r>0&&gap>0)return gap;
    }
    return -1;
}
void walk(Box box,int depth){
    require(depth<=42);
    int b=cin.get();
    if(b=='('){
        int idx=0;long width=0;
        for(int i=0;i<4;i++){
            long t=box[i].second-box[i].first;
            if(t>width){width=t;idx=i;}
        }
        require(width>1);
        Box right=box;
        right[idx].first=box[idx].second=box[idx].first+width/2;
        walk(box,depth+1);walk(right,depth+1);require(cin.get()==')');return;
    }
    int rule=b-'0';require(0<=rule&&rule<=4);
    Q gap=check(rule,box);
    if(gap<=0) {
        cerr<<"rule "<<rule<<" failed ";
        for(auto e:box)cerr<<e.first<<".."<<e.second<<" ";
        cerr<<endl;require(false);
    }
    minimum[rule]=min(gap,minimum[rule]);
    ++countLeaf[rule];
}
int main(){
    try{
        ios::sync_with_stdio(false);
        cin.tie(nullptr);
        walk({{{0,S},{0,S},{0,2*S},{0,S}}},0);
        require(cin.get()==EOF);
        for(int k=0;k<=4;k++)cout<<"independent "<<k<<" count "<<countLeaf[k]<<" minimum "<<minimum[k]<<"\n";
    }catch(const exception &e){cerr<<e.what()<<"\n";return 1;}
}
