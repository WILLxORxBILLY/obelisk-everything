#include <stdint.h>
#include <assert.h>
#include <stdio.h>
#include <time.h>
#include <string.h>
#define N 15840
#define STATES 231
#define LOAD(x,f) do { FILE *s=fopen(f,"rb"); assert(s && fread(x,sizeof(x),1,s)==1 && fgetc(s)==EOF);fclose(s); } while(0)
static uint64_t raw[8192],ans[8*STATES],out[N],control[N];
static unsigned char enter[1024],next[8*STATES],jump[42*STATES],classes[64],words[792],request[2][N];
static volatile uint64_t sink;
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+1e-9*t.tv_nsec;}
static void verify(void){
  for(unsigned x=0;x<1024;x++)for(unsigned u=0;u<64;u++){
    unsigned a=u>>3,b=u&7,i=enter[x];
    uint64_t r=raw[8*x+a],s=raw[8*((r>>48)&1023)+b];
    if(i==255){ assert(r==((uint64_t)x<<48)&&s==r); continue; }
    assert(i<STATES && classes[u]<42);
    unsigned j=next[STATES*a+i],k=jump[STATES*classes[u]+i];
    assert(j<STATES && k<STATES && j==enter[(r>>48)&1023] && k==enter[(s>>48)&1023]);
    assert(ans[STATES*a+i]==r&&ans[STATES*b+j]==s&&next[STATES*b+j]==k);
  }
}
#define SEND(t,y) do{uint64_t value=(y);dest[t]=value;sum+=value;}while(0)
#define RUN __attribute__((noipa)) static uint64_t
RUN table(unsigned char*v,uint64_t*dest){
  unsigned i=5;uint64_t sum=0;
  for(int t=0;t<N;t++){uint64_t z=raw[i*8+v[t]];i=(z>>48)&1023;SEND(t,z);}
  return sum;
}
RUN step(unsigned char*v,uint64_t*dest){
  unsigned i=enter[5];uint64_t sum=0;
  for(int t=0;t<N;t++){unsigned j=v[t]*STATES+i;i=next[j];SEND(t,ans[j]);}
  return sum;
}
RUN two(unsigned char*v,uint64_t*dest){
  unsigned i=enter[5];uint64_t sum=0;
  for(int t=0;t<N;t+=2){
    unsigned a=v[t],b=v[t+1],j=a*STATES+i,k=b*STATES+next[j];
    i=next[k]; SEND(t,ans[j]); SEND(t+1,ans[k]);
  }
  return sum;
}
RUN pair(unsigned char*v,uint64_t*dest){
  unsigned i=enter[5];uint64_t sum=0;
  for(int t=0;t<N;t+=2){
    unsigned a=v[t],b=v[t+1],j=a*STATES+i,k=b*STATES+next[j];
    i=jump[classes[8*a+b]*STATES+i]; SEND(t,ans[j]); SEND(t+1,ans[k]);
  }
  return sum;
}
static uint64_t (*methods[])(unsigned char*,uint64_t*)={table,step,two,pair};
int main(void){
  LOAD(raw,"raw.bin");LOAD(words,"returns.bin");LOAD(ans,"answers.bin");
  LOAD(enter,"enter.bin");LOAD(next,"next.bin");LOAD(classes,"classes.bin");LOAD(jump,"jump.bin");
  verify();
  unsigned rand=2701;
  for(int t=0;t<N;t++){request[0][t]=words[t%792];rand=1664525u*rand+1013904223u;request[1][t]=rand>>29;}
  for(unsigned s=0;s<2;s++){
    uint64_t target=table(request[s],control);
    for(int r=-1;r<16;r++)for(int k=0;k<4;k++){
      unsigned m=(r+5+k)%4;
      double start=now(); uint64_t h=0;
      for(int z=0;z<64;z++) h+=methods[m](request[s],out);
      double end=now();sink=h;
      assert(h==target*64&&memcmp(control,out,sizeof out)==0);
      if(r>=0)printf("%u %u %.8f %llu\n",s,m,(end-start)*1e9/(64*N),(unsigned long long)target);
    }
  }
}
