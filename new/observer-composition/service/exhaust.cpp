// Direct slot evaluator over all 2 x 64 x 256 fields. Checks the stored word,
// every boundary slot, every actual payload excursion and intermediate ranges.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
#ifdef NDEBUG
#error Assertions required.
#endif
using byte8=uint8_t;
constexpr int N=32768;
int bit(int x,int y){return popcount((unsigned)x&y)%2;}
int q(int x){return bit(x,x>>4);}
int b(int a,int x){return bit(x,a>>4)^bit(a,x>>4);}
int mult(int u,int v){
  int x=0;
  for(int i=0;i<4;i++){if(v>>i&1)x^=u;u<<=1;if(u&64)u^=67;}
  return x;
}
int site(int i,int y){return i<=8?1<<(i-1):i==26?1+2*y:i==27?1:37*i%256;}
int main(){
  int capacity,c1,c2,c3,c4,c5,blank;
  cin>>capacity>>blank>>c1>>c2>>c3>>c4>>c5;assert(cin);
  ifstream src("program.bin",ios::binary);
  vector<array<byte8,N>> x(capacity),exp(23);
  array<int,N> changes{},onSite{},hit{},second{};
  for(int j=0;j<N;j++){
    int y=j>>14, a=j&255, t=(j>>8)&63;
    for(int i=1;i<=8;i++)x[i][j]=1<<(i-1);
    for(int i=1;i<=63;i++)x[i+8][j]=site(i,y);
    x[72][j]=a;x[73][j]=t;
    auto active=[&](int s){return s&&q(a)&&b(a,site(s,y))?s:0;};
    int i=active(t),v=i?(site(i,y)>>1&1):0,r=i^v,k=active(r);
    hit[j]=i;second[j]=k;
    auto encode=[&](int n){return n?(a>>4)+(mult(n,a>>4)<<4):0;};
    for(int s=0;s<10;s++){exp[s][j]=encode(i)>>s&1;exp[s+13][j]=encode(k)>>s&1;}
    exp[10][j]=i;exp[11][j]=v;exp[12][j]=r;
  }
  auto boot=x;
  int maxRange=0,nonActor=0,siteRange=0,where=0,slot=0;
  array<array<byte8,256>,256> prod{};
  for(int a=0;a<256;a++)for(int t=0;t<256;t++)prod[a][t]=b(a,t)?a:0;
  for(int step=1;step<=c5;step++){
    byte8 raw[5];assert(src.read((char*)raw,5));
    int t=raw[0]+256*raw[1],a=raw[2]+256*raw[3],kind=raw[4];
    assert(0<t&&t<capacity&&a>=0&&a<capacity&&a!=t&&kind<=1);
    array<bool,256> seen{};
    for(int j=0;j<N;j++){
      int g=x[a][j],old=x[t][j];
      int d=kind?prod[g][old]:g;
      if(t>=9&&t<=71){
        assert(kind);
        int i=step<=c2||step>c5-c2?hit[j]:second[j];
        assert(d==((i==t-8)?(j&255):0));
        onSite[j]+=!!d;
      }
      x[t][j]=old^d;seen[old^d]=true;changes[j]+=!!d;
    }
    int n=0;for(auto v:seen)n+=v;
    if(n>maxRange){maxRange=n;where=step;slot=t;}
    if(t>=9&&t<=71)siteRange=max(siteRange,n);else if(t!=72)nonActor=max(nonActor,n);
    if(step==c2||step==c3||step==c4){
      int k=step==c2?10:step==c3?13:23;
      for(int i=0;i<capacity;i++){
        if(i>=74&&i<74+k)assert(x[i]==exp[i-74]);
        else if(i<97||i>=blank)assert(x[i]==boot[i]);
      }
    }
  }
  assert(src.peek()==EOF && x==boot);
  int lo=c5,hi=0,single=0,pair=0;
  for(int j=0;j<N;j++){
    assert(onSite[j]==4*(!!hit[j]+!!second[j]));
    lo=min(lo,changes[j]);hi=max(hi,changes[j]);single+=!!hit[j];pair+=!!second[j];
  }
  cout<<"Inputs "<<N<<" first live "<<single<<" second live "<<pair<<'\n';
  cout<<"Peak updated alphabet "<<maxRange<<" first step "<<where<<" at slot "<<slot
      <<" off-site "<<nonActor<<" on-site "<<siteRange<<'\n';
  cout<<"Total instructions "<<c5<<" effective range "<<lo<<".."<<hi<<". Every receipt, site write, reply, work release and undo passed.\n";
}
