// Input: profile ID, partial answer in increasing 12-bit order. Low two bits are h.
#include <array>
#include <cassert>
#include <iostream>
#include <string>
#include <algorithm>
using namespace std;
int main() {
    int id;
    string f;
    cout<<"id,occupied,fours,miss1,miss2,miss3,first\n";
    while(cin>>id>>f) {
        int n=f.size();
        assert(n==4096);
        array<int,4> miss{};
        int fours=0;
        for(int i=0;i<n;i+=4) fours+=f.substr(i,4).find('.')==string::npos;
        for(int s=1;s<4;s++) {
            int xlist[4096],r=0;
            bool valid[4096]{};
            for(int x=0;x<n;x++)if(f[x]!='.'&&f[x^s]!='.') {
                assert(f[x]==f[x^s]);
                xlist[r++]=x;
                valid[x]=true;
            }
            for(int p=4;p<n;p++){
                int m=0;
                for(int i=0;i<r&&m!=3;i++){
                    int x=xlist[i];
                    if(valid[x^p])m|=1<<(f[x]^f[x^p]);
                }
                miss[s]+=2-__builtin_popcount(m);
            }
        }
        cout<<id<<","<<n-count(f.begin(),f.end(),'.')<<","<<fours;
        int ok=0;
        for(int s=1;s<=3;s++){
            cout<<","<<miss[s];
            if(!ok&&fours&&!miss[s])ok=s;
        }
        cout<<","<<ok<<"\n";
    }
}
