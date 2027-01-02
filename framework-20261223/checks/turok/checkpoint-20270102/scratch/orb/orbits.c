/* Glue codes up to symmetry.  Level by level, one representative per symmetry class of subspaces S (containing 0 and g1, every
   nonzero class passing).  Canonical form of S: nauty canonical labelling of a coloured graph (class vertices; block vertices;
   kind vertices joined to their block; free vertices; class -- kind of each block it splits, class -- each free place in its set).
   Children of S: S + v for v a reduced coset representative passing with all of S, one per orbit of Aut(S) on the candidates.
   Output at the top level: number of classes, sum of |G| / |Aut(S)| (must equal the number of labelled codes), and each
   representative (its classes) to a file. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "nauty/nauty.h"
static int dim,g1,nb,nf,half; static int btype[32],boff[32],bwid[32],bcol[32],fbit[32];
static unsigned char *adm; static int *a8;
/* vertex layout for a set of m classes */
static int nkind(int b){ return btype[b]==2?1:3; }
static int nframe(void){ int n=0; for(int b=0;b<nb;b++) n+=1+nkind(b); return n+nf; }
static int kindvert(int m,int b,int k){ int v=m; for(int i=0;i<b;i++) v+=1+nkind(i); return v+1+(k-1); } /* k = 1.. */
static int blockvert(int m,int b){ int v=m; for(int i=0;i<b;i++) v+=1+nkind(i); return v; }
static int freevert(int m,int i){ int v=m; for(int b=0;b<nb;b++) v+=1+nkind(b); return v+i; }
DYNALLSTAT(graph,g,g_sz); DYNALLSTAT(graph,cg,cg_sz); DYNALLSTAT(int,lab,lab_sz); DYNALLSTAT(int,ptn,ptn_sz); DYNALLSTAT(int,orb,orb_sz);
static int ngens; static int *gens=NULL; static int gens_cap=0; static int curn;
static void autom(int count,int *perm,int *orbits,int numorbits,int stabvertex,int n){
  if(ngens>=gens_cap){ gens_cap=gens_cap?gens_cap*2:64; gens=realloc(gens,sizeof(int)*gens_cap*n); }
  memcpy(gens+(size_t)ngens*n,perm,sizeof(int)*n); ngens++;
}
static double grpsize;
/* build graph, run nauty; returns 64-bit hash of canonical graph */
static uint64_t canon(int *cls,int m,int want_gens){
  int n=m+nframe(); int mw=SETWORDSNEEDED(n); nauty_check(WORDSIZE,mw,n,NAUTYVERSIONID);
  DYNALLOC2(graph,g,g_sz,mw,n,"g"); DYNALLOC2(graph,cg,cg_sz,mw,n,"cg"); DYNALLOC1(int,lab,lab_sz,n,"l"); DYNALLOC1(int,ptn,ptn_sz,n,"p"); DYNALLOC1(int,orb,orb_sz,n,"o");
  EMPTYGRAPH(g,mw,n);
  for(int b=0;b<nb;b++) for(int k=1;k<=nkind(b);k++) ADDONEEDGE(g,blockvert(m,b),kindvert(m,b,k),mw);
  for(int i=0;i<m;i++){ int c=cls[i];
    for(int b=0;b<nb;b++){ int k=(c>>boff[b])&((1<<bwid[b])-1); if(k) ADDONEEDGE(g,i,kindvert(m,b,k),mw); }
    for(int f=0;f<nf;f++) if((c>>fbit[f])&1) ADDONEEDGE(g,i,freevert(m,f),mw); }
  /* partition: classes | per colour: blocks | per colour: kinds (d4 all; d2k: E1 then X) | e7 kinds | free */
  int p=0;
  for(int i=0;i<m;i++){ lab[p]=i; ptn[p]=1; p++; } if(m) ptn[p-1]=0;
  int maxcol=0; for(int b=0;b<nb;b++) if(bcol[b]>maxcol) maxcol=bcol[b];
  for(int col=0;col<=maxcol;col++){ int st=p; for(int b=0;b<nb;b++) if(bcol[b]==col){ lab[p]=blockvert(m,b); ptn[p]=1; p++; } if(p>st) ptn[p-1]=0; }
  for(int col=0;col<=maxcol;col++){
    int st=p; for(int b=0;b<nb;b++) if(bcol[b]==col){ if(btype[b]==0){ for(int k=1;k<=3;k++){ lab[p]=kindvert(m,b,k); ptn[p]=1; p++; } } else if(btype[b]==1){ lab[p]=kindvert(m,b,1); ptn[p]=1; p++; } else { lab[p]=kindvert(m,b,1); ptn[p]=1; p++; } }
    if(p>st) ptn[p-1]=0;
    st=p; for(int b=0;b<nb;b++) if(bcol[b]==col && btype[b]==1){ for(int k=2;k<=3;k++){ lab[p]=kindvert(m,b,k); ptn[p]=1; p++; } }
    if(p>st) ptn[p-1]=0; }
  { int st=p; for(int f=0;f<nf;f++){ lab[p]=freevert(m,f); ptn[p]=1; p++; } if(p>st) ptn[p-1]=0; }
  if(p!=n){ fprintf(stderr,"partition size %d != %d\n",p,n); exit(1); }
  static DEFAULTOPTIONS_GRAPH(opt); statsblk st; opt.getcanon=TRUE; opt.defaultptn=FALSE; opt.userautomproc=want_gens?autom:NULL;
  ngens=0; curn=n;
  densenauty(g,lab,ptn,orb,&opt,&st,mw,n,cg);
  grpsize=st.grpsize1; for(int i=0;i<st.grpsize2;i++) grpsize*=10.0;
  uint64_t h=1469598103934665603ULL; for(size_t i=0;i<(size_t)mw*n;i++){ h^=(uint64_t)cg[i]; h*=1099511628211ULL; h^=h>>29; }
  return h;
}
/* induced map of a vertex permutation on a class vector (graph built for m classes) */
static int *kv_block,*kv_kind; static int nvframe;
static int mapvec(int v,int *perm,int m){
  int out=0;
  for(int b=0;b<nb;b++){ int k=(v>>boff[b])&((1<<bwid[b])-1); if(!k) continue; int w=perm[kindvert(m,b,k)]-m; out|=kv_kind[w]<<boff[kv_block[w]]; }
  for(int f=0;f<nf;f++) if((v>>fbit[f])&1){ int w=perm[freevert(m,f)]-m; out|=1<<kv_kind[w]; }
  return out;
}
/* hash set of uint64 */
typedef struct { uint64_t *k; size_t cap,n; } hset;
static int hs_add(hset *s,uint64_t x){ if(x==0) x=1; if(s->n*2>=s->cap){ size_t oc=s->cap; uint64_t *ok=s->k; s->cap=oc?oc*2:1024; s->k=calloc(s->cap,8); s->n=0; for(size_t i=0;i<oc;i++) if(ok[i]){ size_t j=ok[i]&(s->cap-1); while(s->k[j]) j=(j+1)&(s->cap-1); s->k[j]=ok[i]; s->n++; } free(ok); }
  size_t j=x&(s->cap-1); while(s->k[j]){ if(s->k[j]==x) return 0; j=(j+1)&(s->cap-1);} s->k[j]=x; s->n++; return 1; }
