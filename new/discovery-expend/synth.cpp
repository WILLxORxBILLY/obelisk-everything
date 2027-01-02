#include "geometry.h"
// Free information gives a necessary tail envelope. Demand equality in every subtree.
using T=array<short,8>;
using List=vector<T>;
bool le(T x,T y){for(int j=0;j<8;j++)if(x[j]>y[j])return false;return true;}
T add(T x,T y){for(int j=0;j<8;j++)x[j]+=y[j];return x;}
void push(List&v,T x){
 for(auto y:v)if(le(y,x))return;
 v.erase(remove_if(v.begin(),v.end(),[&](T y){return le(x,y);}),v.end());
 v.push_back(x);
}
U indexOf(const S&s,const H&h,int f,int d){
 auto id=ids.emplace(Key{s,h},ids.size()).first->second;
 return (U(id)<<20)|(f<<4)|d;
}
const List zero{T{}},fail{};
unordered_map<U,List> envelope;
const List& lower(const S&s,const H&h,int f,int d){
 if(s.none()||h.count()==16)return zero;
 if(!room(s,h,f,d))return fail;
 U key=indexOf(s,h,f,d);auto it=envelope.find(key);
 if(it!=envelope.end())return it->second;
 List z;
 for(int x:chart[f].v)if(!h[x]&&(s&hits[x]).any()){
    S p=s&hits[x];
    auto& u=lower(s^p,h,f,d);
    if(!u.empty()){
        auto& v=lower(p,grow(h,x),f,d);
        for(auto y:u)for(auto a:v)push(z,add(y,a));
    }
    return envelope.emplace(key,move(z)).first->second;
 }
 if(d)for(int g:chart[f].to)if(f!=g)for(T y:lower(s,h,g,d-1)){
    y[d-1]=s.count();push(z,y);
 }
 return envelope.emplace(key,move(z)).first->second;
}
map<pair<U,T>,string> result;
long long trials=0;
string solve(const S&s,const H&h,int f,int d,T target){
 if(h.count()==16||s.none()){assert(target==T{});return "null";}
 auto key=make_pair(indexOf(s,h,f,d),target);
 auto it=result.find(key);if(it!=result.end())return it->second;
 ++trials;
 for(int x:chart[f].v)if(!h[x]){
    S p=s&hits[x],m=s^p;if(p.none()||!safe(m,p))continue;
    H b=grow(h,x);
    for(T u:lower(m,h,f,d))for(T v:lower(p,b,f,d))if(add(u,v)==target){
        auto no=solve(m,h,f,d,u);if(no.empty())continue;
        auto yes=solve(p,b,f,d,v);if(yes.empty())continue;
        return result[key]="["+to_string(x)+","+no+","+yes+"]";
    }
 }
 if(d&&target[d-1]==int(s.count()))for(int j=0;j<8;j++){
    int g=chart[f].to[j];if(g==f)continue;
    T w=target;w[d-1]=0;
    for(T v:lower(s,h,g,d-1))if(v==w){
        auto next=solve(s,h,g,d-1,w);if(next.empty())continue;
        return result[key]="["+to_string(-1-j)+","+next+"]";
    }
 }
 return result[key]="";
}
int main(int argc,char**argv){
 setup();S s;s.set();H h;h.set(0);
 int d=atoi(argv[1]);assert(d>=1&&d<=8);
 auto z=lower(s,h,0,d);
 sort(z.begin(),z.end());
 for(T x:z){
    auto p=solve(s,h,0,d,x);
    for(int i=d-1;i>=0;i--)cerr<<16*x[i]<<" ";
    cerr<<"trials "<<trials<<" cached "<<envelope.size()<<" length "<<p.size()<<"\n";
    cout<<p<<"\n";
 }
}
