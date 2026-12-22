// Adjoint wave, using angular cosine modes and centered meridional differences.
// The sampled displacement differences give time integrals of the receiver velocity.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

struct NativeSite { int ix; std::array<double,6> mass; };
struct CollarSite { int ix; double weight; };
struct Row { int start, end; };
int main(int argc,char** argv){
  if(argc!=4 && argc!=12) return 1;
  bool forward=argc==12;
  std::array<double,6> coefficients{};
  std::array<double,16> reference{};
  if(forward){
    std::ifstream file(argv[4]); std::string line; std::getline(file,line);
    for(double &level:reference){
      if(!std::getline(file,line)) return 4;
      level=std::stod(line.substr(line.rfind(',')+1));
    }
    for(int k=0;k<6;++k) coefficients[k]=std::stod(argv[6+k]);
  }
  int n=std::atoi(argv[1]), maxmode=std::atoi(argv[2]), rate=std::atoi(argv[3]);
  if(n%64 || rate%512 || n<=0 || rate<1) return 2;
  const double h=1./n, dt=1./rate, step2=dt*dt, courant2=step2*n*n;
  int lo=n/64, hi=19*n/32, stride=hi-lo+1, cells=stride*stride;
  if(courant2*(8.+double(maxmode*maxmode)/(lo*lo))>=4.) return 3;
  const double g=.25, volume=19./262144., width=M_PI/2;
  std::vector<double> prev((maxmode+1)*cells), curr(prev), next(prev);
  std::vector<double> radial(stride), potential((maxmode+1)*stride), angular(maxmode+1);
  std::vector<NativeSite> native;
  std::vector<CollarSite> collar;
  std::vector<Row> rows;
  double alphaNorm=sqrt(2*width/3);
  for(int m=0;m<=maxmode;++m){
    double a=m?2*(1-cos(m*width))/(width*m*m*sqrt(M_PI)*alphaNorm):
               width/(sqrt(2*M_PI)*alphaNorm);
    angular[m]=a*a;
    for(int i=lo+1;i<hi;++i) potential[m*stride+i-lo]=courant2*m*m/(double(i)*i);
  }
  for(int j=lo+2;j<hi;++j){
    int start=(j-lo)*stride;
    rows.push_back({start+1,start+j-lo});
    for(int i=lo+1;i<j;++i){
      double r=i*h,D=j*h;
      radial[i-lo]=courant2/(2*i);
      int ix=start+i-lo;
      if(j>=19*n/64 && j<=5*n/16 && j-i<=n/64){
        double edgeD=(j==19*n/64 || j==5*n/16)?.5:1.;
        double edgeR=(j-i==n/64)?.5:1.;
        collar.push_back({ix,edgeD*edgeR/sqrt(volume)});
      }
      NativeSite site{ix,{}}; int k=0; bool has=false;
      for(int s=6;s<=8;++s) for(int t=s+1;t<=9;++t){
        double u=s/16.,v=t/16.,d=v-u;
        double raw=std::max(0.,1.-(fabs(r-u)+fabs(D-u))/d)
                  +std::max(0.,1.-(fabs(r-v)+fabs(D-v))/d);
        site.mass[k++]=raw*r*h*h/sqrt(d*d*((u+v)/6-d/20));
        has|=raw>0;
      }
      if(has) native.push_back(site);
    }
  }
  double qp=-dt, qc=0;
  // q(0)=0 and q'(0)=1. Initialize q(-dt) through cubic order.
  qp+=dt*dt*dt/6;
  for(int m=0;m<=maxmode;++m) for(const auto& p:collar)
    prev[m*cells+p.ix]=-g*p.weight*dt*dt*dt/6;
  if(forward){
    qp=0;
    std::fill(prev.begin(),prev.end(),0.);
    // Centered initial velocity. The start-up truncation is second order.
    for(const auto& p:native){
      double value=0;
      for(int k=0;k<6;++k) value+=p.mass[k]*coefficients[k];
      value/=h*h*((lo+p.ix%stride)*h);
      for(int m=0;m<=maxmode;++m) prev[m*cells+p.ix]=-dt*value;
    }
  }
  long double plus=0,minus=0;
  for(int tick=0;tick<=rate/4;++tick){
    if(!forward && (tick==0 || tick==rate/512 || tick%(rate/64)==0)){
      std::array<double,6> data{};
      for(const auto& p:native){
        double u=0;
        for(int m=0;m<=maxmode;++m) u+=angular[m]*curr[m*cells+p.ix];
        for(int k=0;k<6;++k) data[k]+=u*p.mass[k];
      }
      std::printf("%.14g",tick*dt);
      for(double x:data) std::printf(",%.16g",x);
      std::puts("");
    }
    if(tick==rate/4) break;
    double back=0;
    for(int m=0;m<=maxmode;++m){
      if(angular[m]<1e-24) continue;
      const double *now=&curr[m*cells], *last=&prev[m*cells]; double *out=&next[m*cells];
      for(const auto& row:rows){
        const double *bias=radial.data()+1,*pot=potential.data()+m*stride+1;
        for(int i=row.start;i<row.end;++i,++bias,++pot){
          out[i]=(2.-4*courant2-*pot)*now[i]-last[i]+courant2*
                 (now[i-1]+now[i+1]+now[i-stride]+now[i+stride])+*bias*(now[i+1]-now[i-1]);
        }
      }
      for(const auto& p:collar){
        double r=(lo+p.ix%stride)*h;
        out[p.ix]+=step2*g*qc*p.weight;
        back+=angular[m]*p.weight*now[p.ix]*r*h*h;
      }
    }
    double qn=2*qc-qp+step2*(g*back-qc);
    if(forward && tick>=rate/512){
      double velocity=(qn-qc)/dt, level=reference[tick/(rate/64)];
      plus+=.5L*(velocity+level)*(velocity+level)*dt;
      minus+=.5L*(velocity-level)*(velocity-level)*dt;
    }
    qp=qc; qc=qn; prev.swap(curr); curr.swap(next);
  }
  if(forward) std::printf("%s,%.16Lg,%.16Lg,%.16Lg\n",argv[5],plus*512/127,minus*512/127,(plus-minus)*256/127);
}
