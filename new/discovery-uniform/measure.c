#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <time.h>
#include <immintrin.h>
typedef __m512i V;
typedef struct {uint64_t y,p;} P;
typedef P (*fn)(unsigned,unsigned);
#include "logic.h"
static uint64_t ref[8192];
static unsigned char words[792],steps[2][15840];
static unsigned keys[15840];
static volatile uint64_t sink;
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t run(unsigned j,unsigned mode,unsigned n){
    unsigned x=5;
    uint64_t sy=0,sp=0;
    for(unsigned i=0;i<n;i++){
        P o=fs[j](mode==2?keys[i]:x,steps[mode!=0][i]);
        x=(o.y>>48)&1023;sy+=o.y;sp+=o.p;
    }
    return sy^(sp*0x3B1940A9ULL);
}
#define LOAD(x,path) do{FILE *f=fopen(path,"rb");assert(f && fread(x,sizeof(x),1,f)==1);assert(fgetc(f)==EOF);fclose(f);}while(0)
int main(void){
    LOAD(ref,"raw.bin");LOAD(words,"returns.bin");
    for(unsigned i=0;i<8192;i++){
        unsigned x=i>>3,z=(ref[i]>>48)&1023,t=i&7;
        if(x!=z){
            unsigned n=0;
            for(unsigned k=0;k<8;k++)if(((ref[z*8+k]>>48)&1023)==x){t=k;n++;}
            assert(n==1);
        }
        for(unsigned j=0;j<COUNT;j++){
            P o=fs[j](x,i&7);
            assert(o.y==ref[i] && o.p==z*8+t);
        }
    }
    unsigned r=2701,s=903;
    for(unsigned i=0;i<15840;i++){
        steps[0][i]=words[i%792];r=r*1664525u+1013904223u;steps[1][i]=r>>29;
        s=s*1103515245u+12345;keys[i]=s>>22;
    }
    for(unsigned mode=0;mode<3;mode++){
        uint64_t target=run(0,mode,15840);
        for(unsigned j=0;j<COUNT;j++)assert(run(j,mode,15840)==target);
        for(unsigned j=0;j<COUNT;j++)for(unsigned k=0;k<COUNT;k++){
            unsigned m=(j+k)%COUNT;
            double t=now();uint64_t h=run(m,mode,15840);double end=now();
            sink=h;assert(h==target);
            printf("%u %u %.6f %llu\n",mode,m,(end-t)*1e9/15840,(unsigned long long)h);
        }
    }
}
