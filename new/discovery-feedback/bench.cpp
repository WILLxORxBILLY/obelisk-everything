#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using B=uint8_t;
struct N{B a,v;uint16_t no,yes;};
struct F{B a,v;};
static_assert(sizeof(N)==6&&sizeof(F)==2);
template<class T>vector<T> load(string f){
 ifstream in(f,ios::binary|ios::ate);size_t n=in.tellg();assert(in&&n%sizeof(T)==0);
 vector<T> v(n/sizeof(T));in.seekg(0);in.read((char*)v.data(),n);assert(in);return v;
}
vector<N> p;vector<F> fix;
vector<B> rows;
static inline B readslot(B a,B y){return (a>>5)?2-y:y;}
__attribute__((noinline)) U feedback(const B*r){
 U z=1;int pc=p.size()-1;
 while(pc){
    const N&b=p[pc];
    if((b.a&31)>10){pc=b.no;continue;}
    B y=readslot(b.a,r[b.v]);pc=y==1?b.no:b.yes;
    z=z*3+y;
 }
 return z;
}
__attribute__((noinline)) U fixedplan(const B*r){
 U z=1;
 for(auto b:fix)if((b.a&31)<=10)z=3*z+readslot(b.a,r[b.v]);
 return z;
}
int main(){
 rows=load<B>("bank.bin");p=load<N>("feedback.bin");fix=load<F>("fixed.bin");
 assert(rows.size()==4320*256&&fix.size()==50);
 vector<int> ids(4320);iota(ids.begin(),ids.end(),0);mt19937 gen(115);
 for(auto fn:{feedback,fixedplan}){
    set<U> out;for(int i:ids)out.insert(fn(&rows[256*i]));assert(out.size()==4320);
 }
 cout<<"sample,feedback_ns,fixed_ns\n";
 U sum=0;
 for(int j=0;j<23;j++){
    shuffle(ids.begin(),ids.end(),gen);double time[2];
    for(int t:{j%2,1-j%2}){
        auto fn=t?fixedplan:feedback;
        auto start=chrono::steady_clock::now();
        for(int round=0;round<40;round++)for(int i:ids)sum+=fn(&rows[256*i]);
        time[t]=chrono::duration<double,nano>(chrono::steady_clock::now()-start).count()/(40*ids.size());
    }
    if(j>=2)cout<<j-1<<","<<time[0]<<","<<time[1]<<"\n";
 }
 cerr<<"checksum "<<sum<<"\n";
}
