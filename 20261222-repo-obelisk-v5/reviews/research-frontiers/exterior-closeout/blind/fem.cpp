// Independent forward P1 finite elements, with radial volume measure and lumped mass.
// Initial velocity supplied through stdin. Outputs two averaged physical mixer powers.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using Field=std::vector<double>;
struct Vertex {int i,j;};
struct Point {
  double mass=0, angular=0, aperture=0, load=0;
  double left=0,right=0,down=0,up=0,diag=0;
};
struct Mesh {
  int n,lower,upper,side,count;
  std::vector<Point> point;
  std::vector<std::pair<int,double>> port;
  std::array<double,6> coeff;
  int index(Vertex v) const {return (v.j-lower)*side+(v.i-lower);}
  bool interior(Vertex v) const {return v.i>lower && v.i<v.j && v.j<upper;}
  double profile(double r,double z) const {
    double value=0;int p=0;
    for(int i=6;i<9;i++) for(int j=i+1;j<=9;j++){
      double s=i/16.,t=j/16.,d=t-s;
      auto peak=[&](double a){return std::max(0.,1-(fabs(r-a)+fabs(z-a))/d);};
      value+=coeff[p++]*(peak(s)+peak(t))/sqrt(d*d*((s+t)/6-d/20));
    }
    return value;
  }
  Mesh(int size,std::array<double,6> c):n(size),lower(n/64),upper(5*n/8),side(upper-lower+1),
      count(side*side),point(count),coeff(c) {
    for(int j=lower;j<upper;j++) for(int i=lower;i<=j;i++){
      Vertex a{i,j},b{i+1,j},d{i,j+1},e{i+1,j+1};
      if(i<j) triangle({a,b,e});
      triangle({a,e,d});
    }
    for(int j=lower+2;j<upper;j++) for(int i=lower+1;i<j;i++){
      int k=index({i,j});auto &s=point[k];
      s.left/=s.mass;s.right/=s.mass;s.down/=s.mass;s.up/=s.mass;
      s.diag=-(s.left+s.right+s.down+s.up);
      s.angular/=s.mass;s.load/=s.mass;
      if(s.aperture>0)port.push_back({k,s.aperture});
    }
  }
  void triangle(const std::array<Vertex,3>& v){
    double area=.5/(n*double(n)),rc=0,zc=0;
    for(auto p:v){rc+=p.i/(3.*n);zc+=p.j/(3.*n);}
    bool W=zc>19./64 && zc<5./16 && zc-rc<1./64;
    double grad[3][2];
    for(int a=0;a<3;a++){
      auto b=v[(a+1)%3],c=v[(a+2)%3];
      grad[a][0]=n*(b.j-c.j);grad[a][1]=n*(c.i-b.i);
    }
    double f[3],rad[3];
    for(int b=0;b<3;b++){
      // Symmetric three-point barycentric quadrature of the initial velocity load.
      rad[b]=rc*.5+.5*v[b].i/n;
      f[b]=profile(rad[b],zc*.5+.5*v[b].j/n);
    }
    for(int a=0;a<3;a++) if(interior(v[a])){
      int ix=index(v[a]);auto &s=point[ix];
      double localmass=area*(3*rc+v[a].i/double(n))/12.;
      s.mass+=localmass;
      if(W)s.aperture+=localmass/sqrt(19./262144);
      for(int b=0;b<3;b++){
        double shape=a==b?2./3:1./6;
        s.load+=area/3*shape*rad[b]*f[b];
        s.angular+=area/3*shape/rad[b];
        if(a==b)continue;
        double weight=-area*rc*(grad[a][0]*grad[b][0]+grad[a][1]*grad[b][1]);
        int diff=index(v[b])-ix;
        if(diff==-1)s.left+=weight;
        if(diff==1)s.right+=weight;
        if(diff==-side)s.down+=weight;
        if(diff==side)s.up+=weight;
      }
    }
  }
};
struct Wave {
  const Mesh& mesh;std::vector<int> mode;std::vector<double> alpha;int q;
  Wave(const Mesh& m,int maximum):mesh(m) {
    double w=acos(-1.)/2, norm=sqrt(2*w/3);
    for(int k=0;k<=maximum;k++){
      if(k>0 && k%4==0)continue;
      mode.push_back(k);
      alpha.push_back(k==0?w/(sqrt(2*acos(-1.))*norm):
                     2*(1-cos(k*w))/(w*k*k*sqrt(acos(-1.))*norm));
    }
    q=mesh.count*mode.size();
  }
  void force(const Field &x,Field &out) const{
    double back=0;
    for(size_t k=0;k<mode.size();k++){
      const double *u=x.data()+k*mesh.count;double *a=out.data()+k*mesh.count;
      for(int j=mesh.lower+2;j<mesh.upper;j++){
        int start=mesh.index({mesh.lower+1,j}),end=mesh.index({j,j});
        for(int i=start;i<end;i++){
          const auto &s=mesh.point[i];
          a[i]=(s.diag-mode[k]*mode[k]*s.angular)*u[i]+s.left*u[i-1]+s.right*u[i+1]
              +s.down*u[i-mesh.side]+s.up*u[i+mesh.side];
        }
      }
      double b=0;
      for(auto [i,integral]:mesh.port){
        a[i]+=.25*alpha[k]*x[q]*integral/mesh.point[i].mass;
        b+=integral*u[i];
      }
      back+=alpha[k]*b;
    }
    out[q]=.25*back-x[q];
  }
};
int main(int argc,char**argv){
  if(argc!=5)return 2;
  int n=atoi(argv[1]),maxmode=atoi(argv[2]),rate=atoi(argv[3]);
  if(n%64 || rate%512)return 2;
  std::array<double,6> c{};for(double &x:c)if(!(std::cin>>x))return 2;
  Mesh m(n,c);Wave w(m,maxmode);int sz=w.q+1;
  Field x(sz),prev(sz),initial(sz),f(sz),ff(sz);
  double dt=1./rate,dt2=dt*dt;
  for(size_t k=0;k<w.mode.size();k++)for(int i=0;i<m.count;i++)
    initial[k*m.count+i]=w.alpha[k]*m.point[i].load;
  w.force(initial,f);
  for(int i=0;i<sz;i++)x[i]=dt*(initial[i]+dt2*f[i]/6);
  std::ifstream ref(argv[4]);std::string line;std::getline(ref,line);
  std::array<double,16> level;
  for(double &y:level){if(!std::getline(ref,line))return 3;y=std::stod(line.substr(line.rfind(',')+1));}
  long double plus=0,minus=0;
  for(int tick=1;tick<rate/4;tick++){
    w.force(x,f);w.force(f,ff);
    for(int i=0;i<sz;i++)prev[i]=2*x[i]-prev[i]+dt2*(f[i]+dt2*ff[i]/12);
    if(tick>=rate/512){
      long double v=(prev[w.q]-x[w.q])/dt, r=level[tick/(rate/64)];
      plus+=(v+r)*(v+r)*dt/2;minus+=(v-r)*(v-r)*dt/2;
    }
    x.swap(prev);
  }
  std::printf("%.19Lg %.19Lg\n",plus*512/127,minus*512/127);
}
