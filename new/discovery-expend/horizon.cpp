#include "geometry.h"
// Relax identification after d moves. Charge every turn actually taken before that.
int toll(const S&s,const H&h,int f,int d){
 if(!d||h.count()==16)return 0;
 auto id=ids.emplace(Key{s,h},ids.size()).first->second;
 U key=(U(id)<<20)|(f<<4)|d;
 auto pos=memo.find(key);if(pos!=memo.end())return pos->second.z;
 int z=bad;
 for(int x:chart[f].v)if(!h[x]&&(s&hits[x]).any()){
    S p=s&hits[x],m=s^p;
    z=toll(p,grow(h,x),f,d)+(m.none()?0:toll(m,h,f,d));
    return (memo[key]={short(z),short(x)}).z;
 }
 for(int g:chart[f].to)z=min(z,toll(s,h,g,d-1));
 z+=s.count();
 return (memo[key]={short(z),0}).z;
}
int main(){
 setup();S s;s.set();H h;h.set(0);
 for(int d=1;d<10;d++){
    int z=toll(s,h,0,d);
    cout<<d<<" "<<z<<" "<<16*z<<" "<<ids.size()<<" "<<memo.size()<<endl;
    if(z==796)break;
 }
}
