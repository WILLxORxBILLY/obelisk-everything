#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>
#include "logic.h"
static uint64_t raw[8192],desc[231],expected[1848];
static unsigned char ids[231],nextid[1848],enter[1024],route[792],noise[15840];
static volatile uint64_t sink;
static double now(void){
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC,&t);
    return t.tv_sec + 1.e-9*t.tv_nsec;
}
#define LOAD(x,path) do{FILE *f=fopen(path,"rb"); assert(f && fread(x,sizeof(x),1,f)==1);assert(fgetc(f)==EOF);fclose(f);}while(0)
static inline uint64_t packed(unsigned i, unsigned j, unsigned a){
    uint64_t l=desc[i],r=desc[j],ok=(i!=j),back=(a==5);
    uint64_t pulse=(r^((r^l)&-back))&-ok&(31ULL<<58);
    return (l&((1ULL<<47)-1))|(ok<<47)|(r&(1023ULL<<48))|pulse|((ok&back)<<63);
}
static void check(void){
    unsigned q[230];
    for(unsigned i=0;i<231;i++) for(unsigned a=0;a<8;a++){
        unsigned k=(desc[i]>>48)&1023;
        uint64_t y=expected[i*8+a];
        unsigned j=nextid[i*8+a];
        assert(enter[k]==i && j<231 && enter[(y>>48)&1023]==j);
        assert(packed(i,j,a)==y);
        assert(raw[k*8+a]==y);
        assert(small(k,a,q)==y && split(k,a,q)==y);
        memset(q,0,sizeof q);
        if(i)q[ids[i]-1]=1;
        assert(wide(k,a,q)==y);
        for(unsigned h=0;h<230;h++) assert(q[h]==(h+1==ids[j]));
    }
    for(unsigned k=0;k<1024;k++) for(unsigned a=0;a<8;a++){
        assert(small(k,a,NULL)==raw[k*8+a]);
        assert(split(k,a,NULL)==raw[k*8+a]);
    }
}
#define LOOP(BODY) for(unsigned j=0;j<reps;j++) for(unsigned t=0;t<15840;t++){unsigned a=v[t];uint64_t y; BODY; sum+=y; }
static uint64_t run(unsigned mode,const unsigned char *v,unsigned reps){
    uint64_t sum=0;
    unsigned x=(desc[0]>>48)&1023,i=0,q[230]={0};
    switch(mode){
        case 0: LOOP(y=split(x,a,NULL);x=(y>>48)&1023);break;
        case 1: LOOP(y=small(x,a,NULL);x=(y>>48)&1023);break;
        case 2: LOOP(y=wide(0,a,q));break;
        case 3: LOOP(y=raw[x*8+a];x=(y>>48)&1023);break;
        case 4: LOOP(unsigned z=nextid[i*8+a];y=packed(i,z,a);i=z);break;
        default:abort();
    }
    sink=sum;return sum;
}
int main(void){
    LOAD(ids,"ids.bin");LOAD(raw,"raw.bin");LOAD(nextid,"next.bin");LOAD(enter,"enter.bin");
    LOAD(desc,"descriptor.bin");LOAD(expected,"expected.bin");LOAD(route,"returns.bin");
    check();
    unsigned char live[15840];
    unsigned s=2701;
    for(unsigned i=0;i<15840;i++){
        live[i]=route[i%792];s=s*1664525u+1013904223u;noise[i]=s>>29;
    }
    for(int stream=0;stream<2;stream++){
        unsigned char *v=stream?noise:live;
        uint64_t target=run(3,v,1);
        for(int i=0;i<5;i++) assert(run(i,v,1)==target);
        for(int r=-1;r<11;r++) for(int j=0;j<5;j++){
            unsigned m=(r+5+j)%5,n=m<3?1:128;
            double a=now();uint64_t z=run(m,v,n);double b=now();
            if(r>=0)printf("%d %u %.7f %llu\n",stream,m,(b-a)*1.e9/(n*15840),(unsigned long long)z);
        }
    }
}
