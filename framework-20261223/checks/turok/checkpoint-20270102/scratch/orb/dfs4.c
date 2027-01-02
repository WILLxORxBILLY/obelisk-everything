/* Glue codes up to symmetry by canonical augmentation (McKay): depth-first, no stored levels.
   Objects: subspaces S of the glue space containing 0 and g1, all classes passing.  Children: S + v, one v per orbit of
   Aut(S) on the candidates (reduced coset representatives passing with all of S).  Canonical parent of T: from T's canonical
   labelling, a greedy basis (g1 first, then classes in canonical order); the parent is the span of all but its last vector.
   Accept T = S + v iff some symmetry fixes T and maps S to that parent: equal canonical forms of (T, S marked) and (T, parent
   marked); accepted at once if the parent equals S.  Leaves (dimension half): sum of |G| / |Aut(T)| must equal the number of
   labelled codes.  Optional: only the subtrees under the dimension-3 classes whose visiting number is index mod modulus (argv[4] = index, argv[5] = modulus), for splitting. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "nauty/nauty.h"
static int dim,g1,nb,nf,half,N; static int btype[32],boff[32],bwid[32],bcol[32],fbit[32];
static unsigned char *adm; static int *a8;
static int nkind(int b){ return btype[b]==2?1:3; }
static int nframe(void){ int n=0; for(int b=0;b<nb;b++) n+=1+nkind(b); return n+nf; }
static int blockvert(int m,int b){ int v=m; for(int i=0;i<b;i++) v+=1+nkind(i); return v; }
static int kindvert(int m,int b,int k){ return blockvert(m,b)+k; }
static int freevert(int m,int i){ int v=m; for(int b=0;b<nb;b++) v+=1+nkind(b); return v+i; }
DYNALLSTAT(graph,g,g_sz); DYNALLSTAT(graph,cg,cg_sz); DYNALLSTAT(int,lab,lab_sz); DYNALLSTAT(int,ptn,ptn_sz); DYNALLSTAT(int,orb,orb_sz);
static int ngens; static int *gens=NULL; static size_t gens_cap=0;
static void autom(int count,int *perm,int *orbits,int numorbits,int stabvertex,int n){
  if((size_t)(ngens+1)*n>gens_cap){ gens_cap=gens_cap?gens_cap*2:(size_t)64*n; while(gens_cap<(size_t)(ngens+1)*n) gens_cap*=2; gens=realloc(gens,sizeof(int)*gens_cap); }
  memcpy(gens+(size_t)ngens*n,perm,sizeof(int)*n); ngens++; }
static double grpsize;
/* canonical form of the class set cls[0..m) with the first nmark classes in their own cell (nmark = 0: no marking) */
static uint64_t canon(int *cls,int m,int nmark,int want_gens,int *canlab){
  int n=m+nframe(); int mw=SETWORDSNEEDED(n); nauty_check(WORDSIZE,mw,n,NAUTYVERSIONID);
  DYNALLOC2(graph,g,g_sz,mw,n,"g"); DYNALLOC2(graph,cg,cg_sz,mw,n,"cg"); DYNALLOC1(int,lab,lab_sz,n,"l"); DYNALLOC1(int,ptn,ptn_sz,n,"p"); DYNALLOC1(int,orb,orb_sz,n,"o");
  EMPTYGRAPH(g,mw,n);
  for(int b=0;b<nb;b++) for(int k=1;k<=nkind(b);k++) ADDONEEDGE(g,blockvert(m,b),kindvert(m,b,k),mw);
  for(int i=0;i<m;i++){ int c=cls[i];
    for(int b=0;b<nb;b++){ int k=(c>>boff[b])&((1<<bwid[b])-1); if(k) ADDONEEDGE(g,i,kindvert(m,b,k),mw); }
    for(int f=0;f<nf;f++) if((c>>fbit[f])&1) ADDONEEDGE(g,i,freevert(m,f),mw); }
  int p=0;
  if(nmark>0&&nmark<m){ for(int i=0;i<nmark;i++){ lab[p]=i; ptn[p]=1; p++; } ptn[p-1]=0; for(int i=nmark;i<m;i++){ lab[p]=i; ptn[p]=1; p++; } ptn[p-1]=0; }
  else { for(int i=0;i<m;i++){ lab[p]=i; ptn[p]=1; p++; } if(m) ptn[p-1]=0; }
  int maxcol=0; for(int b=0;b<nb;b++) if(bcol[b]>maxcol) maxcol=bcol[b];
  for(int col=0;col<=maxcol;col++){ int st=p; for(int b=0;b<nb;b++) if(bcol[b]==col){ lab[p]=blockvert(m,b); ptn[p]=1; p++; } if(p>st) ptn[p-1]=0; }
  for(int col=0;col<=maxcol;col++){
    int st=p; for(int b=0;b<nb;b++) if(bcol[b]==col){ if(btype[b]==0){ for(int k=1;k<=3;k++){ lab[p]=kindvert(m,b,k); ptn[p]=1; p++; } } else { lab[p]=kindvert(m,b,1); ptn[p]=1; p++; } }
    if(p>st) ptn[p-1]=0;
    st=p; for(int b=0;b<nb;b++) if(bcol[b]==col && btype[b]==1){ for(int k=2;k<=3;k++){ lab[p]=kindvert(m,b,k); ptn[p]=1; p++; } }
    if(p>st) ptn[p-1]=0; }
  { int st=p; for(int f=0;f<nf;f++){ lab[p]=freevert(m,f); ptn[p]=1; p++; } if(p>st) ptn[p-1]=0; }
  static DEFAULTOPTIONS_GRAPH(opt); statsblk st; opt.getcanon=TRUE; opt.defaultptn=FALSE; opt.userautomproc=want_gens?autom:NULL;
  ngens=0; densenauty(g,lab,ptn,orb,&opt,&st,mw,n,cg);
  grpsize=st.grpsize1; for(int i=0;i<st.grpsize2;i++) grpsize*=10.0;
  if(canlab) memcpy(canlab,lab,sizeof(int)*n);
  uint64_t h=1469598103934665603ULL; for(size_t i=0;i<(size_t)mw*n;i++){ h^=(uint64_t)cg[i]; h*=1099511628211ULL; h^=h>>29; }
  return h;
}
static int *kv_block,*kv_kind;
static int mapvec(int v,int *perm,int m){ int out=0;
  for(int b=0;b<nb;b++){ int k=(v>>boff[b])&((1<<bwid[b])-1); if(!k) continue; int w=perm[kindvert(m,b,k)]-m; out|=kv_kind[w]<<boff[kv_block[w]]; }
  for(int f=0;f<nf;f++) if((v>>fbit[f])&1){ int w=perm[freevert(m,f)]-m; out|=1<<kv_kind[w]; }
  return out; }