static int hb(int v){ return 31-__builtin_clz(v); }
int main(int argc,char**argv){
  FILE*fr=fopen(argv[1],"r"); if(fscanf(fr,"%d %d %d %d",&dim,&g1,&nb,&nf)!=4) return 1;
  for(int b=0;b<nb;b++) if(fscanf(fr,"%d %d %d %d",&btype[b],&boff[b],&bwid[b],&bcol[b])!=4) return 1;
  for(int f=0;f<nf;f++) if(fscanf(fr,"%d",&fbit[f])!=1) return 1; fclose(fr);
  FILE*f=fopen(argv[2],"rb"); int d2,gg; if(fread(&d2,4,1,f)!=1||fread(&gg,4,1,f)!=1) return 1; int N=1<<dim;
  adm=malloc(N); a8=malloc(4*N); if(fread(adm,1,N,f)!=(size_t)N||fread(a8,4,N,f)!=(size_t)N) return 1; fclose(f);
  half=dim/2; if(!adm[g1]){ printf("all-ones class fails: no code\n"); return 0; }
  /* frame-vertex lookup: index w = vertex - m */
  nvframe=nframe(); kv_block=malloc(sizeof(int)*nvframe); kv_kind=malloc(sizeof(int)*nvframe);
  for(int b=0;b<nb;b++){ int bv=blockvert(0,b); kv_block[bv]=b; kv_kind[bv]=0; for(int k=1;k<=nkind(b);k++){ int w=kindvert(0,b,k); kv_block[w]=b; kv_kind[w]=k; } }
  for(int i=0;i<nf;i++){ int w=freevert(0,i); kv_block[w]=-1; kv_kind[w]=fbit[i]; }
  /* |G| = automorphisms of the frame alone */
  canon(NULL,0,0); double G=grpsize;
  /* level data: each rep = 2^k classes */
  int k=1; long nrep=1; int *reps=malloc(sizeof(int)*2); reps[0]=0; reps[1]=g1; double *aut=malloc(sizeof(double)); canon(reps,2,0); aut[0]=grpsize;
  int *mark=calloc(N,sizeof(int)); int stamp=0; int *uf=malloc(sizeof(int)*N);
  FILE*out=argc>3?fopen(argv[3],"w"):NULL;
  fprintf(stderr,"|G| = %.0f\n",G);
  while(k<half){
    int m=1<<k; hset seen={0}; long cap=1024,nn=0; int *nreps=malloc(sizeof(int)*cap*2*m); double *naut=malloc(sizeof(double)*cap);
    for(long r=0;r<nrep;r++){
      int *Sr=reps+(size_t)r*m;
      /* reduced basis of S (pivot = highest bit) */
      int bas[32],piv[32],nbas=0;
      for(int i=0;i<m;i++){ int v=Sr[i]; for(int j=0;j<nbas;j++) if((v>>piv[j])&1) v^=bas[j]; if(v){ int p=hb(v); for(int j=0;j<nbas;j++) if((bas[j]>>p)&1) bas[j]^=v; bas[nbas]=v; piv[nbas]=p; nbas++; } }
      int pm=0; for(int j=0;j<nbas;j++) pm|=1<<piv[j];
      /* automorphism generators of S */
      canon(Sr,m,1); int ng=ngens; int n=m+nvframe; int *gp=malloc(sizeof(int)*(size_t)(ng?ng:1)*n); if(ng) memcpy(gp,gens,sizeof(int)*(size_t)ng*n);
      stamp++;
      int *cand=malloc(sizeof(int)*N); int nc=0;
      for(int v=1;v<N;v++){ if(v&pm) continue; int ok=1; for(int i=0;i<m;i++){ if(!adm[v^Sr[i]]){ok=0;break;} } if(ok){ cand[nc++]=v; mark[v]=stamp; uf[v]=v; } }
      /* orbits of Aut(S) on candidates (reduce images by the basis) */
      for(int gi=0;gi<ng;gi++){ int *pr=gp+(size_t)gi*n;
        for(int a=0;a<nc;a++){ int v=cand[a]; int w=mapvec(v,pr,m); for(int j=0;j<nbas;j++) if((w>>piv[j])&1) w^=bas[j];
          if(mark[w]!=stamp) continue; /* image must also be a candidate */
          int x=v; while(uf[x]!=x) x=uf[x]; int y=w; while(uf[y]!=y) y=uf[y]; if(x!=y){ if(x<y) uf[y]=x; else uf[x]=y; } } }
      int *T=malloc(sizeof(int)*2*m);
      for(int a=0;a<nc;a++){ int v=cand[a]; int x=v; while(uf[x]!=x) x=uf[x]; if(x!=v) continue;
        for(int i=0;i<m;i++){ T[i]=Sr[i]; T[m+i]=Sr[i]^v; }
        uint64_t h=canon(T,2*m,0);
        if(hs_add(&seen,h)){ if(nn>=cap){ cap*=2; nreps=realloc(nreps,sizeof(int)*cap*2*m); naut=realloc(naut,sizeof(double)*cap); }
          memcpy(nreps+(size_t)nn*2*m,T,sizeof(int)*2*m); naut[nn]=grpsize; nn++; } }
      free(T); free(cand); free(gp);
    }
    free(reps); free(aut); reps=nreps; aut=naut; nrep=nn; k++; free(seen.k);
    double tot=0; for(long r=0;r<nrep;r++) tot+=G/aut[r];
    fprintf(stderr,"dimension %d: classes %ld, labelled subspaces %.0f\n",k,nrep,tot);
  }
  int m=1<<k; double tot=0;
  for(long r=0;r<nrep;r++){ tot+=G/aut[r]; if(out){ long A=0; for(int i=0;i<m;i++) A+=a8[reps[(size_t)r*m+i]]; fprintf(out,"%ld %.0f",A,G/aut[r]); for(int i=0;i<m;i++) fprintf(out," %d",reps[(size_t)r*m+i]); fprintf(out,"\n"); } }
  if(out) fclose(out);
  printf("{\"classes\": %ld, \"labelled_codes\": %.0f, \"G\": %.0f}\n",nrep,tot,G);
  return 0;
}
