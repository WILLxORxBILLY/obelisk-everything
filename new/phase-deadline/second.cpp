// Cross-check by direct ambient-coordinate cuts and explicit suffix intervals.
// Shares the relation table only. A node index is a report with a leading 1.
#include <bits/stdc++.h>
using namespace std;
using V = vector<int>;
int id[512][1024];
bitset<1024> ordinary[2048];
using Key = pair<V,V>;
map<Key,bool> seen[1024];
long long expanded;

V extend(const V& a,bool both) {
    V v;
    for (auto x:a) {
        v.push_back(x*2);
        if (both) v.push_back(x*2+1);
    }
    return v;
}
V save(const V& z,const V& lost,int depth) {
    if (!z.empty()) return z;
    V d{10-depth};
    d.insert(d.end(),lost.begin(),lost.end());
    return d;
}

bool covered(int r,int x,const V& z) {
    if (id[r][x]==0) return true;
    if (!z.empty()) {
        for (unsigned i=1;i<z.size();i++) {
            int e=(z[i]+1)<<z.front();
            for (int j=z[i]<<z.front();j<e;j++)
                if (id[r][x]==id[r][j]) return true;
        }
    }
    return false;
}
bool visit(int p,const V& a,const V& z) {
    int m=accumulate(a.begin(),a.end(),0,bit_or<int>());
    if (ordinary[p][m]) return true;
    if (p>=1024)
        return count_if(a.begin(),a.end(),[&](int x){return covered(p-1024,x,z);})*2>int(a.size());
    Key key{a,z};
    auto iter=seen[p].find(key);
    if (iter!=seen[p].end()) return iter->second;
    ++expanded;
    int d=bit_width(unsigned(p))-1;
    // Build independent ambient coordinate functionals on the direction.
    V pivots;
    int basis[10]={};
    for (int x:a) {
        x ^= a.front();
        while (x) {
            int j=countr_zero(unsigned(x));
            if (!basis[j]) {
                basis[j]=x;
                pivots.push_back(1<<j);
                break;
            }
            x ^= basis[j];
        }
    }
    V func{0};
    for (int bit:pivots) {
        int k=func.size();
        while (k--) func.push_back(func[k]|bit);
    }
    assert(func.size()==a.size());
    bool ok=true;
    for (int b=0;b<2 && ok;b++) ok=visit(2*p+b,extend(a,false),z);
    bool easy=ordinary[2*p][2*m+1] || ordinary[2*p+1][2*m+1];
    if (ok && !easy) ok=visit(2*p,extend(a,true),z)||visit(2*p+1,extend(a,true),z);
    for (int h:func) {
        if (!ok) break;
        if (!h) continue;
        V parts[2],dead[2];
        for (int x:a) parts[popcount(unsigned(x&h))%2].push_back(x);
        assert(parts[0].size()==parts[1].size());
        for (int b=0;b<2;b++) dead[b]=save(z,parts[1-b],d);
        ok=visit(p,parts[0],dead[0])||visit(p,parts[1],dead[1]);
        if (!easy) for (int b=0;b<2 && ok;b++) {
            ok=visit(2*p,extend(parts[b],true),dead[b]) ||
               visit(2*p+1,extend(parts[1-b],true),dead[1-b]);
        }
    }
    seen[p].emplace(move(key),ok);
    return ok;
}
int main() {
    for (int r=0;r<512;r++) {
        int index,before,after;
        cin>>index>>before>>after;
        for (int& v:id[r]) cin>>v;
        assert(cin && index==r);
        for (int m=0;m<1024;m++) {
            ordinary[1024+r][m]=true;
            for (int j=m;j;j=(j-1)&m) if (id[r][j]) {
                ordinary[1024+r][m]=false;
                break;
            }
        }
    }
    for (int p=1023;p>=2;p--) {
        if (p & (bit_floor(unsigned(p))>>1)) continue;
        for (int m=0;m<int(bit_floor(unsigned(p)));m++) {
            bool all=true, any=false;
            for (int child:{2*p,2*p+1}) {
                all &= ordinary[child][2*m];
                any |= ordinary[child][2*m+1];
            }
            ordinary[p][m]=all && any;
        }
    }
    bool open=visit(2,{0,1},{}), fixed=visit(2,{0},{});
    cout<<"ambient cuts, forced "<<fixed<<" open "<<open<<" expansions "<<expanded<<endl;
    assert(open && fixed);
}
