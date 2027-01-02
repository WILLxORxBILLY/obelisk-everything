#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>
#include <bit>
using namespace std;
using U=unsigned;
int main(int argc,char **){
 int g[8],r[8];for(auto&x:g)cin>>x;
 U force;const U N=1u<<28;
 vector<U> need(N);
 int count=0;
 while(cin>>force){
  ++count;
  for(auto&x:r)cin>>x;
  int p[8];iota(p,p+8,0);
  do{
   U diff=0;
   for(int i=0,k=0;i<8;i++)for(int j=i+1;j<8;j++,k++)
    diff|=(((r[p[i]]>>p[j])^(g[i]>>j))&1)<<k;
   need[diff]|=force;
  }while(next_permutation(p,p+8));
 }
 for(U bit=1;bit<N;bit*=2)
  for(U k=0;k<N;k+=2*bit)
   for(U i=k;i<k+bit;i++)need[i+bit]|=need[i];
 int best[29];fill_n(best,29,29);
 U ex[29]={};long ways[29]={};
 for(U i=0;i<N;i++)if(need[i]<N){
  int holes=popcount(i),cost=popcount(need[i]);
  if(argc>1 && holes>=12 && holes<=17 && cost<=holes) cerr<<i<<" "<<need[i]<<"\n";
  if(cost<best[holes]){best[holes]=cost;ex[holes]=i;ways[holes]=0;}
  if(cost==best[holes])ways[holes]++;
 }
 cout<<"shapes "<<count<<"\n";
 for(int i=0;i<=28;i++)cout<<i<<" "<<best[i]<<" "<<ways[i]<<" "<<ex[i]<<" "<<need[ex[i]]<<"\n";
}
