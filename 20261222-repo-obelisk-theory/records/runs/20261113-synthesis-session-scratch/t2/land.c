/* land.c -- landing weights of each place of the trunk's lattice onto the n bands of the cone's surface, under four landing rules.
   Scratch. Lattice as in the records' encoding: places (i, j), 0 <= j <= i < n; cell y in [i/n,(i+1)/n], z in [j/n,(j+1)/n], z < y;
   place weight y dy dz (ring volume, constants dropped); band k: surface radius in [k/n,(k+1)/n].
   Rules: T two points (half at radius band i, half at radius band j; all at band i for a surface place);
          S slice shadow: rays even in angle between straight across and straight down, in the plane through the centre line;
          P patch shadow: spread evenly over the area of the lit band of surface between radii z and y;
          C cone shadow in 3-D: point emitter, right-angle cone about the normal to the surface, even per solid angle.
   Output: one line per place: i j count  then n weights for S, n for P, n for C (C may sum to less than 1: the rest misses the surface). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static unsigned long long st = 88172645463325252ULL;
static double U(void){ st ^= st<<13; st ^= st>>7; st ^= st<<17; return (st>>11)*(1.0/9007199254740992.0); }
static double land3(double x,double y,double z,double dx,double dy,double dz){
  double a=dx*dx+dy*dy-dz*dz, b=2*(x*dx+y*dy-z*dz), c=x*x+y*y-z*z, t=-1;
  if (fabs(a)<1e-14){ if (fabs(b)>1e-14){ double t0=-c/b; if(t0>1e-12 && z+t0*dz>=0) t=t0; } }
  else { double D=b*b-4*a*c; if (D>=0){ double q=sqrt(D), t1=(-b-q)/(2*a), t2=(-b+q)/(2*a);
      double lo=fmin(t1,t2), hi=fmax(t1,t2);
      if (lo>1e-12 && z+lo*dz>=0) t=lo; else if (hi>1e-12 && z+hi*dz>=0) t=hi; } }
  if (t<0) return -1; return z+t*dz;
}
int main(int argc,char**argv){
  int n = argc>1 ? atoi(argv[1]) : 6; int G = argc>2 ? atoi(argv[2]) : 24; int R = argc>3 ? atoi(argv[3]) : 200;
  double c45 = 1/sqrt(2.0), h = 1.0/n;
  double *S = malloc(sizeof(double)*n), *P = malloc(sizeof(double)*n), *C = malloc(sizeof(double)*n);
  for (int i=0;i<n;i++) for (int j=0;j<=i;j++){
    for (int k=0;k<n;k++){ S[k]=P[k]=C[k]=0; } double W=0;
    for (int gy=0; gy<G; gy++) for (int gz=0; gz<G; gz++){
      double y = (i + (gy+0.5)/G)*h, z = (j + (gz+0.5)/G)*h; if (z >= y) continue;
      double w = y; W += w; double d = y - z, m = 0.5*(y+z);
      for (int k=0;k<n;k++){ double s1 = fmax(z, k*h), s2 = fmin(y, (k+1)*h); if (s2 <= s1) continue;
        S[k] += w*(2/M_PI)*(atan(2*(s2-m)/d) - atan(2*(s1-m)/d));
        P[k] += w*(s2*s2 - s1*s1)/(y*y - z*z); }
      for (int r=0;r<R;r++){
        double ax[3]={-c45,0,c45}, e1[3]={0,1,0}, e2[3]={ax[1]*e1[2]-ax[2]*e1[1], ax[2]*e1[0]-ax[0]*e1[2], ax[0]*e1[1]-ax[1]*e1[0]};
        double ct = 1 - U()*(1-c45), sn = sqrt(1-ct*ct), be = 2*M_PI*U(); double dd[3];
        for (int q=0;q<3;q++) dd[q] = ct*ax[q] + sn*(cos(be)*e1[q] + sin(be)*e2[q]);
        double s = land3(y, 0, z, dd[0], dd[1], dd[2]);
        if (s >= 0 && s < 1){ int k = (int)(s*n); if (k >= n) k = n-1; C[k] += w/R; }
      }
    }
    printf("%d %d %.12g", i, j, W*h*h/((double)G*G));
    for (int k=0;k<n;k++) printf(" %.10g", S[k]/W);
    for (int k=0;k<n;k++) printf(" %.10g", P[k]/W);
    for (int k=0;k<n;k++) printf(" %.10g", C[k]/W);
    printf("\n");
  }
  return 0;
}
