#if defined(NDEBUG) || defined(__FAST_MATH__)
#error Strict IEEE arithmetic and assertions required
#endif
#include <cfloat>
#include <limits>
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

FILE *ledger;
struct I {double hi, neg;};
inline I scale(I z,double lo,double hi,bool s) {
    if(s)swap(z.hi,z.neg);
    return {z.hi*(z.hi<0?lo:hi),z.neg*(z.neg<0?lo:hi)};
}
// Each monomial depends on a subset of free endpoint choices. Sum by that subset.
long long evaluations, corners;
double scores(const Cell& box,const int *free,int m,double *v){
    assert(m==6);
    struct Power {double lo,hi;bool sign;};
    Power p[7][7][2];
    unsigned bit[7]={};
    for(int j=0;j<m;j++)bit[free[j]]=1u<<j;
    for(int j=0;j<7;j++)for(int a=0;a<2;a++){
        double u=(a?box.hi:box.lo)[j];
        double x=abs(u),h=1,l=1;
        for(int k=0;k<=6;k++){
            p[j][k][a]={l,h,bool((u<0)&&(k&1))};h*=x;l=downprod(l,x);
        }
    }
    double sum[2][64][64]={};
    for(auto& t:terms){
        unsigned pat=0,ids[64]={0};
        I z[64];
        z[0]={t.h,-t.l}; int n=1;
        for(int j=0;j<7;j++){
            int k=t.k[j]; if(k==0)continue;
            if(bit[j]==0){assert(abs(box.hi[j])==1);if(p[j][k][0].sign)for(int a=0;a<n;a++)swap(z[a].hi,z[a].neg);continue;}
            auto l=p[j][k][0],r=p[j][k][1];
            for(int a=0;a<n;a++){
                ids[n+a]=ids[a]|bit[j];
                z[n+a]=scale(z[a],r.lo,r.hi,r.sign);
                z[a]=scale(z[a],l.lo,l.hi,l.sign);
            }
            n*=2;pat|=bit[j];
        }
        evaluations+=n;
        for(int a=0;a<n;a++)sum[t.R][pat][ids[a]]+=z[a].hi;
    }
    double high=-1e90;
    corners+=64;
    for(int a=0;a<64;a++){
        double c=0,r=0;
        for(int u=0;u<64;u++){c+=sum[0][u][u&a];r+=sum[1][u][u&a];}
        auto sq=[&](int j){return p[j][2][!!(a&bit[j])].hi;};
        v[a]=c+max(0.,r)*sqrt(sq(2)+sq(3))*sqrt(sq(5)+sq(6));
        assert(isfinite(v[a]));high=max(high,v[a]);
    }
    return high;
}
Cell weakest{};
long dropped=0;
int maxdepth=0;
void visit(Cell box,int depth=0){
    visited++;maxdepth=max(depth,maxdepth);
    if(depth>=70){for(int i=0;i<7;i++)printf(" %.10f",box.lo[i]);puts("");fflush(stdout);abort();}
    const auto& a=box.lo; const auto& b=box.hi;
    for(int j:{3,6})
        if(max(a[j],-b[j])>L*b[j-1]){fputc('x',ledger);dropped++;return;}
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
    double e=sqrt(p[2][2]+p[3][2]),h=sqrt(p[5][2]+p[6][2]),err=tail*p[0][5];
    for(int i=0;i<7;i++){
        U[i]+=r2[i]*e*h;
        if(i==2||i==3)U[i]+=2*r1[i]*h;
        if(i==5||i==6)U[i]+=2*r1[i]*e;
        U[i]=max(0.,U[i])*width[i]*width[i]/8;
        err+=U[i];
    }
    double v[64];
    double high=scores(box,free,m,v);
    if(high+err < -0x1p-17){
        fputc('+',ledger);
        if(high+err>worst){weakest=box;worst=high+err;} proved++; return;
    }
    int i=-1;
    double best=-1;
    for(int j=0;j<m;j++){
        double sc=3*U[free[j]];
        if(high+tail*p[0][5]>=-0x1p-17)
            for(int t=0;t<(1<<m);t++)sc=max(sc,0.5*abs(v[t]-v[t^(1<<j)]));
        if(depth%8==7)sc=width[free[j]];
        if(sc>best){best=sc;i=free[j];}
    }
    assert(i>=0);
    double md=(a[i]+b[i])/2;
    assert(a[i]<md && md<b[i]);
    Cell u=box,w=box;
    u.hi[i]=w.lo[i]=md;
    fputc('0'+i,ledger);visit(u,depth+1);visit(w,depth+1);
}
int main(int argc,char **argv){
    assert(argc==2);
    static_assert(FLT_EVAL_METHOD==0 && DBL_MANT_DIG==53 && numeric_limits<double>::is_iec559);
    ledger=fopen(argv[1],"w");assert(ledger);

    int n;
    double tmp;
    assert(scanf("%d%lf%lf",&n,&tmp,&tail)==3&&tail>0);
    for(int k=0;k<n;k++){
        Term t;
        assert(scanf("%d",&t.R)==1&&(t.R==0||t.R==1));
        for(int& j:t.k)assert(scanf("%d",&j)==1&&0<=j&&j<=6);
        assert(scanf("%lf%lf",&t.l,&t.h)==2&&t.l<=t.h);
        if(!t.R){double l=t.l;t.l=-t.h;t.h=-l;}
        terms.push_back(t);
    }
    assert(!fesetround(FE_UPWARD));
    volatile double one=1.,tiny=0x1p-60;
    assert(one+tiny>one&&one-tiny==one&&sqrt(one+tiny)>one);
    volatile double smallest=0x1p-1022,half=.5;assert(smallest*half>0);
    for(int face:{-1,1,2}){
        Cell b={{0,-1,0,-L,-1,0,-L},{1,1,1,L,1,1,L}};
        b.lo[abs(face)]=b.hi[abs(face)]=face<0?-1:1;
        visit(b);
    }
    assert(fclose(ledger)==0);
    assert(proved>0&&worst<0&&visited==2*(proved+dropped)-3);
    assert(!fetestexcept(FE_OVERFLOW|FE_INVALID|FE_DIVBYZERO));
    printf("pruned %ld depth %d corners %lld distinct-monomial-evals %lld\n",dropped,maxdepth,corners,evaluations);
    printf("weak");for(double x:weakest.lo)printf(" %a",x);for(double x:weakest.hi)printf(" %a",x);puts("");
    printf("cells %ld accepted %ld worst upper %a\n",visited,proved,worst);
}
