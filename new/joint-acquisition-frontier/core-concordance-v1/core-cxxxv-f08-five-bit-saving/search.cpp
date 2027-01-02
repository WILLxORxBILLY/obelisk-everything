#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct V {U w[4]; V operator^(const V&v) const {V t;for(int i=0;i<4;i++)t.w[i]=w[i]^v.w[i];return t;} V operator&(const V&v)const{V t;for(int i=0;i<4;i++)t.w[i]=w[i]&v.w[i];return t;} V operator~()const{V t;for(int i=0;i<4;i++)t.w[i]=~w[i];return t;}};
V base[9],lin[512]; struct C{unsigned w[9];};
V ev(unsigned w,V*g,int n){V r=lin[w&511];for(int j=0;j<n;j++)if(w>>(9+j)&1)r=r^g[j];return r;}
int score(C &c){ V g[2][3], y[3];for(int j=0;j<3;j++){for(int s=0;s<2;s++){// 8 input coefficients per side, shared constant and earlier gates coefficients
 unsigned l=((c.w[2*j]>>(8*s))&255)|((c.w[2*j]>>16)<<8);
 unsigned r=((c.w[2*j+1]>>(8*s))&255)|((c.w[2*j+1]>>16)<<8);
 g[s][j]=ev(l,g[s],j)&ev(r,g[s],j);}
 y[j]=g[0][j]^g[1][j]^lin[c.w[6+j]&255];}
 V hit=(~y[0])&(~y[1])&(~y[2]);int n=0; for(U v:hit.w)n+=__builtin_popcountll(v);return n-1;}
int main(int argc,char**argv){mt19937 r(argc>1?atoi(argv[1]):123);for(int i=0;i<256;i++)for(int j=0;j<8;j++)if(i>>j&1)base[j].w[i/64]|=1ULL<<(i%64);for(auto &x:base[8].w)x=~0ULL;for(int i=1;i<512;i++)lin[i]=lin[i&(i-1)]^base[__builtin_ctz(i)];
 int best=999;auto start=chrono::steady_clock::now();for(int rep=0;rep<100000;rep++){C c;for(int j=0;j<6;j++)c.w[j]=r()&((1u<<(17+j/2))-1);for(int j=6;j<9;j++)c.w[j]=r()&255;int s=score(c);
 for(int it=0;it<50000;it++){C d=c;int w=r()%9, width=w<6?17+w/2:8; if(r()%15==0)d.w[w]=r()&((1u<<width)-1);else d.w[w]^=1u<<(r()%width);int t=score(d);double T=.15+2.8*(1.-it/50000.);if(t<=s||generate_canonical<double,32>(r)<exp((s-t)/T)){c=d;s=t;}if(s<best){best=s;cerr<<"best "<<s<<" rep "<<rep<<" it "<<it<<" ";for(auto x:c.w)cerr<<x<<" ";cerr<<endl;if(s==0){for(auto x:c.w)cout<<x<<" ";cout<<endl;return 0;}}}
 if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>120)break;
 }}
