#include "action.hpp"
using U128=__uint128_t;
// Column (i,v) denotes guard y_i times (v.y). Prices in half calls.
struct Space{
 U128 p[67]={};int r=0;
 bool add(U128 x){while(x){int i=x>>64?127-__builtin_clzll(x>>64):63-__builtin_clzll(x);if(!p[i]){p[i]=x;r++;return true;} x^=p[i];}return false;}
};
U128 P[11][2048],Z[2048];int N,m;
void init(int n){
 N=n;m=n*(n+1)/2;
 for(int i=0;i<n;i++)for(int x=1;x<(1<<n);x++){
  int j=low(x),k=max(i,j);
  P[i][x]=P[i][x&(x-1)]^(U128(1)<<(k*(k+1)/2+min(i,j)));
 }
 for(int x=1;x<(1<<n);x++)Z[x]=Z[x&(x-1)]^P[low(x)][x];
}
struct Check:Action{
 using Action::Action;
 int pairs[67],cost[67],a=0,depth=0;
 int R[16];U128 T=0;
 vector<int> cycles;
 Space W;
 bool push(int i,int v,int w){
  if(!W.add(P[i][v]))return false;
  pairs[a]=i*2048+v;cost[a++]=w;depth=w;
  return W.r==m-1;
 }
 void extend(int root,int last,int path,int ban){
  for(int H=g[last]&~(ban|path);H;H&=H-1){
   int u=low(H),y=path|(1<<u);
   if(g[root]>>u&1){
    if(u>low(path&g[root])&&parity(y))cycles.push_back(y);
   }else extend(root,u,y,ban|g[last]);
  }
 }
 void grow(){
  for(int i=0;i<n;i++)for(int b=g[i]>>i<<i;b;b&=b-1){
   int j=low(b);extend(i,j,(1<<i)|(1<<j),(1<<i)-1);
  }
  int t=0;
  for(int d=1;d<=a+2*n+1;d++){
   if(!(d%2))for(int C:cycles)if(2*weight(C)-2==d)
    for(int x=C;x;x&=x-1)if(push(low(x),C^(x&-x),d))return;
   while(t<a&&cost[t]<d){
    int i=pairs[t]/2048,v=pairs[t++]%2048;
    for(int j=0;j<n;j++){
     int b=parity(g[j]&v);
     if((g[i]>>j)&1){if(push(j,v^(b?((1<<i)^(1<<j)):0),d))return;}
     else if(b&&push(j,1<<i,d))return;
    }
   }
  }
  assert(!cycles.empty()&&W.r>0);
 }
 bool blind(int h){
  int f[2048];int todo[2048],z=1;todo[0]=0;
  fill(f,f+M,-1);f[0]=0;
  for(int j=0;j<z;j++){
   int x=todo[j];
   for(int y=h^mul(x);y;y&=y-1){
    int i=low(y),u=x^(1<<i),v=f[x]^parity(x&g[i]&~((2<<i)-1));
    if(f[u]<0){todo[z++]=u;f[u]=v;}else if(v!=f[u])return false;
   }
  }
  return true;
 }
 bool bip(){
  int seen=1,B=0,S=1;
  while(S){
   int A=0;for(int x=S;x;x&=x-1)A|=g[low(x)];
   if(A&S)return false;
   seen|=S;B|=S;S=A&~seen;
  }
  assert(seen==M-1);return true;
 }
 bool invisible(int y){
  for(int i=0;i<a;i++)if((y>>(pairs[i]/2048)&1)&&parity(y&pairs[i]))return false;
  return true;
 }
 void analyze(string s){
  assert(k<=3);
  for(int i=0;i<n;i++)T^=P[i][g[i]&((1<<i)-1)];
  R[0]=0;for(int i=1;i<(1<<k);i++)R[i]=R[i&(i-1)]^rad[low(i)];
  if(a==m-1&&!k)return;
  vector<int> zeros;
  if(a<m-1)for(int i=1;i<M;i++)if(invisible(i)){assert(blind(i));zeros.push_back(i);}
  for(int h=0;h<(1<<k);h++){
   if(a==m-1&&h==0&&k==0)continue;
   Space V,known;int E[11],r=0;
   auto allowed=[&](int x){for(int i=1;i<1<<k;i++)if(!parity(i&h)&&parity(R[i]&x))return false;return true;};
   Space sel;
   for(int y=1;y<M&&r<n-k+(h!=0);y++)if(allowed(y)&&sel.add(y))E[r++]=y;
   assert(r==n-k+(h!=0));
   for(int i=0;i<r;i++)for(int j=0;j<=i;j++){
    int y=i==j?E[i]:E[i]^E[j];U128 z=0;
    for(int l=0;l<a;l++)if((y>>(pairs[l]/2048)&1)&&parity(y&pairs[l]))z|=U128(1)<<l;
    V.add(z);
   }
   for(int y:zeros)if(allowed(y))known.add(Z[y]);
   int loss=r*(r+1)/2-V.r-known.r;
   if(!loss)continue;
   bool tr=known.add(T);
   // X must be symmetric on the radical subspace orthogonal to h.
   int basis[3],l=0;Space lin;
   for(int v=1;v<(1<<k);v++)if(!parity(v&h)&&lin.add(v))basis[l++]=R[v];
   bool odd=false;int witness=0;
   for(int b=1;b<(1<<(l*(l+1)/2));b++){
    int diag=0,res=0;
    for(int i=0;i<l;i++)for(int j=0;j<=i;j++)if(b>>(i*(i+1)/2+j)&1){
     if(i==j){diag^=basis[i];res^=basis[i];}
     res^=Q(basis[i])*basis[j];if(i!=j)res^=Q(basis[j])*basis[i];
    }
    if(!res&&q(diag)){odd=true;witness=b;}
   }
   if(loss==1&&tr&&!odd)continue;
   cout<<s<<" "<<h<<" "<<loss<<" "<<tr<<" "<<odd<<" "<<witness<<" "<<a<<" "<<2*depth<<"\n";
  }
 }
};
#ifndef LIBRARY
int main(){
 string s;map<pair<int,int>,int>hist;int c=0,eligible=0;
 while(cin>>s){
  Check A(s);if(!N)init(A.n);assert(N==A.n);
  c++;
  if(A.k+A.n>12||A.bip())continue;
  eligible++;A.grow();assert(A.depth*2<=52);
  if(A.a==10){
   for(int i=0;i<11;i++)assert(weight(A.g[i])==2);
   assert(!A.Q(A.rad[0]));Space blind;
   for(int i=1;i<A.M;i++)if(A.invisible(i)){assert(A.blind(i));blind.add(Z[i]);}
   assert(blind.r==56);
  }
  hist[{A.a,A.depth*2}]++;
  if(A.a<65)A.analyze(s);
 }
 cerr<<c<<" connected, "<<eligible<<" eligible\n";
 for(auto [a,t]:hist)cerr<<a.first<<" "<<a.second<<" "<<t<<"\n";
}
#endif
