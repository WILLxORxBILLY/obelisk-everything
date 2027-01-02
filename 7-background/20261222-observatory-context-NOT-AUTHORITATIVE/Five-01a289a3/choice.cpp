#include <iostream>
#include <array>
#include <algorithm>
#include <cassert>
#include <vector>
#include <map>
#include <fstream>
#include <numeric>
using namespace std;
struct Edge{int a,c,i,j;};
struct DS{
 vector<int>d,r,p;
 DS():d(82944),r(82944),p(82944){iota(d.begin(),d.end(),0);}
 int get(int i){if(i==d[i])return i;int a=d[i];d[i]=get(a);p[i]^=p[a];return d[i];}
 bool join(int i,int j){int u=get(i),v=get(j),b=p[i]^p[j]^1;if(u==v)return !b;if(r[u]>r[v])swap(u,v);d[u]=v;p[u]=b;r[v]+=r[u]==r[v];return true;}
};
int main(){
 vector<vector<pair<int,int>>>A(16),C(180);ifstream f("edges.bin",ios::binary);Edge e;int n=0;
 while(f.read((char*)&e,sizeof e)){A[e.a].emplace_back(e.i,e.j);C[e.c].emplace_back(e.i,e.j);n++;}
 assert(n==12171776);
 for(auto D:{&A,&C}){
  int k=0;map<vector<pair<int,int>>,int> distinct;
  for(auto &v:*D){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());DS q;bool ok=1;for(auto [i,j]:v)if(!q.join(i,j)){ok=0;break;}k+=ok;distinct[v]++;}
  cout<<D->size()<<" masks, "<<k<<" suffice, "<<distinct.size()<<" conflict sets"<<endl;
  if(k!=(int)D->size())continue;
  vector<vector<pair<int,int>>>g;
  for(auto&[v,c]:distinct)g.push_back(v);
  if(g.size()>16)continue;
  for(int m=1;m<(1<<(g.size()-1));m++){
   DS h[2];bool ok=1;for(int i=0;i<g.size()&&ok;i++)for(auto [u,v]:g[i])if(!h[m>>i&1].join(u,v)){ok=0;break;}
   if(ok){cout<<"two advice groups ";for(auto&v:*D)cout<<((m>>(find(g.begin(),g.end(),v)-g.begin()))&1);cout<<endl;break;}
  }
 }
}
