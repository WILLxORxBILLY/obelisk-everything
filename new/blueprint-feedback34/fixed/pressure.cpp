// C++17. The only input is the 231 live chart labels derived by check.py.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=1<<20;
using A20=array<int,20>;
int H1[]={3,5,6,7,9,10,11,12,13,14,15,1,2,4,8};
int H2[]={3,5,6,7,9,10,11,12,13,14,15,17,18,19,20,1,2,4,8,16};
bool live[256], support[N];
int m[N],a[N],b[N],cnt, leaves;
int lo[9], survived[9], total[9], witness[9];
template<int D>
int unerr(int x, int (&H)[D]) {
    int s=0;
    for(int i=0;i<D;i++) if(x>>i&1)s^=H[i];
    if(s==0)return x;
    int j=find(H,H+D,s)-H;
    return j==D ? -1 : x^(1<<j);
}
// Marginalize one high-to-low subset of coordinates. Row on retained pins
// is the sum of all full-cube pressures projecting to each value.
void search(const int *row,int sz,int J,int mask,int d){
    if(d>=7){
        int v=*max_element(row,row+sz);
        total[d]++;
        if(v<=384*(1<<d))survived[d]++;
        if(v<lo[d]){lo[d]=v;witness[d]=mask;}
    }
    if(d==8)return;
    vector<int> sub(sz/2);
    for(int i=J;i>=0;--i){
        int st=1<<i,l=0;
        for(int j=0;j<sz;j+=2*st){
            for(int k=0;k<st;k++)sub[l+k]=row[j+k]+row[j+k+st];
            l+=st;
        }
        search(sub.data(),sz/2,i-1,mask|st,d+1);
    }
}
// Independent direct calculation on retained bit indices, without row folding.
void verify(int d){
    int mask=witness[d], other=(N-1)^mask;
    assert(__builtin_popcount(mask)==d);
    for(int x=0;x<N;x++)if(support[x])m[x&other]++;
    int maxP=0;
    for(int x=0;x<N;x++)if(!(x&mask)){
        int h=4+d;
        int t=(h*(h+2)+20-d)*m[x];
        for(int j=0;j<20;j++)if(other>>j&1){
            t+=(2*h+2)*m[x^(1<<j)];
            for(int k=0;k<j;k++)if(other>>k&1)t+=2*m[x^(1<<j)^(1<<k)];
        }
        maxP=max(maxP,t);
    }
    assert(maxP==lo[d]);fill(m,m+N,0);
}
int main(){
    int x,n=0;
    while(cin>>x){assert(0<=x && x<256 && !live[x]);live[x]=true;n++;}
    assert(n==231);
    for(int i=0;i<N;i++){
        int u=unerr(i,H2);
        int v=u<0?-1:unerr(u&32767,H1);
        if(v>=0 && live[v&255]){support[i]=1;cnt++;}
    }
    assert(cnt==620928);
    // For all twenty coordinates first retain pressure for the 4 hidden slots.
    for(int i=0;i<N;i++){
        a[i]=6*support[i];
        for(int j=0;j<20;j++)a[i]+=support[i^(1<<j)];
    }
    for(int i=0;i<N;i++){
        b[i]=4*a[i];
        for(int j=0;j<20;j++)b[i]+=a[i^(1<<j)];
    }
    fill(lo,lo+9,1<<29);
    search(b,N,19,0,0);
    assert(total[7]==77520 && total[8]==125970);
    assert(lo[7]==49330 && survived[7]==0 && lo[8]==97044 && survived[8]==44);
    for(int d:{7,8}){
        verify(d);
        cout<<"kept "<<20-d<<" sets "<<total[d]<<" min_peak "<<lo[d]<<" cap "<<(384<<d)
            <<" pass "<<survived[d]<<" dropped_mask "<<witness[d]<<endl;
    }
}
