// My own recount. Start: a0 of x, b0 of y, c0 of z. One act at a time, even odds.
// Follow ONE marked ordered comparison that is ready at the start, making a 'mark' kind (here [y,x] or the like: always makes an x+y).
// state (a,b) ; c = N-a-b. ready into kind: x: 2bc-(a-a0) ; y: 2ac-(b-b0); z: 2ab-(c-c0). mass w = P(state & marked not done)
// also returned: upper bound on what is still to come: sum 1/kmin over later acts, by the least k seen at that size.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
int main(int argc,char**argv){int a0=atoi(argv[1]),b0=atoi(argv[2]),c0=atoi(argv[3]),L=atoi(argv[4]);int W=a0+L+2,V=b0+L+2;
 long double*w=calloc((size_t)W*V,sizeof*w),*z=calloc((size_t)W*V,sizeof*w);w[(size_t)a0*V+b0]=1;long double tot=1,later=0;
 for(int n=0;n<L;n++){memset(z,0,(size_t)W*V*sizeof*w);int N=a0+b0+c0+n;long double nt=0,hit=0;
  for(int a=a0;a<=a0+n;a++)for(int b=b0;a+b<=a0+b0+n;b++){long double p=w[(size_t)a*V+b];if(p==0)continue;long double c=N-a-b,X=2*b*c-(a-a0),Y=2.0L*a*c-(b-b0),Z=2.0L*a*b-(c-c0),k=X+Y+Z;
   z[(size_t)(a+1)*V+b]+=p*X/k;z[(size_t)a*V+b+1]+=p*Y/k;z[(size_t)a*V+b]+=p*(Z-1)/k;hit+=p/k;}
  long double*t=w;w=z;z=t;tot-=hit;later=hit*(n+1);
  if(n+1==1||n+1==2||n+1==3||n+1==10||n+1==100||n+1==700||n+1==900||n+1==L)printf("start %d,%d,%d after %5d acts: not made %.6Lf ; hit this act*n (tail guess) %.6Lf => limit about %.6Lf\n",a0,b0,c0,n+1,tot,later,tot-later);}
}
