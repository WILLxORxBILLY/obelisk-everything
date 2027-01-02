// Enumerate every simple comparison graph on eight vertices without a graph library.
#include <cassert>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
using U=uint32_t;
uint64_t bits[1<<22];
int main(){
    U lo[7]={},hi[7]={};
    for(int i=0;i<7;++i){
        for(int j=0;j<i;++j)lo[i]|=1u<<(i*(i-1)/2+j);
        for(int j=i+2;j<8;++j)hi[i]|=1u<<(j*(j-1)/2+i);
    }
    U q[40321];int n=0;
    auto add=[](U x){uint64_t &p=bits[x>>6],b=1ull<<(x&63);if(p&b)return false;p|=b;return true;};
    for(U x=0;x<(1u<<28);x++){
        if(!add(x))continue;
        int size=1;q[0]=x;
        for(int k=0;k<size;k++)for(int i=0;i<7;i++){
            U a=q[k],u=(a^(a>>i))&lo[i],v=(a^(a>>1))&hi[i];
            U b=a^u^(u<<i)^v^(v<<1);
            if(add(b)){assert(size<40320);q[size++]=b;}
        }
        cout<<x<<' '<<size<<'\n';++n;
    }
    assert(n==12346);
}
