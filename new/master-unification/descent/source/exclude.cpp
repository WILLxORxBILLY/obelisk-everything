// Exhaust all four-state reversible one-key instructions, with a full dirty marker.
// Bit 0 of a point in F_2^2 is the returned answer flip, bit 1 must be restored.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;

int n, r, tag[10], cells[3], representative[3], op[10];
int perm[6][4], mul[6][6], inv[6], code[256], coord[10];
long long patterns, actions, live, solves, maxFree, full, charged;

int low(int mask) { assert(mask); return __builtin_ctz(mask); }
int parity(int mask) { return __builtin_parity(mask); }

// Test the polar matrix of a candidate truth table, solve for each dual
// query key, then check all charges and the required Gauss sum.
bool accepts(const int *f) {
    ++solves;
    int echelon[8]={}, preimage[8]={};
    for (int i=0; i<r; ++i) {
        int row=0, source=1<<i;
        for (int j=0; j<r; ++j) if (i!=j)
            row |= (f[(1<<i)|(1<<j)] ^ f[1<<i] ^ f[1<<j]) << j;
        while (row) {
            int p=low(row);
            if (!echelon[p]) { echelon[p]=row; preimage[p]=source; break; }
            row ^= echelon[p]; source ^= preimage[p];
        }
        if (!row) return false;
    }
    ++full;
    for (int i=0; i<n; ++i) {
        int row=coord[i], source=0;
        while (row) {
            int p=low(row);
            row ^= echelon[p]; source ^= preimage[p];
        }
        if (!f[source]) return false;
    }
    ++charged;
    int gauss=0;
    for (int x=0; x<(1<<r); ++x) gauss += f[x] ? -1 : 1;
    if (charged==1) {
        cout << "opposite form " << gauss << " query columns";
        for(int i=0;i<n;++i) cout << " " << coord[i];
        cout << " linear parts";
        for(int i=0;i<n;++i) cout << " " << op[i];
        cout << endl;
    }
    return gauss==(r==4 ? -4 : 16);
}

void sift() {
    // Unknowns are the two translation bits of every conditional instruction.
    int constraint[20]={}, flip[256]={};
    auto add = [&](int a) {
        while (a) {
            int p=low(a);
            if (!constraint[p]) { constraint[p]=a; return; }
            a ^= constraint[p];
        }
    };
    for (int x=1; x<(1<<r); ++x) {
        int s=0, hits=code[x], t=0, e=0;
        // Rightmost factor acts first. Sweep product from left to right.
        while (hits) {
            int p=low(hits);
            hits &= hits-1;
            for (int j=0; j<2; ++j) {
                int v=perm[s][1<<j];
                if (v&1) e |= 1<<(2*p+j);
                if (v&2) t |= 1<<(2*p+j);
            }
            s=mul[s][op[p]];
        }
        if (s) return;
        add(t);
        flip[x]=e;
        // A quadratic with f(0)=0 agrees with interpolation from weights 1,2.
        if (__builtin_popcount(x)>2) {
            int c=e;
            for (int i=0; i<r; ++i) if (x>>i&1) {
                c ^= flip[1<<i];
                for(int j=0; j<i; ++j) if (x>>j&1)
                    c ^= flip[(1<<i)|(1<<j)] ^ flip[1<<i] ^ flip[1<<j];
            }
            add(c);
        }
    }
    ++actions;
    vector<int> kernel;
    for (int i=0; i<2*n; ++i) if (!constraint[i]) {
        int u=1<<i;
        for (int j=2*n-1; j>=0; --j) if (parity(u & constraint[j])) u |= 1<<j;
        kernel.push_back(u);
    }
    int d=kernel.size();
    maxFree=max(maxFree,(long long)d);
    // Exclude a nonzero radical element common to every possible translation.
    for (int x=1; x<(1<<r); ++x) {
        bool rad=true;
        for (int j=0; j<r && rad; ++j) {
            int v=flip[x]^flip[x^(1<<j)]^flip[1<<j];
            for (auto u:kernel) if (parity(v&u)) { rad=false; break; }
        }
        if (rad) return;
    }
    ++live;
    int f[256];
    long long seen=charged;
    for (int k=1; k<(1<<d); ++k) {
        int u=0;
        for (int v=k; v; v &= v-1) u ^= kernel[low(v)];
        for (int x=0; x<(1<<r); ++x) f[x]=parity(flip[x]&u);
        if (accepts(f)) { cerr<<"Counterexample to exclusion\n"; exit(2); }
        if (seen==0 && charged==1) { cout << "translation mask " << u << endl; seen=1; }
    }
}

// Same parity check column permits an isolated pair of hits, hence inverse
// linear parts. Three or more such positions all have the same involution.
void chooseParts(int a) {
    if (a==3) {
        int used[3]={};
        for (int i=0; i<n; ++i) {
            int t=tag[i]-1, g=representative[t];
            op[i]=used[t]++ ? inv[g] : g;
        }
        sift();
        return;
    }
    for (int h=0; h<(cells[a]?6:1); ++h) if (cells[a]<3 || inv[h]==h) {
        representative[a]=h;
        chooseParts(a+1);
    }
}

void generate(int p, int count, int u, int v) {
    if (p==n) {
        if (count<2 || (count==2 && min(cells[0],cells[1])<2)) return;
        int a=low(u), b=low(v);
        // First occurrence naming guarantees independent columns 1,2 here.
        assert(tag[a]==1 && tag[b]==2);
        vector<int> base;
        for (int i=0; i<n; ++i) if (i!=a && i!=b)
            base.push_back((1<<i)|((tag[i]&1)<<a)|((tag[i]>>1)<<b));
        code[0]=0;
        for (int x=1; x<(1<<r); ++x) code[x]=code[x&(x-1)]^base[low(x)];
        for (int i=0; i<n; ++i) {
            coord[i]=0;
            for (int j=0; j<r; ++j) coord[i] |= ((base[j]>>i)&1)<<j;
            assert(coord[i]);
        }
        ++patterns;
        chooseParts(0);
        return;
    }
    for (int k=1; k<=min(3,count+1); ++k) {
        tag[p]=k;
        ++cells[k-1];
        generate(p+1,max(k,count),u|((k&1)<<p),v|((k>>1)<<p));
        --cells[k-1];
    }
}

int main() {
    int a=0;
    for (int i=1; i<=3; ++i) for (int j=1; j<=3; ++j) if (i!=j) {
        perm[a][1]=i; perm[a][2]=j; perm[a][3]=i^j; ++a;
    }
    for (int i=0; i<6; ++i) for (int j=0; j<6; ++j) for (int k=0; k<6; ++k)
        if (perm[i][perm[j][1]]==perm[k][1] && perm[i][perm[j][2]]==perm[k][2]) {
            mul[i][j]=k;
            if (!k) inv[i]=j;
        }
    cout<<"slots patterns linear-parts after-common-radical max-free translations full-rank charged\n";
    for (n=6; n<=10; n+=4) {
        r=n-2;
        patterns=actions=live=solves=maxFree=full=charged=0;
        generate(0,0,0,0);
        cout<<n<<" "<<patterns<<" "<<actions<<" "<<live<<" "<<maxFree<<" "<<solves
            <<" "<<full<<" "<<charged<<endl;
    }
}
