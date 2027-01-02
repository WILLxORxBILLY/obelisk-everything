// Chronological enumeration of three openings. Split 01, then either 0 or 1.
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <string>
using namespace std;
using u=uint64_t;
struct M {u a,b,c,d;};
constexpr M A[]={{21,7,13,8},{11,2,53,29},{5,16,9,7},{3,9,12,41}};
struct S {
    u a[8]={1,1,1,1,1,1,1,1}, c[8]={};
    S step(int t,int report)const{
        S r;
        for(int h=0;h<8;++h){
            auto m=A[2*((report>>(t/2))&1)+(((h>>(t/2))^t)&1)];
            r.a[h]=m.a*a[h]+m.b*c[h];r.c[h]=m.c*a[h]+m.d*c[h];
        }
        return r;
    }
    bool hit()const{return a[0]+a[3]+a[5]+a[6]==a[1]+a[2]+a[4]+a[7];}
};
char word[11];
void search(S s,int report,int n,int count){
    if(count==3 && s.hit())cout<<report<<" "<<string(word,n)<<"\n";
    if(n==10)return;
    for(int t=0;t<min(2*count+1,6);++t){
        word[n]="xXyYzZ"[t];
        search(s.step(t,report),report,n+1,max(count,1+t/2));
    }
}
int main(){for(int report:{2,6})search(S{},report,0,0);}
