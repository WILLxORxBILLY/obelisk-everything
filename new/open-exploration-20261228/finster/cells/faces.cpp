// Directed binary64 upper bounds on the NEGATIVE of the divided slack.
// Compile with strict dynamic rounding, no contraction, assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdio>
#include <vector>
using namespace std;
using Vec=array<double,7>;
struct Cell{Vec lo,hi;};
struct Term {int R; int k[7]; double l,h;};
vector<Term> terms;
double tail, worst=-1e10;
long visited,proved;
constexpr double L=1+1./1024;
inline double downprod(double a,double b){return -((-a)*b);}

double cost(const Vec& x){
    double p[7][7],q[7][7];
    for(int j=0;j<7;j++){
        p[j][0]=q[j][0]=1;
        for(int i=1;i<=6;i++){
            p[j][i]=p[j][i-1]*abs(x[j]);
            q[j][i]=downprod(q[j][i-1],abs(x[j]));
        }
    }
    double c[2]={};
    for(const auto& t:terms){
        bool neg=false;
        for(int j=0;j<7;j++)neg^=(t.k[j]&1)&&(x[j]<0);
        double z=neg?-t.l:t.h;
        auto a=z<0?q:p;
        for(int j=0;j<7;j++)z*=a[j][t.k[j]];
        c[t.R]+=z;
    }
    return c[0]+max(0.,c[1])*sqrt(p[2][2]+p[3][2])*sqrt(p[5][2]+p[6][2]);
}
void visit(Cell box,int depth=0){
    visited++;
    assert(depth<108);
    const auto& a=box.lo; const auto& b=box.hi;
    for(int j:{3,6})
        if(max(a[j],-b[j])>L*b[j-1])return;
    // For a lower bound on f use interpolation with an upper bound on -cost''.
    double p[7][7],width[7];
    int free[7],m=0;
    for(int i=0;i<7;i++){
        width[i]=b[i]-a[i];
        if(width[i]>0)free[m++]=i;
        p[i][0]=1;
        for(int k=1;k<=6;k++)p[i][k]=p[i][k-1]*max(abs(a[i]),abs(b[i]));
    }
    Vec U={},r1={},r2={};
    for(const auto& t:terms){
        double z=max(-t.l,t.h);
        for(int i=0;i<7;i++){
            if(!t.k[i]||!width[i])continue;
            if(t.R){
                double d=z*t.k[i];
                for(int j=0;j<7;j++)d*=p[j][t.k[j]-(j==i)];
                r1[i]+=d;
            }
            if(t.k[i]<2)continue;
            if(!t.R && !t.k[0]){U[i]+=-2*t.l;continue;}
            double d=z*t.k[i]*(t.k[i]-1);
            for(int j=0;j<7;j++)d*=p[j][t.k[j]-2*(j==i)];
            if(t.R)r2[i]+=d;
            else U[i]+=d;
        }
    }
    double e=sqrt(p[2][2]+p[3][2]),h=sqrt(p[5][2]+p[6][2]),err=tail;
    for(int i=0;i<7;i++){
        U[i]+=r2[i]*e*h;
        if(i==2||i==3)U[i]+=2*r1[i]*h;
        if(i==5||i==6)U[i]+=2*r1[i]*e;
        U[i]=max(0.,U[i])*width[i]*width[i]/8;
        err+=U[i];
    }
    double v[128],high=-1e100;
    for(int t=0;t<(1<<m);t++){
        Vec x=a;
        for(int j=0;j<m;j++)if(t>>j&1)x[free[j]]=b[free[j]];
        v[t]=cost(x); assert(isfinite(v[t]));
        high=max(high,v[t]);
    }
    if(high+err < -0x1p-17){
        worst=max(worst,high+err); proved++; return;
    }
    int i=-1;
    double best=-1;
    for(int j=0;j<m;j++){
        double sc=3*U[free[j]];
        if(high+tail>=-0x1p-17)
            for(int t=0;t<(1<<m);t++)sc=max(sc,0.5*abs(v[t]-v[t^(1<<j)]));
        if(depth%8==7)sc=width[free[j]];
        if(sc>best){best=sc;i=free[j];}
    }
    assert(i>=0);
    double md=(a[i]+b[i])/2;
    assert(a[i]<md && md<b[i]);
    Cell u=box,w=box;
    u.hi[i]=w.lo[i]=md;
    visit(u,depth+1);visit(w,depth+1);
}
int main(){
    int n;
    double tmp;
    assert(scanf("%d%lf%lf",&n,&tmp,&tail)==3&&tail>0);
    for(int k=0;k<n;k++){
        Term t;
        assert(scanf("%d",&t.R)==1);
        for(int& j:t.k)assert(scanf("%d",&j)==1&&0<=j&&j<=6);
        assert(scanf("%lf%lf",&t.l,&t.h)==2&&t.l<=t.h);
        if(!t.R){double l=t.l;t.l=-t.h;t.h=-l;}
        terms.push_back(t);
    }
    assert(!fesetround(FE_UPWARD));
    volatile double one=1.,tiny=0x1p-60;
    assert(one+tiny>one&&one-tiny==one);
    for(int face:{-1,1,2}){
        Cell b={{0,-1,0,-L,-1,0,-L},{1,1,1,L,1,1,L}};
        b.lo[abs(face)]=b.hi[abs(face)]=face<0?-1:1;
        visit(b);
    }
    assert(proved>0&&worst<0);
    printf("cells %ld accepted %ld worst upper %a\n",visited,proved,worst);
}
