// Exact small-instance check. Hash collisions are resolved by full key equality.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
int E[8][8];
int main(){
 for(int n=1;n<=7;n++){
  int m=0,adj=0;
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   E[i][j]=E[j][i]=1<<m++;
   if(j==i+1)adj|=E[i][j];
  }
  int N=1<<m;
  vector<array<int,6>> trans(N);
  vector<int> cls(N),next(N),blocks(N);
  int merged=0;
  for(int s=0;s<N;s++){
   for(int i=0;i<n-1;i++){
    int j=i+1,t=s;
    if(s&E[i][j])for(int k=0;k<n;k++)if(k!=i&&k!=j){
     int a=!!(s&E[i][k]),b=!!(s&E[j][k]);
     if(b)t^=E[i][k];
     if(a!=b)t^=E[j][k];
    }
    trans[s][i]=t;
   }
   int group[8];for(int i=0;i<n;i++)group[i]=i;
   for(;;){
    int g=-1;
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
     if(group[j]==group[i]+1&&(s&E[i][j]))g=group[i];
    if(g<0)break;
    for(int i=0;i<n;i++)group[i]-=group[i]>g;
   }
   merged+=group[n-1]==0;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
    if(group[i]==group[j])blocks[s]|=s&E[i][j];
  }
  cout<<"n="<<n<<" matrices="<<N<<" merged="<<merged<<" depths: 1";
  vector<int> indexes(2*N);
  auto same=[&](int i,int j){
   if((i&adj)!=(j&adj))return false;
   for(int a=0;a<n-1;a++)if(cls[trans[i][a]]!=cls[trans[j][a]])return false;
   return true;
  };
  int old=1;
  while(true){
   fill(indexes.begin(),indexes.end(),-1);int count=0;
   for(int i=0;i<N;i++){
    unsigned long long h=(i&adj)+1;
    for(int a=0;a<n-1;a++)h=(h^cls[trans[i][a]])*0x9e3779b97f4a7c15ULL;
    int k=(h^(h>>32))&(2*N-1);
    while(indexes[k]>=0&&!same(i,indexes[k])) k=(k+1)&(2*N-1);
    if(indexes[k]<0)indexes[k]=i,next[i]=count++;
    else next[i]=next[indexes[k]];
   }
   cout<<" "<<count;
   cls.swap(next);
   if(count==old)break;
   old=count;
  }
  vector<int> a(N,-1),b(N,-1);
  for(int i=0;i<N;i++){
   int u=cls[i],v=blocks[i];
   if(a[u]==-1)a[u]=v;
   if(b[v]==-1)b[v]=u;
   assert(a[u]==v&&b[v]==u);
  }
  cout<<" equal partitions"<<endl;
 }
}

