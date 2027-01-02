/* which states of a small ring net can acts reach from one another? links that turn (step 258), one at a time, and all going one link; or the act at a place of step 230 and going */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
static const int WX[6]={1,1,0,-1,-1,0},WY[6]={0,1,1,0,-1,-1};
static int L,M,n; static uint64_t C[130][12]; static uint32_t *up;
static uint32_t find(uint32_t a){while(up[a]!=a){up[a]=up[up[a]];a=up[a];}return a;}
static void join(uint32_t a,uint32_t b){a=find(a);b=find(b);if(a!=b){if(a<b)up[b]=a;else up[a]=b;}}
static uint32_t rankof(int*s){for(int i=1;i<n;i++){int v=s[i],j=i;while(j&&s[j-1]>v){s[j]=s[j-1];j--;}s[j]=v;}uint64_t r=0;for(int i=0;i<n;i++)r+=C[s[i]][i+1];return r;}
static void unrank(uint64_t r,int*s){for(int i=n;i>0;i--){int v=i-1;while(C[v+1][i]<=r)v++;s[i-1]=v;r-=C[v][i];}}
static int sg(int i,int j){int k=(i-j+6)%6;return k==1||k==5?1:k==2||k==4?-1:0;}
static int T(int j,int i){int k=(i-j+6)%6;static const int t[6]={0,2,1,3,5,4};return (j+t[k])%6;}
int main(int c,char**v){L=atoi(v[1]);n=atoi(v[2]);int law=atoi(v[3]);M=6*L*L;for(int a=0;a<=M;a++)for(int b=0;b<12;b++)C[a][b]=b==0?1:a==0?0:C[a-1][b-1]+C[a-1][b];uint64_t tot=C[M][n];up=malloc(tot*4);for(uint64_t i=0;i<tot;i++)up[i]=i;
 for(uint64_t r=0;r<tot;r++){int s[12],t[12];unrank(r,s);
  for(int i=0;i<n;i++){int x=s[i]/6/L,y=s[i]/6%L,w=s[i]%6;t[i]=((x+WX[w]+L)%L*L+(y+WY[w]+L)%L)*6+w;} join(r,rankof(t));
  if(law&1)for(int j=0;j<3;j++)for(int p=0;p<L*L;p++){int q=((p/L+WX[j])%L)*L+(p%L+WY[j])%L,S=0,any=0;for(int i=0;i<n;i++)if(s[i]/6==p||s[i]/6==q){int g=sg(s[i]%6,j);S+=g;any|=g;}if(!any||S)continue;for(int i=0;i<n;i++)t[i]=(s[i]/6==p||s[i]/6==q)?s[i]/6*6+T(j,s[i]%6):s[i];join(r,rankof(t));}
  if(law&2)for(int p=0;p<L*L;p++){int m=0;for(int i=0;i<n;i++)if(s[i]/6==p)m|=1<<s[i]%6;int o=-1,c1=0,f=-1,fc=0;for(int i=0;i<3;i++){int z=((m>>i)&1)+((m>>(i+3))&1);if(z==1){o=i;c1++;}if(z==2){f=i;fc++;}}if(c1!=1||fc!=1)continue;int e=3-o-f;for(int i=0;i<n;i++)t[i]=(s[i]/6==p&&s[i]%6%3==f)?p*6+e+(s[i]%6>=3?3:0):s[i];join(r,rankof(t));}
 }
 /* kept: sum of ways (x,y) and the fourth, + for even ways and - for odd */
 static uint32_t cls[64][64][32]; static uint32_t big[64][64][32]; memset(cls,0,sizeof cls); uint32_t *cnt=calloc(tot,4); for(uint64_t r=0;r<tot;r++)cnt[find(r)]++;
 uint64_t orb=0,inbig=0; static uint64_t size[64][64][32]; for(uint64_t r=0;r<tot;r++){int s[12];unrank(r,s);int x=0,y=0,f=0;for(int i=0;i<n;i++){x+=WX[s[i]%6];y+=WY[s[i]%6];f+=s[i]%2?-1:1;}size[x+30][y+30][f+12]++;if(up[r]==r){orb++;cls[x+30][y+30][f+12]++;if(cnt[r]>big[x+30][y+30][f+12])big[x+30][y+30][f+12]=cnt[r];}}
 int k=0;for(int a=0;a<64;a++)for(int b=0;b<64;b++)for(int d=0;d<32;d++)if(size[a][b][d]){k++;inbig+=big[a][b][d];}
 printf("ring %d by %d, %d things, %s: states %lu, kinds by number, sum and fourth %d, reaches %lu; in the largest reach of each kind %.4f of all states\n",L,L,n,law==1?"links turn and all go":law==2?"act at a place and all go":"both and all go",tot,k,orb,(double)inbig/tot);}
