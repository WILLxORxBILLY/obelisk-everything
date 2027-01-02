// C++17 certificate for ERASURE.md. Input from erasure.py.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <iostream>
#include <cstdlib>
#include <string>
#include <map>
#include <set>
#include <vector>
#ifdef NDEBUG
#error The replay requires assertions.
#endif

using namespace std;
constexpr int N = 600;
using Line = array<int,3>;
using Pasch = array<int,4>;
using Mask = bitset<N>;
array<Line,N> lines;
array<int,N> signBit{};
array<Mask,256> star{};
array<vector<int>,N> around;
vector<Pasch> checks;
int id[256][256];

void build() {
    for (auto &row : id) fill(begin(row),end(row),-1);
    for (int i=0;i<N;++i) {
        auto &[a,b,c] = lines[i];
        cin >> a >> b >> c >> signBit[i];
        assert(cin && a>0 && a<b && b<c && c<256 && (a^b)==c && (signBit[i]>>1)==0);
        for (int x:lines[i]) {
            star[x].set(i);
            for (int y:lines[i]) if (x!=y) {
                assert(id[x][y]<0);
                id[x][y]=i;
            }
        }
    }
    int grades=0;
    for (auto &s:star) if (s.any()) {assert(s.count()==18); ++grades;}
    assert(grades==100);

    // Two lines meet in z. Match their remaining entries in both ways.
    set<Pasch> all;
    for (int i=0;i<N;++i) for (int j=i+1;j<N;++j) {
        for (int z:lines[i]) for (int zz:lines[j]) if (z==zz) {
            for (int x:lines[i]) if (x!=z) for (int y:lines[j]) if (y!=z) {
                int k=id[x][y], l=id[x^z][y^z];
                if (k<0 || l<0) continue;
                Pasch p{i,j,k,l};
                sort(p.begin(),p.end());
                all.insert(p);
            }
        }
    }
    for (auto &p:all) {
        int parity=0;
        map<int,int> degree;
        for (int f:p) {
            around[f].push_back(checks.size());
            parity ^= signBit[f];
            for (int x:lines[f]) ++degree[x];
        }
        assert(parity==0 && degree.size()==6);
        for (auto [x,d]:degree) assert(d==2);
        checks.push_back(p);
    }
    assert(checks.size()==1200);
    for (auto &v:around) assert(v.size()==8);
    cout << N << " lines, " << checks.size() << " signed Pasch checks, degree 8\n";
}

int cap;
long long nodes;
map<int,long long> leaves;
vector<int> chosen, multiplicity;
Mask selected, excluded;
vector<int> removed;
vector<bool> disabled;

bool containsWitness() {
    // A flip of at most three grades can cancel at most two lines at
    // each flipped grade. Check the remaining candidate stars exactly.
    vector<int> possible;
    for (int x=1;x<256;++x)
        if ((selected & star[x]).count()>=16) possible.push_back(x);
    // For the restricted alphabet only a high-degree label is needed.
    if (!removed.empty()) return !possible.empty();
    auto supported = [](const Mask &v){return v.any() && (v & ~selected).none();};
    for (int x:possible) {
        if (supported(star[x])) return true;
        for (int y:possible) if (y>x) {
            if (supported(star[x]^star[y])) return true;
            for (int z:possible) if (z>y)
                if (supported(star[x]^star[y]^star[z])) return true;
        }
    }
    return false;
}

