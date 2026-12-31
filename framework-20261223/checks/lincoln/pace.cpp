// Two worlds, each from one x and one y, silent to each other. One act at a time; every ready comparison (ordered pair of others, each once) equally likely. How many acts does each world get?
#include <cstdio>
#include <random>
#include <algorithm>
#include <map>
using namespace std;
struct P{ double n[3]={1,1,0}, done[3]={0,0,0}; double acts=0; // kinds 0 x,1 y,2 both; type i: the pair of kinds without i, makes kind i
 double r(int i){int a=(i+1)%3,b=(i+2)%3; return 2*n[a]*n[b]-done[i];} double all(){return r(0)+r(1)+r(2);} };
int main(){ mt19937_64 g(5); uniform_real_distribution<double> U(0,1);
 map<int,int> small; int runs=2000; double mx=0; for(int t=0;t<runs;t++){ P w[2]; for(int s=0;s<20000;s++){ double a=w[0].all(),b=w[1].all(),x=U(g)*(a+b); int k=x<a?0:1; if(k)x-=a; int i=0; while(i<2&&x>=w[k].r(i)){x-=w[k].r(i);i++;} w[k].done[i]++; w[k].n[i]++; w[k].acts++; }
   int m=min(w[0].acts,w[1].acts); small[m<1?0:m<4?1:m<11?2:m<101?3:m<1001?4:5]++; mx=max(mx,(double)m); }
 printf("%d runs of 20000 acts. Acts of the world that got fewer: 0: %d, 1-3: %d, 4-10: %d, 11-100: %d, 101-1000: %d, more: %d (most %.0f)\n",runs,small[0],small[1],small[2],small[3],small[4],small[5],mx);
 // the same runs twice as long: does the smaller one still move?
 int moved=0; for(int t=0;t<500;t++){ P w[2]; double at=0; for(int s=0;s<200000;s++){ if(s==20000) at=min(w[0].acts,w[1].acts); double a=w[0].all(),b=w[1].all(),x=U(g)*(a+b); int k=x<a?0:1; if(k)x-=a; int i=0; while(i<2&&x>=w[k].r(i)){x-=w[k].r(i);i++;} w[k].done[i]++; w[k].n[i]++; w[k].acts++; } if(min(w[0].acts,w[1].acts)>at) moved++; }
 printf("500 runs of 200000: in %d the smaller world made anything after act 20000\n",moved); }
