// Independent exhaustive certificate over ALL cold endpoints, 1..6 interior vertices.
// No search machinery. For each fixed internal graph and left column, form both
// the span of sampled displacement vectors and the 64-way right-column replies.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
int bits(int x){return __builtin_popcount(x);}
struct Rank{
  unsigned piv[6]={};int count=0;
  void add(unsigned v){for(int i=5;i>=0;i--)if((v>>i)&1){
    if(piv[i])v^=piv[i];else {piv[i]=v;++count;return;}
  }}
};
int main(int argc,char **argv){
  assert(argc==4);
  int k=stoi(argv[1]); string w=argv[2];
  assert(1<=k&&k<=6&&!w.empty());
  for(auto c:w)assert(c>='0'&&c<'0'+k);
  vector<int> ix;string s=argv[3];
  for(size_t i=0,j;i<s.size();i=j+1){
    j=s.find(',',i);ix.push_back(stoi(s.substr(i,j-i)));
    if(j==string::npos)break;
  }
  int N=1<<k, graphs=1<<(k*(k-1)/2),L=ix.size();
  assert(L>0 && ix.back()==int(w.size()) && ix.front()>0 && is_sorted(ix.begin(),ix.end()));
  assert(unique(ix.begin(),ix.end())==ix.end());
  vector<long long> count(L),uniqueCount(L);vector<string> singleton(L);
  long long misses=0,checked=0;
  U dot[64]={};for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(bits(i&j)%2)dot[i]|=U(1)<<j;
  for(int M=0;M<graphs;M++){
    int b[6]={},c[6]={};
    for(int i=0,t=0;i<k;i++){
      for(int j=i+1;j<k;j++,t++)if(M&(1<<t)){b[i]|=1<<j;b[j]|=1<<i;}
    }
    for(int i=0;i<k;i++)c[i]=b[i]|(1<<i);
    for(int t=0;t<k;t++)for(int i=0;i<k;i++)if(c[i]>>t&1)c[i]|=c[t];
    // Full-time rank criterion over initial syndromes, independently of sampling.
    Rank event[6];int r[6]={};
    for(int i=0;i<k;i++)r[i]=1<<i;
    for(auto a:w){
      int i=a-'0';event[i].add(r[i]);
      for(int j=0;j<k;j++)if(b[i]>>j&1)r[j]^=r[i];
    }
    for(int j=0;j<k;j++)assert(event[j].count==bits(c[j]));
    for(int x=0;x<N;x++){
      int support=0;
      for(int i=0;i<k;i++)if(x>>i&1)support|=c[i];
      int h=x,z=0,p=0;U seen=0,twice=0;
      U A[400]={};assert(L<=400);Rank observed;
      for(int t=1;t<=int(w.size());t++){
        int i=w[t-1]-'0';
        if(h>>i&1){z^=1<<i;h^=b[i];}
        if(t==ix[p]){
          observed.add(z);
          U ans=A[p]=dot[z];
          count[p]+=__builtin_popcountll(ans&~seen);
          twice|=ans&seen;seen|=ans;p++;
        }
      }
      assert(observed.count==bits(support)&&p==L);
      // Check every y directly against connectivity, without assuming the theorem.
      for(int y=0;y<N;y++){assert(bool(seen>>y&1)==bool(support&y));misses+=!(support&y);checked++;}
      U single=seen&~twice;
      if(single)for(int j=0;j<L;j++)if(A[j]&single){
        uniqueCount[j]+=__builtin_popcountll(A[j]&single);
        if(singleton[j].empty())singleton[j]="["+to_string(M)+","+to_string(x)+","+to_string(__builtin_ctzll(A[j]&single))+"]";
      }
    }
  }
  cout<<"{\"k\":"<<k<<",\"graphs\":"<<graphs<<",\"cases\":"<<checked<<",\"disconnected\":"<<misses<<",\"first\":[";
  for(int i=0;i<L;i++)cout<<(i?",":"")<<count[i];
  cout<<"],\"unique\":[";
  for(int i=0;i<L;i++){assert(uniqueCount[i]>0);cout<<(i?",":"")<<uniqueCount[i];}
  cout<<"],\"witness\":[";
  for(int i=0;i<L;i++)cout<<(i?",":"")<<singleton[i];cout<<"]}\n";
}