void visit(int f) {
    ++nodes;
    assert(!selected[f] && !excluded[f]);
    chosen.push_back(f);
    selected.set(f);
    for (int t:around[f]) ++multiplicity[t];
    Mask packed;
    int need=0,branch=-1,width=4;
    for (int s:chosen) for (int t:around[s]) if (!disabled[t] && multiplicity[t]==1) {
        int available=0;
        bool disjoint=true;
        for (int h:checks[t]) if (!selected[h] && !excluded[h]) {
            ++available;
            if (packed[h]) disjoint=false;
        }
        if (!available) goto finish;
        if (available<width) {width=available; branch=t;}
        if (disjoint) {
            if (++need + int(chosen.size()) > cap) goto finish;
            for (int h:checks[t]) if (!selected[h] && !excluded[h]) packed.set(h);
        }
    }
    if (branch<0) {
        ++leaves[chosen.size()];
        if (!containsWitness()) {
            cerr << "Unresolved stop";
            for (int h:chosen) cerr << ' ' << h;
            cerr << '\n';
            exit(1);
        }
    } else {
        Mask prev=excluded;
        for (int h:checks[branch]) if (!selected[h] && !excluded[h]) {
            visit(h);
            excluded.set(h);
        }
        excluded=prev;
    }
finish:
    for (int t:around[f]) --multiplicity[t];
    selected.reset(f);
    chosen.pop_back();
}

// Simultaneous symmetry sends any retained root line to line 0.
// Enumerate the possible displaced labels off that line.
void scan(int k, int start=1) {
    if (k==0) {
        Mask blocked;
        for (int g:removed) blocked |= star[g];
        for (int i=0;i<int(checks.size());++i) {
            disabled[i]=false;
            for (int f:checks[i]) if (blocked[f]) {
                disabled[i]=true;
                break;
            }
        }
        visit(0);
        return;
    }
    for (int x=start;x<256;++x) if (star[x].any() && !star[x][0]) {
        removed.push_back(x);
        scan(k-1,x+1);
        removed.pop_back();
    }
}

void transport() {
    // Normalize the label being restored. Exclude 0, 1, or 2 others.
    int z=lines[0][0], maxDepth=0, cases=0;
    for (int r=0;r<256;++r) if (!r || (star[r].any() && r!=z))
    for (int s=0;s<256;++s) if ((!s && !r) || (s>r && star[s].any() && s!=z)) {
        ++cases;
        vector<int> first;
        for (int x=1;x<256;++x)
            if (id[x][z]>=0 && x!=r && x!=s && (x^z)!=r && (x^z)!=s)
                first.push_back(x);
        assert(first.size()>=32);
        set<int> seen{first[0]};
        int depth=0;
        while (seen.size()<first.size()) {
            auto more=seen;
            for (int x:seen) for (int u:first) {
                int t=x^u;
                if (t==z || t==r || t==s || !star[t].any()) continue;
                int a=id[x][u], b=id[x^z][u^z];
                assert(a>=0 && b>=0 && !star[z][a] && !star[z][b]);
                assert((signBit[a]^signBit[b]^signBit[id[x][z]]^signBit[id[u][z]])==0);
                more.insert(u);
            }
            assert(more.size()>seen.size());
            seen=more;
            ++depth;
        }
        maxDepth=max(depth,maxDepth);
    }
    assert(cases==1+99+99*98/2);
    cout << "Ordered pairs connected in " << cases
         << " cases, maximum depth from first " << maxDepth << "\n";
}

void report(int absent=0) {
    cout << "removed " << absent << ", cap " << cap << ", nodes "
         << nodes << ", terminal stops (size:count)";
    for (auto [n,c]:leaves) cout << ' ' << n << ':' << c;
    cout << "\n";
}

int main(int argc, char** argv) {
    build();
    multiplicity.resize(checks.size());
    disabled.resize(checks.size());
    cap = argc==2 ? stoi(argv[1]) : 54;
    assert(cap>=1 && cap<=54);
    visit(0);
    report();
    cout << "Every reached stop contains a nonzero syndrome of <=3 label flips.\n";
    if (cap==54) {
        for (int i=1;i<=3;++i) {
            leaves.clear();
            nodes=0;
            cap=54-16*i;
            scan(i);
            if (i==3) assert(leaves.empty());
            report(i);
        }
        cout << "All reached restricted stops have a label in >=16 deleted lines.\n";
        transport();
    }
}
