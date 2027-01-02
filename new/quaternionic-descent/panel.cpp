// Exhaustive fixed-panel lower bound in one flat ten-sign fiber.
// Input lists 100 hidden columns and then 25 product columns, low bit first.
#include <cstdint>
#include <cassert>
#include <iostream>
using namespace std;
using U=uint64_t;
U col[125], calls[8];
int weight(U x) { return __builtin_popcountll(x); }

bool splits(U pair, U read) { return (pair&read)&&(pair&~read); }

bool search(const U *parts,int n,int first,int d) {
    ++calls[d];
    if(!n) return true;
    assert(d>=2);
    if(d==2) {
        // Every class has at most four members. Both remaining columns
        // individually must leave at most two members on either side.
        int candidate[125], count=0;
        for(int t=first;t<125;t++) {
            int i=0;
            for(; i<n; i++)
                if(weight(parts[i]&col[t])>2 || weight(parts[i]&~col[t])>2) break;
            if(i==n) candidate[count++]=t;
        }
        for(int k=0;k<count;k++) for(int j=k+1;j<count;j++) {
            int i=0;
            for(; i<n; i++) {
                U x=parts[i]&col[candidate[k]], y=parts[i]^x, r=col[candidate[j]];
                if(((x&(x-1)) && !splits(x,r)) || ((y&(y-1)) && !splits(y,r))) break;
            }
            if(i==n) return true;
        }
        return false;
    }
    for(int t=first;t<=125-d;t++) {
        U next[60];
        int count=0,i=0,cap=1<<(d-1);
        for(; i<n; i++) {
            U x=parts[i]&col[t],y=parts[i]^x;
            if(weight(x)>cap || weight(y)>cap) break;
            if(x&(x-1)) next[count++]=x;
            if(y&(y-1)) next[count++]=y;
        }
        if(i==n && search(next,count,t+1,d-1)) return true;
    }
    return false;
}
int main() {
    int grade;
    for(int j=0;j<125;j++){
        cin>>grade>>col[j];
        assert(cin && (j || grade==24));
        int w=weight(col[j]);
        assert(j<100 ? w==30 : w==12 || w==48);
    }
    // At least one hidden column is needed by the product-only bound.
    // By transitivity assume the first hidden column is present.
    U parts[]={col[0], ((1ull<<60)-1)^col[0]};
    assert(!search(parts,2,1,6));
    cout<<"No fixed seven. Search nodes at 6..2 remaining";
    for(int d=6;d>=2;--d) cout<<" "<<calls[d];
    cout<<endl;
}
