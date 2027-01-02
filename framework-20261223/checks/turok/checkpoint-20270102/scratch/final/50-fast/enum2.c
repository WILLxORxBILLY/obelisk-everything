/* With a third argument T: only codes with A8 = T, cutting a branch once its partial sum passes T.
   Exhaustive list of glue codes containing g1: W = code within the hyperplane {bit c = 0} (c = highest bit of g1), built
   by its unique reduced basis (pivot = highest bit, pivots increasing, each row zero at earlier pivots and at bit c).
   Every element w of W and w ^ g1 must pass.  Output: number of codes, A8 histogram, and each code's basis (codes file). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int dim, g1, c, half; static unsigned char *adm; static int *a8;
static int span[1<<12]; static int basis[16]; static long ncodes=0; static long hist[200000]; static FILE *out;
static int piv[16]; static long target=-1; static long part[16];
static void dfs(int k, int lastp){
  int sz=1<<k;
  if(k==half-1){
    long A=part[k];
    if(target>=0 && A!=target) return;
    ncodes++; if(A<200000) hist[A]++;
    if(out){ fprintf(out,"%ld",A); for(int i=0;i<k;i++) fprintf(out," %d",basis[i]); fprintf(out,"\n"); }
    return;
  }
  for(int p=lastp+1;p<dim;p++){
    if(p==c) continue;
    /* free bits: below p, not earlier pivots, not c */
    int freebits[24], nfb=0;
    for(int b=0;b<p;b++){ int isp=0; for(int i=0;i<k;i++) if(piv[i]==b) isp=1; if(!isp && b!=c) freebits[nfb++]=b; }
    for(long m=0;m<(1L<<nfb);m++){
      int row=1<<p; for(int j=0;j<nfb;j++) if(m>>j&1) row|=1<<freebits[j];
      if(!adm[row]||!adm[row^g1]) continue;
      int ok=1;
      for(int i=0;i<sz;i++){ int e=span[i]^row; if(!adm[e]||!adm[e^g1]){ok=0;break;} }
      if(!ok) continue;
      long add=0; for(int i=0;i<sz;i++){ int e=span[i]^row; add+=a8[e]+a8[e^g1]; }
      if(target>=0 && part[k]+add>target) continue;      /* every class adds a nonnegative count: a lower bound */
      part[k+1]=part[k]+add;
      for(int i=0;i<sz;i++) span[sz+i]=span[i]^row;
      basis[k]=row; piv[k]=p;
      dfs(k+1,p);
    }
  }
}
int main(int argc,char**argv){
  FILE*f=fopen(argv[1],"rb"); fread(&dim,4,1,f); fread(&g1,4,1,f);
  int n=1<<dim; adm=malloc(n); a8=malloc(sizeof(int)*n); fread(adm,1,n,f); fread(a8,sizeof(int),n,f); fclose(f);
  half=dim/2; c=31-__builtin_clz(g1); out=argc>2?fopen(argv[2],"w"):NULL;
  if(argc>3) target=atol(argv[3]);
  span[0]=0; part[0]=a8[0]+a8[g1]; dfs(0,-1);
  if(out) fclose(out);
  printf("{\"glue_dim\": %d, \"codes\": %ld, \"A8\": {",dim,ncodes); int first=1;
  for(int i=0;i<200000;i++) if(hist[i]){ printf("%s\"%d\": %ld",first?"":", ",i,hist[i]); first=0; }
  printf("}}\n"); return 0;
}