static int hb(int v){ return 31-__builtin_clz(v); }
static int *mark; static int stampc=0; static int *uf;
static double G, total=0; static long leaves=0, nodes[40]; static FILE*out;
static int splitidx=-1, splitmod=1, s4idx=-1, s4mod=1;   /* s4: optional second split at dimension 4 (env SPLIT4="idx mod") */
static int ufind(int x){ while(uf[x]!=x){ uf[x]=uf[uf[x]]; x=uf[x]; } return x; }
#include <time.h>
static time_t lastprint=0, t0=0;
static void progress(void){ time_t t=time(NULL); if(t-lastprint<60) return; lastprint=t;
  fprintf(stderr,"[%lds] nodes by dimension:",(long)(t-t0)); for(int k=1;k<=half;k++) fprintf(stderr," %ld",nodes[k]); fprintf(stderr,"  leaves %ld\n",leaves); fflush(stderr); }
static int estmode=0; static double estcost=0, estw=1, estnodes[40], estleaf, estsum, estexp[40]; static int pick=-1;
static unsigned long long rng=88172645463325252ULL; static unsigned long long xr(void){ rng^=rng<<13; rng^=rng>>7; rng^=rng<<17; return rng; }
static void dfs(int k,int *Sr,int *bas,int *piv,int nbas,int *cand,int nc){
  static long c3=0; if(k==3 && splitidx>=0){ c3++; if((c3-1)%splitmod!=splitidx) return; }
  static long c4=0; if(k==4 && s4idx>=0){ c4++; if((c4-1)%s4mod!=s4idx) return; }
  int m=1<<k; nodes[k]++; if(estmode) estnodes[k]+=estw; else if((nodes[k]&255)==0) progress();
  if(k==half){ canon(Sr,m,0,0,NULL); double o=G/grpsize; total+=o; leaves++; if(estmode){ estleaf+=estw; estsum+=estw*o; }
    if(out){ long A=0; for(int i=0;i<m;i++) A+=a8[Sr[i]]; fprintf(out,"%ld %.0f",A,o); for(int i=0;i<m;i++) fprintf(out," %d",Sr[i]); fprintf(out,"\n"); fflush(out); }
    return; }
  int n=m+nframe();
  canon(Sr,m,0,1,NULL); int ng=ngens; int *gp=malloc(sizeof(int)*(size_t)(ng?ng:1)*n); if(ng) memcpy(gp,gens,sizeof(int)*(size_t)ng*n);
  int st=++stampc; for(int a=0;a<nc;a++){ mark[cand[a]]=st; uf[cand[a]]=cand[a]; }
  for(int gi=0;gi<ng;gi++){ int *pr=gp+(size_t)gi*n;
    for(int a=0;a<nc;a++){ int v=cand[a]; int w=mapvec(v,pr,m); for(int j=0;j<nbas;j++) if((w>>piv[j])&1) w^=bas[j];
      if(mark[w]!=st) continue; int x=ufind(v),y=ufind(w); if(x!=y){ if(x<y) uf[y]=x; else uf[x]=y; } } }
  int *reps=malloc(sizeof(int)*(nc?nc:1)); int nr=0; for(int a=0;a<nc;a++) if(ufind(cand[a])==cand[a]) reps[nr++]=cand[a];
  free(gp);
  int *T=malloc(sizeof(int)*2*m); int *clab=malloc(sizeof(int)*(2*m+nframe())); int *H=malloc(sizeof(int)*2*m); int *M=malloc(sizeof(int)*2*m);
  int *ncand=malloc(sizeof(int)*(nc?nc:1));
  struct timespec ta,tb; clock_gettime(CLOCK_MONOTONIC,&ta);
  int *acc=malloc(sizeof(int)*(nr?nr:1)); int nacc=0; int passes=estmode?2:1;
  for(int pass=0;pass<passes;pass++){
  if(estmode && pass==1){ clock_gettime(CLOCK_MONOTONIC,&tb); estcost+=estw*((tb.tv_sec-ta.tv_sec)+1e-9*(tb.tv_nsec-ta.tv_nsec)); if(!nacc) break; pick=acc[xr()%nacc]; estw*=nacc; }
  if(estmode && pass==0) pick=-1;
  for(int r=0;r<nr;r++){
    int v=reps[r];
    for(int i=0;i<m;i++){ T[i]=Sr[i]; T[m+i]=Sr[i]^v; }
    /* canonical parent of T */
    canon(T,2*m,0,0,clab);
    int sp[1024]; int ns=2; sp[0]=0; sp[1]=g1; int st2=++stampc; mark[0]=st2; mark[g1]=st2; int last=-1; int hsz=0;
    for(int i=0;i<2*m+nframe() && ns<2*m;i++){ int vv=clab[i]; if(vv>=2*m) continue; int c=T[vv]; if(mark[c]==st2) continue;
      hsz=ns; last=c; for(int j=0;j<hsz;j++){ sp[ns+j]=sp[j]^c; mark[sp[ns+j]]=st2; } ns*=2; }
    /* parent H = sp[0..hsz) (span before the last vector) */
    int stS=++stampc; for(int i=0;i<m;i++) mark[Sr[i]]=stS; int same=1; for(int j=0;j<hsz;j++) if(mark[sp[j]]!=stS){ same=0; break; }
    int accept=same;
    if(!same){
      for(int i=0;i<m;i++){ M[i]=Sr[i]; } int q=m; for(int i=0;i<2*m;i++){ if(mark[T[i]]!=stS) M[q++]=T[i]; }
      uint64_t h1=canon(M,2*m,m,0,NULL);
      int stH=++stampc; for(int j=0;j<hsz;j++) mark[sp[j]]=stH; for(int j=0;j<hsz;j++) H[j]=sp[j]; q=hsz; for(int i=0;i<2*m;i++) if(mark[T[i]]!=stH) H[q++]=T[i];
      uint64_t h2=canon(H,2*m,m,0,NULL);
      accept=(h1==h2);
    }
    if(!accept) continue;
    if(estmode && pick<0){ acc[nacc++]=r; continue; }
    if(estmode && r!=pick) continue;
    /* child basis and candidates */
    int nbas2=nbas; int bas2[32],piv2[32]; memcpy(bas2,bas,sizeof(int)*nbas); memcpy(piv2,piv,sizeof(int)*nbas);
    int p=hb(v); for(int j=0;j<nbas2;j++) if((bas2[j]>>p)&1) bas2[j]^=v; bas2[nbas2]=v; piv2[nbas2]=p; nbas2++;
    int st3=++stampc; int nn=0;
    for(int a=0;a<nc;a++){ int u=cand[a]; if((u>>p)&1) u^=v; if(u==0||mark[u]==st3) continue; mark[u]=st3;
      int ok=1; for(int i=0;i<2*m;i++){ if(!adm[u^T[i]]){ok=0;break;} } if(ok) ncand[nn++]=u; }
    int *Tc=malloc(sizeof(int)*2*m); memcpy(Tc,T,sizeof(int)*2*m); int *nc2=malloc(sizeof(int)*(nn?nn:1)); memcpy(nc2,ncand,sizeof(int)*nn);
    if(estmode) pick=-1;
    dfs(k+1,Tc,bas2,piv2,nbas2,nc2,nn); free(Tc); free(nc2);
    if(estmode) break;
  }
  }
  free(acc);
  free(T); free(clab); free(H); free(M); free(ncand); free(reps);
}
int main(int argc,char**argv){ { const char*e=getenv("SPLIT4"); if(e&&sscanf(e,"%d %d",&s4idx,&s4mod)!=2){ s4idx=-1; s4mod=1; } }
  FILE*fr=fopen(argv[1],"r"); if(fscanf(fr,"%d %d %d %d",&dim,&g1,&nb,&nf)!=4) return 1;
  for(int b=0;b<nb;b++) if(fscanf(fr,"%d %d %d %d",&btype[b],&boff[b],&bwid[b],&bcol[b])!=4) return 1;
  for(int f=0;f<nf;f++) if(fscanf(fr,"%d",&fbit[f])!=1) return 1; fclose(fr);
  FILE*f=fopen(argv[2],"rb"); int d2,gg; if(fread(&d2,4,1,f)!=1||fread(&gg,4,1,f)!=1) return 1; N=1<<dim;
  adm=malloc(N); a8=malloc(4*N); if(fread(adm,1,N,f)!=(size_t)N||fread(a8,4,N,f)!=(size_t)N) return 1; fclose(f);
  half=dim/2; if(!adm[g1]){ printf("{\"classes\": 0, \"labelled_codes\": 0, \"note\": \"all-ones class fails\"}\n"); return 0; }
  out=(argc>3&&argv[3][0]!='-')?fopen(argv[3],"w"):NULL; if(argc>5 && strcmp(argv[4],"est")){ splitidx=atoi(argv[4]); splitmod=atoi(argv[5]); }
  int nv=nframe(); kv_block=malloc(sizeof(int)*nv); kv_kind=malloc(sizeof(int)*nv);
  for(int b=0;b<nb;b++){ int bv=blockvert(0,b); kv_block[bv]=b; kv_kind[bv]=0; for(int k=1;k<=nkind(b);k++){ kv_block[kindvert(0,b,k)]=b; kv_kind[kindvert(0,b,k)]=k; } }
  for(int i=0;i<nf;i++){ int w=freevert(0,i); kv_block[w]=-1; kv_kind[w]=fbit[i]; }
  mark=calloc(N,sizeof(int)); uf=malloc(sizeof(int)*N);
  canon(NULL,0,0,0,NULL); G=grpsize; t0=time(NULL); lastprint=t0;
  int S0[2]={0,g1}; int bas[32],piv[32]; bas[0]=g1; piv[0]=hb(g1);
  int *cand=malloc(sizeof(int)*N); int nc=0; for(int v=1;v<N;v++) if(!((v>>piv[0])&1) && adm[v] && adm[v^g1]) cand[nc++]=v;
  if(argc>6 && !strcmp(argv[4],"est")){ estmode=1; int P=atoi(argv[5]); rng+=atoi(argv[6]);
    for(int i=0;i<P;i++){ estw=1; pick=-1; dfs(1,S0,bas,piv,1,cand,nc); }
    printf("{\"probes\": %d, \"est_nodes\": [",P); for(int k=1;k<=half;k++) printf("%s%.4g",k>1?", ":"",estnodes[k]/P);
    printf("], \"est_seconds\": %.4g, \"est_classes\": %.4g, \"est_labelled\": %.4g, \"expanded\": %ld}\n",estcost/P,estleaf/P,estsum/P,(long)(nodes[1]+nodes[2]+nodes[3]+nodes[4]+nodes[5]+nodes[6]+nodes[7]+nodes[8]+nodes[9]));
    return 0; }
  dfs(1,S0,bas,piv,1,cand,nc);
  if(out) fclose(out);
  printf("{\"classes\": %ld, \"labelled_codes\": %.0f, \"G\": %.0f, \"nodes\": [",leaves,total,G); for(int k=1;k<=half;k++) printf("%s%ld",k>1?", ":"",nodes[k]); printf("]}\n");
  return 0;
}
