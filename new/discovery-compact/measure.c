#include <stdint.h>
#include <time.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include "logic.h"
static volatile uint64_t sink;
static uint64_t expected[8192];
static unsigned char words[792],steps[2][15840];
static double now(void){
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC,&t);
    return t.tv_sec+1.e-9*t.tv_nsec;
}
#define LOAD(x,path) do{FILE *f=fopen(path,"rb"); assert(f && fread(x,sizeof(x),1,f)==1);assert(fgetc(f)==EOF);fclose(f);}while(0)
static uint64_t run(unsigned mode,int s){
    uint64_t sum=0;
    unsigned x=5;
    for(unsigned i=0;i<15840;++i){
        unsigned a=steps[s][i];
        uint64_t y=fs[mode](x,a,NULL);
        x=(y>>48)&1023;sum+=y;
    }
    return sum;
}
int main(void){
    LOAD(expected,"raw.bin");LOAD(words,"returns.bin");
    for(unsigned i=0;i<COUNT;i++)for(unsigned x=0;x<8192;x++)
        assert(fs[i](x>>3,x&7,NULL)==expected[x]);
    unsigned r=2701;
    for(unsigned i=0;i<15840;i++){
        steps[0][i]=words[i%792];r=r*1664525u+1013904223u;steps[1][i]=r>>29;
    }
    for(int s=0;s<2;s++){
        uint64_t target=run(0,s);
        for(int j=0;j<COUNT;j++)assert(run(j,s)==target);
        for(unsigned j=0;j<COUNT*2;j++)for(unsigned k=0;k<COUNT;k++){
            unsigned m=(j+k)%COUNT;
            double start=now();uint64_t h=run(m,s);double end=now();sink=h;
            assert(h==target);
            printf("%d %u %.6f %llu\n",s,m,(end-start)*1.e9/15840,(unsigned long long)h);
        }
    }
}
