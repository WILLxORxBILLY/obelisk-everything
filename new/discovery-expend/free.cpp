#include "geometry.h"
Answer dp(const S&s,const H&h,int f,int t){
 if(h.count()==16)return {0,0};
 if(!room(s,h,f,t))return {bad,0};
 auto id=ids.emplace(Key{s,h},ids.size()).first->second;
 U key=(U(id)<<20)|(f<<4)|t;
 auto pos=memo.find(key);if(pos!=memo.end())return pos->second;
 Answer ans{bad,0};
 for(int x:chart[f].v){
    if(h[x])continue;
    S p=s&hits[x],m=s^p;if(p.none())continue;
    int k=m.none()?0:dp(m,h,f,t).z;
    if(k<bad)k+=dp(p,grow(h,x),f,t).z;
    if(k<bad)ans={short(k),short(x)};
    return memo[key]=ans;
 }
 if(t)for(int a=0;a<8;a++){
    int g=chart[f].to[a];if(f==g)continue;
    int k=s.count()+dp(s,h,g,t-1).z;
    if(k<ans.z)ans={short(k),short(-1-a)};
 }
 return memo[key]=ans;
}
void emit(S s,H h,int f,int t){
 if(s.none()||h.count()==16){cout<<"null";return;}
 auto [k,x]=dp(s,h,f,t);assert(k<bad&&x);
 cout<<"["<<x<<",";
 if(x<0)emit(s,h,chart[f].to[-1-x],t-1);
 else {S p=s&hits[x];emit(s^p,h,f,t);cout<<",";emit(p,grow(h,x),f,t);}
 cout<<"]";
}
int main(int argc,char**argv){
 setup();S s;s.set();H h;h.set(0);int t=atoi(argv[1]);
 int z=dp(s,h,0,t).z;
 cerr<<"supports x turns "<<z<<" signed states x turns "<<16*z<<" residuals "<<ids.size()<<" cache "<<memo.size()<<"\n";
 emit(s,h,0,t);cout<<'\n';
}
