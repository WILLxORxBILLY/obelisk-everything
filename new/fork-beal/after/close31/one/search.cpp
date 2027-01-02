#include <bits/stdc++.h>
using namespace std;
#ifdef NDEBUG
#error Keep assertions enabled
#endif
static_assert(numeric_limits<unsigned>::digits >= 32);
// One row per four-bit word. Columns are x,1,A,B. The two raw factor planes
// are complementary, and c records both possible uses of A in B.
struct Gate {
 int d[16];
};
vector<Gate> glist;
void prepare(){
 for(int u=1;u<16;u++)for(int v=u+1;v<16;v++)if(v<(u^v))
 for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)if(b<(a^b)){
   int image=0;
   for(int x=0;x<16;x++){
     int y=(x&1?u:0)^(x&2?v:0)^(x&4?a:0)^(x&8?b:0);image|=1<<y;
   }
   if(image!=65535)continue;
   for(int c=0;c<4;c++){
     Gate g{};
     for(int x=0;x<16;x++){
       int r=__builtin_parity(x&u)&__builtin_parity(x&v);
       int s=(__builtin_parity(x&a)^(r&c))&(__builtin_parity(x&b)^(r&c>>1));
       g.d[x]=16+x+32*r+64*s;
     }
     glist.push_back(g);
   }
 }
 assert(glist.size()==2240);
}
unsigned odd[32];
int residue[65536];
vector<int> validg[65536];
// Subtract the affine interpolant on zero and the four unit vectors.
// Index all pairs of products by their four possible answer residues.
void optimize(){
 for(int d=0;d<32;d++)for(int z=0;z<32;z++)if(__builtin_parity(d&z))odd[d]|=1u<<z;
 for(int k=0;k<65536;k++){
   int z=k;
   if(z&1)z^=65535;
   for(int i=1;i<16;i*=2)if(z>>i&1)for(int j=0;j<16;j++)if(j&i)z^=1<<j;
   residue[k]=z;
 }
 for(int i=0;i<2240;i++){
   int a=0,b=0;
   for(int x=0;x<16;x++){
     if(glist[i].d[x]&32)a|=1<<x;
     if(glist[i].d[x]&64)b|=1<<x;
   }
   for(int q:{0,a,b,a^b})validg[residue[q]].push_back(i);
 }
}
struct Checker {
 unsigned r[16], choices[16];
 int eq[16], var[16], num[16], cells[16][16];

 // Assign just the seven independent evaluation rows. A dependent row
 // is checked as soon as the last basis row in its expression is set.
 bool check(int k){
  if(k==7)return true;
  unsigned m=choices[k];
  while(m){
    int z=__builtin_ctz(m);m&=m-1;var[k]=z;
    bool ok=true;
    for(int j=0;j<num[k];j++){
      int x=cells[k][j],v=z;
      for(int i=eq[x]^(1<<k);i;i&=i-1)v^=var[__builtin_ctz(i)];
      if(!(r[x]>>v&1)){ok=false;break;}
    }
    if(ok&&check(k+1))return true;
  }
  return false;
 }
 bool fit(){
   int idx[16];iota(idx,idx+16,0);
   sort(idx,idx+16,[&](int x,int y){return __builtin_popcount(r[x])<__builtin_popcount(r[y]);});
   // Every forced output parity must be in this span. Any one such
   // test suffices for pruning. Pick the smallest list, or all pairs.
   int key=0;
   for(int y=1;y<32;y++){
     int a=0,i=0;
     for(;i<16;i++){
       if(odd[y]&r[i]){
         if(~odd[y]&r[i])break;
         a|=1<<i;
       }
     }
     if(i==16&&validg[residue[a]].size()<validg[key].size())key=residue[a];
   }
   for(int j:validg[key]){
     auto &g=glist[j];
     int b[7]={},ret[7],k=0;
     memset(num,0,sizeof(num));
     for(int x:idx){
       int l=g.d[x],w=0;
       while(l){
         int p=__lg(l);
         if(!b[p]){
           b[p]=l;ret[p]=w^(1<<k);choices[k++]=r[x];break;
         }
         l^=b[p];w^=ret[p];
       }
       if(!l){eq[x]=w;int t=__lg(w);cells[t][num[t]++]=x;}
     }
     assert(k==7);
     if(check(0))return true;
   }
   return false;
 }
};
long long solved;

