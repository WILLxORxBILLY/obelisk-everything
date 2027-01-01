#include <stdio.h>
#include <time.h>
#include <stdint.h>
#define FN __attribute__((noinline,noclone)) unsigned

FN old(unsigned x) {unsigned v0=0, v1=1;
unsigned v2=(x>>0)&1;
unsigned v3=(x>>1)&1;
unsigned v4=(x>>2)&1;
unsigned v5=(x>>3)&1;
unsigned v6=(x>>4)&1;
unsigned v7=(x>>5)&1;
unsigned v8=(x>>6)&1;
unsigned v9=(x>>7)&1;
unsigned v10=(x>>8)&1;
unsigned v11=(x>>9)&1;
unsigned v12=v1^v11;
unsigned v13=v11^v12;
unsigned v14=v10&v13;
unsigned v15=v11^v14;
unsigned v16=v1^v12;
unsigned v17=v10&v16;
unsigned v18=v1^v17;
unsigned v19=v15^v18;
unsigned v20=v9&v19;
unsigned v21=v15^v20;
unsigned v22=v18^v21;
unsigned v23=v8&v22;
unsigned v24=v21^v23;
unsigned v25=v1^v10;
unsigned v26=v18^v25;
unsigned v27=v9&v26;
unsigned v28=v18^v27;
unsigned v29=v18^v28;
unsigned v30=v8&v29;
unsigned v31=v18^v30;
unsigned v32=v24^v31;
unsigned v33=v7&v32;
unsigned v34=v24^v33;
unsigned v35=v5&v34;
unsigned v36=v34^v35;
unsigned v37=v4&v36;
unsigned v38=v3&v37;
unsigned v39=v37^v38;
unsigned v40=v2&v39;
unsigned v41=v10&v11;
unsigned v42=v11^v41;
unsigned v43=v5&v42;
unsigned v44=v42^v43;
unsigned v45=v4&v44;
unsigned v46=v3&v45;
unsigned v47=v45^v46;
unsigned v48=v2&v47;
return v40|(v48<<1);}
FN fresh(unsigned x) {unsigned v0=0, v1=1;
unsigned v2=(x>>0)&1;
unsigned v3=(x>>1)&1;
unsigned v4=(x>>2)&1;
unsigned v5=(x>>3)&1;
unsigned v6=(x>>4)&1;
unsigned v7=(x>>5)&1;
unsigned v8=(x>>6)&1;
unsigned v9=(x>>7)&1;
unsigned v10=(x>>8)&1;
unsigned v11=(x>>9)&1;
unsigned p=(v3^v10)&v11;
unsigned g=(v7^v10^p)&(v8^v9^v11^p);
unsigned y=(v4^v7^v8^v9^v10^v11^g)&(v3^v4^v5^v9^v10);
unsigned z=(v2^v3^v5^v11^y)&(v1^v2^v4^v11^p);
return (v11^p^z)|((p^v11)<<1);}
static unsigned keys[]={3,5,6,7,9,10,11,12,13,14,19,21,22,23,25,26,27,28,29,30,35,37,38,39,41,42,43,44,45,46,51,53,54,55,57,58,59,60,61,62,67,69,70,71,73,74,75,76,77,78,83,85,86,87,89,90,91,92,93,94,99,101,102,103,105,106,107,108,109,110,115,117,118,119,121,122,123,124,125,126,131,133,134,137,139,140,142,147,149,150,153,155,156,158,163,165,166,169,171,172,174,179,181,182,185,187,188,190,195,197,198,201,203,204,206,211,213,214,217,219,220,222,227,229,230,233,235,236,238,243,245,246,249,251,252,254,259,261,262,265,267,268,270,275,277,278,281,283,284,286,291,293,294,297,299,300,302,309,315,318,325,331,334,341,347,350,357,363,366,373,379,382,389,395,398,405,411,414,421,427,430,437,443,446,453,459,462,469,475,478,485,491,494,501,507,510,517,523,526,533,539,542,549,555,558,565,571,574,581,597,613,629,645,661,677,693,709,725,741,757,773,789,805,821,837,853,869,885,901,917,933};
static unsigned answers[]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,0,0,0,0,0,0,3,0,0,3,0,0,3,0,0,3,0,0,3,3,3,3,3,3,3,3,3,3,3,3,0,0,0,0,0,0,0,0,0,0,0};
static unsigned input[65536];
static volatile unsigned sink;
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
int main(void){
 for(int i=0;i<231;i++)if(old(keys[i])!=answers[i]||fresh(keys[i])!=answers[i])return 1;
 uint32_t seed=7283;
 for(int i=0;i<65536;i++){seed=1664525*seed+1013904223;input[i]=keys[(seed>>8)%231];}
 for(int j=-1;j<21;j++)for(int i=0;i<2;i++){
  int idx=(j+i+2)%2;
  unsigned (*f)(unsigned)=idx?fresh:old;
  unsigned sum=0;
  double t=now();
  for(int a=0;a<64;a++)for(int r=0;r<65536;r++)sum+=f(input[r]);
  double ns=1e9*(now()-t)/(64*65536);
  sink=sum;
  if(j>=0)printf("%d %.8f\n",idx,ns);
 }
}
