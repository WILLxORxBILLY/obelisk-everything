// Own check of the same claim, by another road. Each ready comparison has a clock of its own (rate 1), so the two worlds go on without looking at each other. A world with k ready comparisons waits 1/k on average. The waits add up to something finite: each world runs out at a moment T. One act at a time by even chance is these two runs put in one order. So the world with the smaller T gets all acts from some point on, and the other one stops at that moment.
// Things are followed one by one here (who made whom), not by kinds.
#include <cstdio>
#include <random>
#include <vector>
#include <algorithm>
#include <cmath>
using namespace std;
int main(){ mt19937_64 g(77); exponential_distribution<double> E(1); int runs=400, N=3000; int h[5]={}; double same=0; vector<double> Ts;
  for(int r=0;r<runs;r++){ vector<double> t[2]; double T[2];
    for(int k=0;k<2;k++){ vector<int> kind={1,2}; vector<pair<int,int>> ready={{0,1},{1,0}}; double now=0;
      while((int)kind.size()<N){ now+=E(g)/ready.size(); t[k].push_back(now); size_t i=g()%ready.size(); auto p=ready[i]; ready[i]=ready.back(); ready.pop_back();
        int c=kind.size(); kind.push_back(kind[p.first]^kind[p.second]); for(int d=0;d<c;d++) if(kind[d]!=kind[c]){ready.push_back({c,d});ready.push_back({d,c});} }
      T[k]=now; Ts.push_back(now); }
    int s=T[0]<T[1]?1:0; double end=min(T[0],T[1]); int m=upper_bound(t[s].begin(),t[s].end(),end)-t[s].begin(); h[m<1?0:m<4?1:m<11?2:m<101?3:4]++; }
  sort(Ts.begin(),Ts.end()); printf("%d pairs of worlds, %d things each. A world runs out at T: least %.2f, middle %.2f, most %.2f. Acts the slower world has made when the faster runs out: 0: %d, 1-3: %d, 4-10: %d, 11-100: %d, more: %d\n",runs,N,Ts[0],Ts[Ts.size()/2],Ts.back(),h[0],h[1],h[2],h[3],h[4]); }