int f[256],id;
int pc(unsigned x){return __builtin_popcount(x);}
long long p1,p2,drops[17];
int phi[8][256][256];
struct Closure{
 int p,q,c,g,h;
 unsigned sets[16];
 void last() {
   p2++;
   Checker tr;copy(sets,sets+16,tr.r); if(tr.fit())solved++;
   int k=0;
   for(auto a:sets)if(pc(a)==1)k++;
   drops[k]++;
 }
};
int mask(int p,int q){
 int m=p&-p,d=q&m?p^q:q;
 return m|(d&-d);
}
// Each a[y] is a bit set of admissible three-bit answers on this
// quotient word. For gate three choose one direction plane, output column
// c and both slopes modulo c. Pass five-bit sets to the last check.
void second(int p,int q,int a[64]){
 p1++;
 for(int c=1;c<8;c++){
   int S[64];
   for(int b=1;b<64;b++){
     int m=255;
     for(int y=0;y<64&&m;y++)m&=phi[c][a[y]][a[y^b]];
     S[b]=m;
   }
   for(int b=1;b<64;b++)if(S[b])
   for(int d=b+1;d<64;d++)if(d<(b^d)&&S[d]&&S[b^d]){
    int m=mask(b,d);
    for(int g=0;g<8;g++)if(g<(g^c)&&(S[b]>>g&1))
    for(int h=0;h<8;h++)if(h<(h^c)&&(S[d]>>h&1)&&(S[b^d]>>(g^h)&1)){
      Closure z{p,q,c,g,h,{}};
      int n=0;
      for(int i=0;i<64;i++)if(!(i&m)){
       unsigned r=0;
       for(int x=0;x<8;x++)if(a[i]>>x&1){
        for(int u=0;u<2;u++)for(int v=0;v<2;v++){
          if(((a[i^b]>>(x^g^(v*c)))&1)&&((a[i^d]>>(x^h^(u*c)))&1)&&((a[i^b^d]>>(x^g^h^((u^v^1)*c)))&1))
             r|=1u<<(4*(x^((u&v)*c))+u+2*v);
        }
       }
       if(!r)break;
       z.sets[n++]=r;
      }
      if(n==16)z.last();
    }
   }
 }
}
// Every plane once. Coordinates without the two pivot bits form a
// linear transversal, iterated in ordinary binary index order.
void first(){
 for(int p=1;p<256;p++)for(int q=p+1;q<256;q++)if(q<(p^q)){
   int m=mask(p,q),a[64],n=0;
   for(int i=0;i<256;i++)if(!(i&m)){
     int r=0;
     for(int x=0;x<8;x++){
       int u=x&1,v=x/2&1,w=x/4;
       if((f[i]<0||f[i]==(w^(u&v)))&&(f[i^p]<0||f[i^p]==(w^((u^1)&v)))&&
          (f[i^q]<0||f[i^q]==(w^(u&(v^1))))&&(f[i^p^q]<0||f[i^p^q]==(w^((u^1)&(v^1)))))r|=1<<x;
     }
     if(!r)break;
     a[n++]=r;
   }
   if(n==64)second(p,q,a);
 }
}
int main(){
 prepare();optimize();
 for(int c=1;c<8;c++)for(int a=1;a<256;a++)for(int b=1;b<256;b++)
 for(int x=0;x<8;x++)if(a>>x&1)for(int y=0;y<8;y++)if(b>>y&1)
 phi[c][a][b]|=(1<<(x^y))|(1<<(x^y^c));
 cout<<"case_id,planes,extensions,solutions";
 for(int i=0;i<=16;i++)cout<<",forced_"<<i;
 cout<<endl;
 while(cin>>id){
 for(auto &x:f){cin>>x;assert(cin&&x>=-1&&x<=1);}
 solved=p1=p2=0;memset(drops,0,sizeof drops);first();
 cout<<id<<","<<p1<<","<<p2<<","<<solved;
 for(auto x:drops)cout<<","<<x;
 cout<<endl;
 assert((solved!=0)==(id==1));
 }
}
