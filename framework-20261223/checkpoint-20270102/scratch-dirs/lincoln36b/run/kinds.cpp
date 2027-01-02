// Every world of the sum on 2n = 4 and 6 dimensions, by brute force: sets of nonzero vectors over two answers, closed under "u and v other: u + v is there", that hang together.
// All such sets that hold a fixed first pair are reached by adding one linked vector at a time and closing. Kept: those in which no two things are the same to all. Counted by size, by how many others each thing has, and by how many sets there are.
#include <cstdio>
#include <vector>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <cstdint>
using namespace std; typedef uint64_t S;
int n,N; int B(int a,int b){ int s=0; for(int i=0;i<n;i++) s^=((a>>(2*i))&1)&((b>>(2*i+1))&1)^((a>>(2*i+1))&1)&((b>>(2*i))&1); return s; }
S row[64];
S close(S s,int v){ vector<int> q{v}; while(!q.empty()){ int a=q.back(); q.pop_back(); if(s>>a&1) continue; s|=S(1)<<a; for(S t=s&row[a];t;t&=t-1){ int c=a^__builtin_ctzll(t); if(!(s>>c&1)) q.push_back(c);} } return s; }
int main(){ for(n=1;n<=3;n++){ N=1<<2*n; for(int a=0;a<N;a++){ row[a]=0; for(int b=0;b<N;b++) if(B(a,b)) row[a]|=S(1)<<b; }
  unordered_set<S> seen; S s0=close(close(0,1),2); vector<S> q{s0}; seen.insert(s0);
  while(!q.empty()){ S s=q.back(); q.pop_back(); for(int v=1;v<N;v++) if(!(s>>v&1)&&(s&row[v])){ S t=close(s,v); if(seen.insert(t).second) q.push_back(t);} }
  map<string,long> out; long bad=0;
  for(S s:seen){ set<S> r; bool same=false; map<int,int> deg; for(S t=s;t;t&=t-1){ S x=s&row[__builtin_ctzll(t)]; if(!r.insert(x).second) same=true; deg[__builtin_popcountll(x)]++; }
    if(same){bad++;continue;} string k=to_string(__builtin_popcountll(s))+" things, others of each:"; for(auto&d:deg) k+=" "+to_string(d.first)+" (x"+to_string(d.second)+")"; out[k]++; }
  printf("%d dimensions: %zu sets that hang together and hold the first pair; %ld of them have two things the same to all; the rest:\n",2*n,seen.size(),bad); for(auto&o:out) printf("   %s | %ld sets\n",o.first.c_str(),o.second); } }
