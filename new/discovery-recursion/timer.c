#include <stdio.h>
#include <stdint.h>
#include <time.h>
#include <assert.h>
typedef uint64_t U;
#include "body.h"
typedef void(*Fn)(const U*,U*);
Fn fn[]={guard,joint,block,cascade};
U a[32][58],b[32][39],seed=47119413;
U next(){seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;return seed;}
double now(){struct timespec t;clock_gettime(CLOCK_MONOTONIC_RAW,&t);return 1e9*t.tv_sec+t.tv_nsec;}
int main(){
 for(int i=0;i<32;i++)for(int j=0;j<58;j++)a[i][j]=next();
 for(int i=0;i<16;i++){
   U x[10]={},y[8];
   for(int j=0;j<10;j++)for(int k=0;k<64;k++)x[j]|=(U)(((i*64+k)>>j)&1)<<k;
   for(int t=0;t<2;t++){
      fn[t](x,y);for(int k=0;k<64;k++){
       int r=0;for(int j=0;j<8;j++)r|=(y[j]>>k&1)<<j;
       assert(r==(t?jointref:guardref)[i*64+k]);}
   }
 }
 // Random matched nonzero words and every single-bit intervention.
 for(int t=2;t<4;t++)for(int i=0;i<1000;i++){
   U l[58]={},r[58]={},x[39],y[39],nz=0,v=0;
   for(int j=0;j<29;j++)nz|=(l[j]=r[29+j]=(i<29?-(U)(i==j):next()));
   fn[t](l,x);fn[t](r,y);
   for(int j=0;j<29;j++)assert(x[j]==y[j] && x[j]==l[j]);
   for(int j=29;j<39;j++)v|=x[j]^y[j];
   assert(v==nz);
 }
 // Construct valid two-arm words independently in each lane.
 U z[32][58];
 for(int i=0;i<32;i++){U arm=next();for(int j=0;j<58;j++)z[i][j]=a[i][j]&(j<29?arm:~arm);}
 for(int t=-2;t<12;t++){
    double val[4];
    for(int j=0;j<4;j++){
      int f=(j+t+4)%4;Fn call=fn[f];U (*s)[58]=f<2?a:z;
      int n=262144;
      double start=now();
      for(int i=0;i<n;i++)call(s[i&31],b[i&31]);
      val[f]=(now()-start)/n;
    }
    if(t>=0)printf("%.8f %.8f %.8f %.8f\n",val[0],val[1],val[2],val[3]);
 }
}
