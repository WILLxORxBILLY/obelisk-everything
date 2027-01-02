// Meet two balls using time shift, an automorphism of the stream-basis graph.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using State=array<int,6>;
int T[21][21],S[21],inv[21],power[6];
int key(const State& a){int h=0;for(int i:a)h=21*h+i;return h;}
int shift(int h,const int *map){
 int s=0;
 for(int j=0;j<6;j++){s+=map[h%21]*power[j];h/=21;}
 return s;
}
int main(){
 int m;cin>>m;assert(m==96);
 for(auto &row:T)fill(row,row+21,-1);
 while(m--){
  int a,b,c;cin>>a>>b>>c;
  assert(cin && a>=0 && a<21 && b>=0 && b<21 && c>=0 && c<21);
  T[a][b]=c;
 }
 for(int i=0;i<21;i++){cin>>S[i];assert(cin&&S[i]>=0&&S[i]<21);inv[S[i]]=i;}
 for(int i=0;i<21;i++)assert(inv[S[i]]==i);
 power[0]=1;for(int i=1;i<6;i++)power[i]=power[i-1]*21;
 vector<unsigned char>D(21*power[5],255);
 int n;cin>>n;assert(n==144);
 vector<int>q;
 for(int row=0;row<n;row++){
  State s;for(int &i:s){cin>>i;assert(cin&&i>=0&&i<21);}
  int h=key(s);D[h]=0;q={h};
  int best=19; // 19 is a lower-bound sentinel meaning >18
  if(shift(h,S)==h)best=0;
  for(size_t k=0;k<q.size();k++){
   int x=q[k],l=D[x]+1;
   if(l>9)break;
   State v;int tmp=x;
   for(int &i:v){i=tmp%21;tmp/=21;}
   for(int a:v)for(int j=0;j<6;j++){
    int z=T[a][v[j]];if(z<0)continue;
    int u=x+power[j]*(z-v[j]);if(D[u]!=255)continue;
    q.push_back(u);D[u]=l;
    // Test both orientations when the second of the two neighbors is discovered.
    best=min(best,l+min(D[shift(u,S)],D[shift(u,inv)]));
   }
  }
  cout<<row<<" "<<q.size()<<" "<<best<<"\n";
  for(int x:q)D[x]=255;
 }
}
