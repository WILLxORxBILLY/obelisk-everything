// k makers at once. Every net of others among them. What they would make at once is other to w when an odd number of them is. Seen by the makers alone: is it nothing, or like something the same makers make by twos (only others make, any number of steps)? If neither, it is new.
#include <cstdio>
#include <vector>
#include <cstdint>
using namespace std;
int main(){ for(int k=1;k<=7;k++){ int E=k*(k-1)/2; long tot=0,none=0,maker=0,twos=0,nw=0, h=0,hn=0; long chg[2]={0,0}; bool full=false; long fullnew=0; vector<int> ex;
  for(uint32_t g=0;g<(1u<<E);g++){ int A[7]={},e=0,t=0; for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,t++) if(g>>t&1){A[i]|=1<<j;A[j]|=1<<i;e++;}
    // a thing by the makers' eyes: its row. Things made by twos: vectors v over the makers, row = sum of rows
    auto row=[&](int v){int r=0; for(int i=0;i<k;i++) if(v>>i&1) r^=A[i]; return r;};
    vector<char> in(1<<k,0); vector<int> L; for(int i=0;i<k;i++){in[1<<i]=1;L.push_back(1<<i);}
    for(size_t a=0;a<L.size();a++) for(size_t b=0;b<=a;b++) if(__builtin_parity(row(L[a])&L[b])){int c=L[a]^L[b]; if(!in[c]){in[c]=1;L.push_back(c);} }
    vector<char> seen(1<<k,0); for(int v:L) seen[row(v)]=1; int all=(1<<k)-1, r=row(all); tot++;
    int s=1; for(bool ch=true;ch;){ch=false; for(int i=0;i<k;i++) if((s>>i&1)&&(A[i]&~s)){s|=A[i];ch=true;}} bool hang=s==all; h+=hang;
    bool mk=false; for(int i=0;i<k;i++) if(A[i]==r) mk=true;
    if(r==0) none++; else if(mk) maker++; else if(seen[r]) twos++; else { nw++; hn+=hang; chg[(k+e)&1]++; if(ex.empty()) ex.assign(A,A+k); if(e==E) fullnew=1; } }
  printf("%d at once: nets %ld | nothing %ld | a maker again %ld | what they make by twos %ld | NEW to its makers %ld (hanging together %ld of %ld; all other to each other: %s; with charge %ld, without %ld)",k,tot,none,maker,twos,nw,hn,h,fullnew?"new":"not new",chg[1],chg[0]);
  if(!ex.empty()){printf(" e.g. "); for(int i=0;i<k;i++)for(int j=i+1;j<k;j++) if(ex[i]>>j&1) printf("%d-%d ",i,j);} printf("\n"); } }
