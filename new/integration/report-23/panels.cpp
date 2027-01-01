#include <algorithm>
#include <vector>
#include <cstdio>
#include <cstdint>
using namespace std;
using U=unsigned long long;
long long nodes;
int wt(U x){return __builtin_popcountll(x);}
bool lesswt(U a,U b){return wt(a)==wt(b)?a<b:wt(a)<wt(b);}
void run(vector<U> const &A,U picked,U avail,int b) {
 nodes++;
 if(A.empty()){printf("%llu\n",picked);return;}
 if(!b)return;
 int lb=0,m=65;U seen=0,br=0;
 for(auto e:A){
  U k=e&avail;
  if(!k)return;
  if(!(k&seen)){seen|=k;if(++lb>b)return;}
  if(wt(k)<m){m=wt(k);br=k;if(m==1)break;}
 }
 if(b<2){U k=avail;for(auto e:A){k&=e;if(!k)return;}while(k){printf("%llu\n",picked|(k&-k));k&=k-1;}return;}
 vector<U> child;
 while(br){U a=br&-br;br-=a;
  child.clear();
  for(auto e:A)if(!(e&a))child.push_back(e);
  avail^=a;run(child,picked|a,avail,b-1);
 }
}
int main(){U x;vector<U>C,A;int b;scanf("%d",&b);while(scanf("%llu",&x)==1)C.push_back(x);
 sort(C.begin(),C.end(),lesswt);
 for(auto z:C){bool ok=true;for(auto p:A)if((p&z)==p){ok=false;break;}if(ok)A.push_back(z);}
 fprintf(stderr,"%ld %ld\n",C.size(),A.size());
 run(A,0,~0ull,b);fprintf(stderr,"%lld nodes\n",nodes);
}
