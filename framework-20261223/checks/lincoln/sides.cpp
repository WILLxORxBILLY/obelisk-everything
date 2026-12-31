// Worlds of n kinds, D(a,a)=0. u other to v (one way enough) makes c: what c is to w goes by table t, what w is to c by table r. t and r may differ. No maker preferred on either side (t, r symmetric). Every made thing is not nothing to its makers.
#include <cstdio>
#include <cstdlib>
int main(int c,char**v){ int n=atoi(v[1]); int m=n*(n-1); unsigned long N=1ul<<m; unsigned R[8],C[8],all=(1u<<n)-1; long cnt[2][3]={{0}}; bool shown[2][3]={{0}};
 auto ap=[&](int k,unsigned a,unsigned d){unsigned r=0; if(k&1)r|=~a&~d; if(k&2)r|=~a&d; if(k&4)r|=a&~d; if(k&8)r|=a&d; return r&all;};
 int sym[8],s=0; for(int k=0;k<16;k++) if(((k>>1)&1)==((k>>2)&1)) sym[s++]=k;
 for(unsigned long b=1;b<N;b++){ unsigned long x=b; for(int i=0;i<n;i++){unsigned lo=x&((1u<<(n-1))-1); x>>=n-1; R[i]=(lo&((1u<<i)-1))|((lo>>i)<<(i+1));} for(int i=0;i<n;i++){C[i]=0; for(int j=0;j<n;j++) if(R[j]>>i&1) C[i]|=1u<<j;}
  bool ow=false,tw=false; for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(R[i]>>j&1){ if(R[j]>>i&1)tw=true; else ow=true; }
  int kind=ow&&tw?2:ow?1:0;
  for(int a=0;a<s;a++)for(int d=0;d<s;d++){ bool ok=true;
   for(int u=0;u<n&&ok;u++)for(int w=0;w<n&&ok;w++) if(R[u]>>w&1){ unsigned r=ap(sym[a],R[u],R[w]),q=ap(sym[d],C[u],C[w]); if(!(r>>u&1)&&!(r>>w&1)){ok=false;break;} bool f=false; for(int i=0;i<n;i++) if(R[i]==r&&C[i]==q) f=true; ok=f; }
   if(ok){ int same=sym[a]==sym[d]; cnt[same][kind]++; if(!shown[same][kind]){shown[same][kind]=1; printf("  first %s, %s: t=%d r=%d rows",same?"one table":"two tables",kind==2?"MIXED":kind?"one-way":"two-way",sym[a],sym[d]); for(int i=0;i<n;i++)printf(" %u",R[i]); puts("");} } } }
 printf("%d kinds | one table for both sides: two-way %ld, one-way %ld, mixed %ld | a table for each side: two-way %ld, one-way %ld, mixed %ld\n",n,cnt[1][0],cnt[1][1],cnt[1][2],cnt[0][0],cnt[0][1],cnt[0][2]); }
