#include <vector>
#include <algorithm>
#include <cstdio>
#include <map>
using namespace std;
using U=unsigned long long;
int N,n;
vector<U> obs;
vector<int> ans;
int id[18][800],tab[1600];
int root(int *p,int x){return p[x]==x?x:p[x]=root(p,p[x]);}
bool join(int *p,int i,int j){
  i=root(p,i);j=root(p,j);
  if(i==j)return false;
  p[i]=j;return true;
}
bool step(int a,int b,int i){
  bool changed=false;
  fill(tab,tab+N*2,-1);
  for(int j=0;j<N;j++){
    int k=root(id[a],j)*2+((obs[j]>>i)&1);
    if(tab[k]==-1)tab[k]=j;
    else changed|=join(id[b],j,tab[k]);
  }
  return changed;
}
bool test(const vector<int>&Q){
  for(int i=0;i<=n;i++)for(int j=0;j<N;j++)id[i][j]=j;
  map<int,int>s;
  for(int j=0;j<N;j++){
    join(id[0],j,0);
    if(s.count(ans[j]))join(id[n],j,s[ans[j]]);
    s[ans[j]]=j;
  }
  for(;;){
    bool change=false;
    for(int i=0;i<n;i++)change|=step(i,i+1,Q[i]);
    for(int j=0;j<N;j++)if(ans[j]!=ans[root(id[n],j)])return false;
    for(int i=n;i>0;i--)change|=step(i,i-1,Q[i-1]);
    if(!change)return true;
  }
}
int main(){
 if(scanf("%d%d",&N,&n)!=2||N>800||n>17)return 2;
 ans.resize(N);obs.resize(N);
 for(int i=0;i<N;i++)if(scanf("%d%llu",&ans[i],&obs[i])!=2)return 2;
 vector<int>q(n);
 int count=0;
 while(scanf("%d",&q[0])==1){
   for(int j=1;j<n;j++)if(scanf("%d",&q[j])!=1)return 2;
   if(test(q))printf("%d\n",count);
   ++count;
 }
 fprintf(stderr,"%d lists\n",count);
}
