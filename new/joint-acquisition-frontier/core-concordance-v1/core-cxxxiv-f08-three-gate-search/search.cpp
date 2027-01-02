#include <bits/stdc++.h>
using namespace std;
using U=unsigned long long;
struct V {U a,b; V operator^(V v)const{return {a^v.a,b^v.b};} V operator&(V v)const{return {a&v.a,b&v.b};}};
V base[12],lin[4096];
struct C {unsigned w[9];};
V ev(unsigned w,V*g,int n){V r=lin[w&4095];for(int j=0;j<n;j++)if(w>>(12+j)&1)r=r^g[j];return r;}
int score(C c){ V g[3],y[3];for(int j=0;j<3;j++){g[j]=ev(c.w[2*j],g,j)&ev(c.w[2*j+1],g,j);y[j]=g[j]^lin[c.w[6+j]];}
 int s=0;for(int z=0;z<16;z++){int used[8]={};for(int j=0;j<4;j++){int i=z+16*j;int v=(y[0].a>>i&1)+2*(y[1].a>>i&1)+4*(y[2].a>>i&1);s+=used[v]++;}for(int j=0;j<2;j++){if(!z&&!j)continue;int i=z+16*j;int v=(y[0].b>>i&1)+2*(y[1].b>>i&1)+4*(y[2].b>>i&1);s+=used[v]++;}}return s;}
int main(int argc,char**argv){mt19937 rng(argc>1?atoi(argv[1]):1234);for(int i=0;i<64;i++)for(int j=0;j<6;j++)if(i>>j&1)base[j].a|=1ULL<<i;for(int i=0;i<32;i++)for(int j=0;j<5;j++)if(i>>j&1)base[6+j].b|=1ULL<<i;base[11]={~0ULL,0xffffffffULL};for(int w=1;w<4096;w++){int t=__builtin_ctz(w);lin[w]=lin[w&(w-1)]^base[t];}
 int best=1000;auto start=chrono::steady_clock::now();
 for(int rep=0;rep<100000;rep++){C c;for(int j=0;j<6;j++)c.w[j]=rng()&((1u<<(12+j/2))-1);for(int j=6;j<9;j++)c.w[j]=rng()&4095;int s=score(c);for(int it=0;it<30000;it++){C d=c;int w=rng()%9;int width=12+(w<6?w/2:0);if(rng()%10==0)d.w[w]=rng()&((1u<<width)-1);else d.w[w]^=1u<<(rng()%width);int t=score(d);double temp=0.25+1.8*(1.0-it/30000.0);if(t<=s||generate_canonical<double,32>(rng)<exp((s-t)/temp)){c=d;s=t;}if(s<best){best=s;cerr<<"best "<<s<<" rep "<<rep<<" it "<<it<<" ";for(auto x:c.w)cerr<<x<<" ";cerr<<endl;if(!s){for(auto x:c.w)cout<<x<<" ";cout<<endl;return 0;}}}
 if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>130)break;
 }
}
