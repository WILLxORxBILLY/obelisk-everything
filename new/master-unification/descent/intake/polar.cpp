// Exact exclusion for two missing rows. No group library or optimizer.
#include <iostream>
#include <algorithm>
#include <cassert>
#include <vector>
using namespace std;

int charge(const int *M, int v, int linear) {
    int t = linear & v;
    for (int z=v; z; z&=z-1) {
        int j = __builtin_ctz(z);
        t ^= M[j] & v & ((1<<j)-1);
    }
    return __builtin_parity(t);
}

// Multiplicities of the two syndrome types containing check columns
// are a+1,b+1. The third has size c. There are z=0 or 1 unused columns.
void test(int a,int b,int c,int z) {
    int type[8], extra[2]{};
    vector<pair<int,int>> cells;
    for (int i=0; i<8; i++) {
        type[i]=i<z?0:i<z+a?1:i<z+a+b?2:3;
        if (type[i]&1) extra[0]|=1<<i;
        if (type[i]&2) extra[1]|=1<<i;
        for (int j=0; j<i; j++)
            if (type[i]!=type[j]) cells.push_back({j,i});
    }
    int tested=0, regular=0, plus=0, minus=0, one=0;
    for (int t=0; t<(1<<cells.size()); t++) {
        int M[8]={};
        for (int v=t; v; v&=v-1) {
            auto [j,i]=cells[__builtin_ctz(v)];
            M[i]|=1<<j;
            M[j]|=1<<i;
        }
        for (int l=0;l<=c;l++) {
            ++tested;
            int L=256-(256>>l);
            for (int j=8-c;j<8;j++)
                M[j]=(M[j]&((256>>c)-1)) | ((L>>j & 1)?(L^(256-(256>>c))):L);
            int A[8];
            for (int i=0;i<8;i++) A[i]=M[i]|(256<<i);
            int i=0;
            for (;i<8;i++) {
                int j=i;
                while (j<8 && !(A[j]>>i&1)) j++;
                if (j==8) break;
                swap(A[i],A[j]);
                for (j=0;j<8;j++)
                    if (j!=i && (A[j]>>i&1)) A[j]^=A[i];
            }
            if (i<8) continue;
            ++regular;
            // Coordinates of all ten primal readers in the dual basis.
            int p[10]={};
            for (i=0;i<8;i++) {
                p[i]=A[i]>>8;
                for (int j=0;j<2;j++)
                    if (extra[j]>>i&1) p[8+j]^=p[i];
            }
            int faults=0;
            for (int v:p) if (!charge(M,v,L) && ++faults>=2) break;
            if (faults>=2) continue;
            int wt=0;
            for (int v=0;v<256;v++) wt+=charge(M,v,L);
            assert(wt==120 || wt==136);
            if (wt==120 && faults==0 && ++plus==1) {
                cerr<<"yes ";for (auto x:M)cerr<<x<<',';cerr<<L<<" : ";for(auto x:p)cerr<<x<<',';cerr<<endl;
            }
            if (wt==120 && faults==1) ++one;
            if (wt==136 && faults==0) ++minus;
        }
    }
    cout<<z<<' '<<a+1<<' '<<b+1<<' '<<c<<"  "<<tested<<' '<<regular<<' '<<plus<<' '<<one<<' '<<minus<<'\n';
    assert(plus==0 && one==0);
}
int main() {
    cout<<"z A B C  systems invertible all-charged-plus one-singular-plus all-charged-minus\n";
    for (int z=0;z<=1;z++)
        for (int a=4;a>=0;a--)
            for (int b=a;b>=0;b--) {
                int c=8-a-b-z;
                if (c>=0 && c<=b+1) test(a,b,c,z);
            }
}
