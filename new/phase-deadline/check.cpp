// Sufficient adversary at depth ten. Phase and report strings are MSB first.
#include <bitset>
#include <cassert>
#include <iostream>
#include <string>
#include <unordered_map>
using namespace std;
using Set = u16string; // sorted distinct phase values
using Dead = bitset<1024>;
Dead extensions[11][1024], same[512][1024];
bool mask[11][512][1024];
unordered_map<Set,unordered_map<Dead,bool>> cache[10][512];
long long visits[11], expanded[11], transfers;
bool remember;

Set append(const Set& a, bool open) {
    Set b;
    for (int x : a) {
        b += 2*x;
        if (open) b += 2*x+1;
    }
    return b;
}

bool win(int n, int r, const Set& a, const Dead& dead);
bool step(int n, int r, const Set& a, const Dead& dead) {
    // Both forced reports. Then the open case with no partition.
    auto f = append(a,false);
    if (!win(n+1,2*r,f,dead) || !win(n+1,2*r+1,f,dead)) return false;
    auto o = append(a,true);
    int m = 0;
    for (int x : o) m |= x;
    bool uniform = mask[n+1][2*r][m] || mask[n+1][2*r+1][m];
    if (!uniform && !win(n+1,2*r,o,dead) && !win(n+1,2*r+1,o,dead)) return false;
    // Sorted affine enumeration is an affine chart. Test every nonconstant
    // functional modulo constants, with both possible report assignments.
    for (unsigned j=1; j<a.size(); ++j) {
        Set u,v;
        for (unsigned k=0; k<a.size(); ++k)
            (__builtin_parity(j&k) ? u : v) += a[k];
        Dead du=dead, dv=dead;
        if (remember && dead.none()) {
            for (int x : v) du |= extensions[n][x];
            for (int x : u) dv |= extensions[n][x];
        }
        if (!win(n,r,u,du) && !win(n,r,v,dv)) return false; // free read
        if (!uniform) {
            auto U = append(u,true), V = append(v,true);
            if (!win(n+1,2*r,U,du) && !win(n+1,2*r+1,V,dv)) return false;
            if (!win(n+1,2*r,V,dv) && !win(n+1,2*r+1,U,du)) return false;
        }
    }
    return true;
}

bool win(int n, int r, const Set& a, const Dead& dead) {
    ++visits[n];
    int m = 0;
    for (int x : a) m |= x;
    if (mask[n][r][m]) return true;
    if (n==10) {
        unsigned direct=0, total=0;
        for (int x : a) {
            if (same[r][x][0]) ++direct;
            else if ((same[r][x]&dead).any()) ++total;
        }
        if (2*direct<=a.size() && 2*(total+direct)>a.size()) ++transfers;
        return 2*(total+direct)>a.size();
    }
    auto& saved = cache[n][r][a];
    auto it = saved.find(dead);
    if (it!=saved.end()) return it->second;
    ++expanded[n];
    bool answer = step(n,r,a,dead);
    saved[dead] = answer;
    return answer;
}

int main(int argc, char** argv) {
    remember = argc==1;
    if (!remember) assert(argc==2 && string(argv[1])=="forget");
    for (int n=1;n<=10;n++)
        for (int j=0;j<1024;j++) extensions[n][j>>(10-n)].set(j);
    for (int r=0;r<512;r++) {
        int id,a,b,c[1024];
        cin >> id >> a >> b;
        assert(cin && id==r && a>=b);
        for (int& x : c) cin >> x;
        assert(cin && c[0]==0);
        for (int j=0;j<1024;j++) {
            for (int i=0;i<1024;i++) if (c[i]==c[j]) same[r][j].set(i);
            bool ok = c[j]==0;
            for (int h=j;h;h&=h-1) ok &= mask[10][r][j^(h&-h)];
            mask[10][r][j] = ok;
        }
    }
    for (int n=9;n>=1;n--)
        for (int r=0;r<(1<<(n-1));r++)
            for (int m=0;m<(1<<n);m++) {
                auto x=mask[n+1][2*r], y=mask[n+1][2*r+1];
                mask[n][r][m]=x[2*m] && y[2*m] && (x[2*m+1] || y[2*m+1]);
            }
    bool forced=win(1,0,Set{0},Dead{}), open=win(1,0,Set{0,1},Dead{});
    cout << "remember " << remember << " forced " << forced << " open " << open
         << " decisive_transfers " << transfers << '\n';
    cout << "depth visits expansions\n";
    for (int n=1;n<=10;n++) cout << n << ' ' << visits[n] << ' ' << expanded[n] << '\n';
    assert((forced && open)==remember);
}
