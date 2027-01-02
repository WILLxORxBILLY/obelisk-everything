// one x, one y. One act at a time, each ready comparison equally likely. Exact chance that [y,x] is still not made after n acts.
// state (a,b), c = n+2-a-b. ready for x: 2bc+1-a, for y: 2ac+1-b, for x+y: 2ab-c (start 1,1,0)
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
int main(){ int L=900; double *w=calloc((L+4)*(L+4),8),*z=calloc((L+4)*(L+4),8); 
#define I(a,b) ((a)*(L+4)+(b))
 w[I(1,1)]=1; double worst=0;
 for(int n=0;n<L;n++){ memset(z,0,(L+4)*(L+4)*8); double tot=0, minr=1e300;
  for(int a=1;a<=n+1;a++)for(int b=1;a+b<=n+2;b++){ double p=w[I(a,b)]; if(p==0)continue; double c=n+2-a-b, rx=2*b*c+1-a, ry=2*a*c+1-b, rz=2.0*a*b-c, k=rx+ry+rz; if(k<minr)minr=k;
   z[I(a+1,b)]+=p*rx/k; z[I(a,b+1)]+=p*ry/k; z[I(a,b)]+=p*(rz-1)/k; }
  double*t=w;w=z;z=t; for(int i=0;i<(L+4)*(L+4);i++)tot+=w[i];
  if(n==0||n==1||n==9||n==99||n==299||n==899)printf("after %4d acts: still not made with chance %.6f   least number ready there %.0f, over n^1.5: %.3f\n",n+1,tot,minr,minr/pow(n+1,1.5)); }
}
