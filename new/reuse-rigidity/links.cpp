// Enumerate only orthogonal projections as vertex links, then match earlier rows.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Row = array<int,10>;
using Word = uint64_t;
int n;
Row M[10];
vector<Row> links;
int act(const Row &a, int x) {
    int z=0;
    while(x) { z^=a[countr_zero((unsigned)x)]; x&=x-1; }
    return z;
}
bool proj(const Row &a,int len) {
    for(int j=0;j<len;++j) if(act(a,a[j])!=a[j])return false;
    return true;
}
void visit(int i) {
    if(i==n) {
        Word code=0,fail=0;
        int e=0,p=0;
        for(int a=0;a<n;a++) for(int b=a+1;b<n;b++) {
            Row m{};
            for(int j=0;j<n;j++)m[j]=M[a][j]^M[b][j];
            fail|=Word(!proj(m,n))<<e++;
            for(int c=b+1;c<n-1;c++) code|=Word((M[a][b]>>c)&1)<<p++;
        }
        cout<<code<<" "<<fail<<"\n";
        return;
    }
    Row lo{},hi{};
    for(int j=0;j<i;j++) {
        int w=M[j][i];
        lo[j]=hi[j]=(w&((1<<i)-1))|((w>>(i+1))<<i);
    }
    for(int j=i;j<n-1;j++)hi[j]=1<<n;
    auto begin=lower_bound(links.begin(),links.end(),lo);
    auto end=upper_bound(begin,links.end(),hi);
    for(auto it=begin;it!=end;++it) {
        for(int j=0;j<n;j++) {
            int w=(*it)[j-(j>i)];
            M[i][j]=j==i ? 1<<i : (w&((1<<i)-1))|((w>>i)<<(i+1));
        }
        visit(i+1);
    }
}
int main(int argc,char**argv) {
    if(argc!=2)return 1;
    n=stoi(argv[1]);
    if(n<3||n>9)return 1;
    int l=n-2;
    for(int d=0;d<(1<<(l*(l-1)/2));d++) {
        Row a{}; int p=0;
        for(int i=0;i<l;i++) for(int j=i+1;j<l;j++,p++) if((d>>p)&1) {
            a[i]^=(1<<j)|(1<<l);
            a[j]^=(1<<i)|(1<<l);
            a[l]^=(1<<i)|(1<<j);
        }
        if(proj(a,n-1))links.push_back(a);
    }
    sort(links.begin(),links.end());
    cerr<<"Rank "<<n<<" admissible links "<<links.size()<<"\n";
    visit(0);
}
