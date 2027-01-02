/* Exhaustive list of glue codes containing g1, with candidate lists.  As enum.c (unique reduced basis: pivot = highest bit,
   pivots increasing, rows zero at earlier pivots and at bit c = highest bit of g1), but each node keeps the list of vectors
   that can still extend the span (reduced by the rows so far, highest bit above the last pivot); adding a row reduces the
   list and tests each survivor only against the new half of the span.  Output: number of codes, A8 histogram, optional
   codes file (A8 then basis), optional target A8. */
#include <stdio.h>
#include <stdlib.h>
static int dim,g1,c,half; static unsigned char *adm; static int *a8;
static int span[1<<12]; static int basis[16]; static long ncodes=0; static long hist[200000]; static FILE*out; static long target=-1;
static int *mark; static int stamp=0; static unsigned long long rng=0; static long maxcodes=-1;
static unsigned long long rnd(void){ rng^=rng<<13; rng^=rng>>7; rng^=rng<<17; return rng; }
static int hb(int v){ return 31-__builtin_clz(v); }
static void dfs(int k,int lastp,int *cand,int nc,long part){
  int sz=1<<k;
  if(maxcodes>=0&&ncodes>=maxcodes) return;
  if(k==half-1){ if(target>=0&&part!=target) return; ncodes++; if(part<200000) hist[part]++;
    if(out){ fprintf(out,"%ld",part); for(int i=0;i<k;i++) fprintf(out," %d",basis[i]); fprintf(out,"\n"); } return; }
  int *nxt=malloc(sizeof(int)*(nc>0?nc:1));
  if(rng){ for(int a=nc-1;a>0;a--){ int j=rnd()%(a+1); int t=cand[a]; cand[a]=cand[j]; cand[j]=t; } }
  for(int a=0;a<nc;a++){
    if(maxcodes>=0&&ncodes>=maxcodes) break;
    int row=cand[a]; int p=hb(row); if(p<=lastp) continue;
    long add=0; for(int i=0;i<sz;i++){ int e=span[i]^row; add+=a8[e]+a8[e^g1]; }
    if(target>=0&&part+add>target) continue;
    for(int i=0;i<sz;i++) span[sz+i]=span[i]^row;
    basis[k]=row; int nn=0; int st=++stamp;
    for(int b=0;b<nc;b++){ if(b==a) continue;
      int u=cand[b]; if((u>>p)&1) u^=row; if(u==0||hb(u)<=p||mark[u]==st) continue;  /* drop repeats after reduction */
      int ok=1; for(int i=0;i<2*sz;i++){ int e=u^span[i]; if(!adm[e]||!adm[e^g1]){ok=0;break;} }   /* the whole new span */
      if(ok){ nxt[nn++]=u; } mark[u]=st;
    }
    dfs(k+1,p,nxt,nn,part+add);
  }
  free(nxt);
}
int main(int argc,char**argv){
  FILE*f=fopen(argv[1],"rb"); if(fread(&dim,4,1,f)!=1||fread(&g1,4,1,f)!=1) return 1;
  int n=1<<dim; adm=malloc(n); a8=malloc(sizeof(int)*n); if(fread(adm,1,n,f)!=(size_t)n||fread(a8,sizeof(int),n,f)!=(size_t)n) return 1; fclose(f);
  half=dim/2; c=hb(g1); if(argc>4){ rng=strtoull(argv[4],0,10)*2654435761ULL+1; } if(argc>5) maxcodes=atol(argv[5]); out=(argc>2&&argv[2][0]!='-')?fopen(argv[2],"w"):NULL; if(argc>3) target=atol(argv[3]);
  mark=calloc(n,sizeof(int)); int *cand=malloc(sizeof(int)*n); int nc=0;
  for(int v=1;v<n;v++) if(!((v>>c)&1) && adm[v] && adm[v^g1]) cand[nc++]=v;
  if(!adm[g1]){ printf("{\"glue_dim\": %d, \"codes\": 0, \"A8\": {}, \"note\": \"the all-ones class fails the weight tests: no code\"}\n",dim); return 0; }
  span[0]=0; dfs(0,-1,cand,nc,a8[0]+a8[g1]);
  if(out) fclose(out);
  printf("{\"glue_dim\": %d, \"codes\": %ld, \"A8\": {",dim,ncodes); int first=1;
  for(int i=0;i<200000;i++) if(hist[i]){ printf("%s\"%d\": %ld",first?"":", ",i,hist[i]); first=0; }
  printf("}}\n"); return 0;
}
