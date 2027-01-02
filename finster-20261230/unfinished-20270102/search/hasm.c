/* H += c * [ tr(E_k X E_l Y) ] for svec bases E_k (n), E_l (m): X = A_t' Z A_u (n x m), Y = A_u' W A_t (m x n) ; pairs p<=q */
#include <math.h>
void add(double*H,long N,long ok,long ol,int n,int m,const double*X,const double*Y,double c){ const double r=sqrt(2.);
  #pragma omp parallel for schedule(dynamic,8)
  for(int p=0;p<n;p++){ long k=ok+(long)p*n-(long)p*(p-1)/2-p; /* index of (p,q) = base + q-p + ... upper-tri row major */
    for(int q=p;q<n;q++){ long kk=ok+((long)p*(2*n-p-1))/2+q; double a=(p==q)?.5:1/r; double*h=H+kk*N+ol; long l=0; const double*Xq=X+(long)q*m,*Xp=X+(long)p*m;
      for(int u=0;u<m;u++){ const double*Yu=Y+(long)u*n; double xqu=Xq[u],xpu=Xp[u],yup=Yu[p],yuq=Yu[q]; const double*Yv; 
        h[l]+=c*a*2*.5*(xqu*yup+xpu*yuq); l++;
        double ca=c*a/r; for(int v=u+1;v<m;v++){ Yv=Y+(long)v*n; h[l]+=ca*(xqu*Yv[p]+xpu*Yv[q]+Xq[v]*yup+Xp[v]*yuq); l++; } } } } }
