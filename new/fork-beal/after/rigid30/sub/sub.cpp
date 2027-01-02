// Report 30: seven paid gates with a rank-at-most-one operand pair
// on each of the first six gates. Enumerate necessary conditions only.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <unordered_map>
using namespace std;

using U = uint64_t;
int wt(int x) { return __builtin_popcount(x); }
int bit(int x, int i) { return (x >> i) & 1; }
struct Shape { int d[6]{}; };
unordered_map<unsigned, U> memo;

// Drop slot i and replace it by mask a on earlier slots.
int drop(int m, int i, int a) {
    int b = 1 << i;
    return (m & (b-1)) ^ (m & b ? a : 0) ^ ((m>>1) & -b);
}
Shape child(Shape g, int n, int i, int a) {
    Shape r;
    for (int j=0; j<n; j++) if (i!=j)
        r.d[j-(j>i)] = drop(g.d[j], i, a);
    return r;
}
// Inverse image of a set of masks under drop.
U lift(U v, int i, int a) {
    U out=0;
    while (v) {
        int j=__builtin_ctzll(v);
        v &= v-1;
        int y=j+(j & -(1<<i));
        out |= (U(1)<<y) | (U(1)<<(y^(1<<i)^a));
    }
    return out;
}
U prefixes(Shape g, int n) {
    if (n==1) return 3;
    unsigned id=n;
    for (int i=0; i<n; i++) id=(id<<i)+g.d[i];
    auto t=memo.find(id);
    if (t!=memo.end()) return t->second;
    U dep=0, ind=~U(0);
    for (int i=0; i<n; i++) {
        int d=g.d[i];
        // Redundant slot. Every remaining mask must become zero.
        if (n<6) for (int a=0; a<(1<<i); a++) {
            if (a && a!=d && (wt(a)>1 || wt(a^d)>1)) continue;
            Shape r=child(g,n,i,a);
            int any=0;
            for (int j=0; j<n-1; j++) any |= r.d[j];
            if (!any) dep |= lift(U(1)<<((1<<(n-1))-1),i,a);
        }
        // Independent slots. Both settings of v_i must work.
        for (int a : {0,d}) if (ind)
            ind &= lift(prefixes(child(g,n,i,a),n-1),i,a);
    }
    // A proper ancestor cone has to be an optimal flat solution.
    for (int x=0; x<(1<<n); x++) if ((ind>>x)&1) {
        int live=x;
        for (int j=n-1; j>=0; j--) if (bit(live,j)) live |= g.d[j];
        if (live!=((1<<n)-1) && (wt(x)!=n-1 || live!=x))
            ind &= ~(U(1)<<x);
        if (live!=((1<<n)-1)) for (int j=0; j<n; j++)
            if (bit(x,j) && g.d[j]) ind &= ~(U(1)<<x);
    }
    return memo[id]=dep|ind;
}

int countShapes, countLive, countMasks;
int origin[2], full[2], rejectedBase[2], rejectedVary[2];
int d[6], nz, y[64][64], degreeBound[64][64][64];
int X, mix, T[4], rows[2][64];

void prepare() {
    nz=0;
    for (int i=0; i<6; i++) if (d[i]) nz |= 1<<i;
    for (int p=0; p<64; p++) for (int x=0; x<64; x++) {
        int h=x;
        for (int i=5; i>=0; i--) if (bit(h&p,i)) h ^= d[i];
        y[p][x]=h;
    }
    // Group reverse paths by the chosen subset h and its fixed values.
    for (int h=0; h<64; h++) if (wt(h)<=4) {
        for (int p=0; p<64; p++) if ((p&~(h&nz))==0)
            fill_n(degreeBound[h][p],64,0);
        for (int p=0; p<64; p++) if ((p&~nz)==0) {
            int *b=degreeBound[h][p&h];
            for (int x=0; x<64; x++)
                b[x]=max(b[x],wt(y[p][x]&~h));
        }
    }
}
bool pairOK(int i,int j,bool vacant) {
    int a=T[i], b=T[j];
    if (vacant) {
        if (wt((X^a)|(X^b))<4 || wt(a|b)<4) return false;
        if (!mix && (wt((X^a)|b)<4 || wt(a|(X^b))<4)) return false;
    }
    for (int h=nz;; h=(h-1)&nz) {
        if (wt(h)<=4) {
            int *s=degreeBound[h][0];
            if (max({s[X^a],s[X^b],s[X^a^b]}) < 5-wt(h)) return false;
            if (mix && max({s[a],s[b],s[X^a^b]}) < 5-wt(h)) return false;
        }
        if (!h) break;
    }
    return true;
}
// Return a bitmap of possible occupied corners of the last product.
int allowed(int p,int axis) {
    int *b=y[p], mask=15;
    bool A=!axis, hard=A||mix;
    int q=b[X];
    if (hard && wt(q)<5) return 0;
    for (int i=0; i<4; i++) for (int j=0; j<i; j++) {
        int l=b[T[i]], m=b[T[j]];
        if ((A && wt((q^l)|(q^m))<4) ||
            (!A && wt(l|m)<4) ||
            (!hard && (wt((q^l)|m)<4 || wt(l|(q^m))<4 || wt((q^l)|(q^m))<4)))
            mask &= (1<<i)|(1<<j);
        if (!mask) return 0;
    }
    for (int h=0; h<64; h++) if (wt(h)<=4) {
        int *v=degreeBound[h][p&h], s[4], r[4];
        if (hard && v[X]<5-wt(h)) return 0;
        for (int i=0; i<4; i++) {
            s[i]=v[T[i]];
            r[i]=v[T[i]^X];
        }
        if (hard) {
            for (int i=0; i<4; i++) for (int j=0; j<i; j++)
                if (max({A?r[i]:s[i],A?r[j]:s[j],v[T[i]^T[j]^X]})<5-wt(h))
                    return 0;
        } else if (max({min(s[0],r[0]),min(s[1],r[1]),
                       min(s[2],r[2]),min(s[3],r[3])}) < 4-wt(h)) return 0;
    }
    return mask;
}
bool bothAxes() {
    for (int axis=0; axis<2; axis++) {
        int orientations=0, corners=0;
        for (int p=0; p<64; p++) if (!(p&~nz)) {
            rows[axis][p]=allowed(p,axis);
            if (rows[axis][p]) {
                orientations |= p;
                corners |= rows[axis][p];
            }
        }
        if (!(rows[axis][0]&8) || orientations!=nz || wt(corners)<3)
            return false;
    }
    return true;
}
// Final affine average obstruction, with one reproducible certificate per row.
void finish() {
    assert(nz);
    int j=__builtin_ctz(nz), pivot=1<<j, low=pivot-1;
    int tail=63-(low+mix*pivot);
    assert(nz==63-low && X==(63^mix*pivot));
    assert(wt(d[j])>=2+!mix && wt(tail)>=2);
    for (int i=j+1; i<6; i++) assert(d[i]==d[j]+mix*pivot);
    for (int axis=0; axis<=mix; axis++) for (int p=0; p<64; p++)
        if (!(p&~nz) && rows[axis][p] && wt(p&tail)%2)
            assert(mix && (p & pivot));

    for (int i=0; i<6; i++) printf("%d,",d[i]);
    printf("%d,%d,%d,%d,%d,%d,", X,mix,T[0],T[1],T[2],T[3]);
    for (int axis=0; axis<=mix; axis++) for (int i=0; i<4; i++) {
        int t=T[i]^(axis?X:0);
        for (int p=0; p<64; p++) if (!(p&~tail) && wt(p)%2==mix) {
            int a=p|mix*pivot;
            if (bit(rows[axis][a],i)) continue;
            int z=(t&low)^((mix?bit(t,j):wt(t&p)%2)?d[j]:0);
            if (z) {
                printf("%d,%d,%d,%d,base,%d\n",axis,i,a,a,z);
                rejectedBase[mix]++;
                return;
            }
            if (mix) for (int q=p+1; q<64; q++) if (!(q&~tail) && wt(q)%2) {
                int b=q|pivot;
                if (!bit(rows[axis][b],i) && (t&(p^q))) {
                    printf("%d,%d,%d,%d,vary,%d\n",axis,i,a,b,t&(p^q));
                    rejectedVary[mix]++;
                    return;
                }
            }
        }
    }
    assert(false);
}
void process(Shape g) {
    countShapes++;
    U valid=prefixes(g,6);
    if (!(valid>>32)) return;
    countLive++;
    copy_n(g.d,6,d);
    prepare();
    for (X=32; X<64; X++) if (wt(X)>=5 && ((valid>>X)&1)) {
        countMasks++;
        for (mix=0; mix<=1; mix++) {
            for (T[0]=0; T[0]<64; T[0]++)
            for (T[1]=T[0]+1; T[1]<64; T[1]++) if (pairOK(0,1,true))
            for (T[2]=T[1]+1; T[2]<64; T[2]++)
                if (pairOK(0,2,true) && pairOK(1,2,true)) {
                    T[3]=T[0]^T[1]^T[2];
                    if (!pairOK(0,3,false) || !pairOK(1,3,false) ||
                        !pairOK(2,3,false)) continue;
                    origin[mix]++;
                    if (!bothAxes()) continue;
                    full[mix]++;
                    finish();
                }
        }
    }
}
// Build a layer of slots of equal longest-path depth, in sorted mask order.
void gen(Shape g,int i,int lo,int hi) {
    if (i==6) {process(g);return;}
    for (int a=lo; a<hi; a++) {
        g.d[i]=a;
        gen(g,i+1,a,hi);
        if (i+1<6) gen(g,i+1,hi,1<<(i+1));
    }
}
int main() {
    for (int i=0; i<6; i++) for (int a=0; a<(1<<i); a++)
        for (int x=0; x<64; x++) {
            U s=lift(U(1)<<drop(x,i,a),i,a);
            assert(s==((U(1)<<x)|(U(1)<<(x^(1<<i)^a))));
        }
    puts("d0,d1,d2,d3,d4,d5,x,mix,t0,t1,t2,t3,axis,corner,p,q,test,coefficient_mask");
    gen({},0,0,1);
    fprintf(stderr,"canonical prefixes %d, recursive survivors %d, output masks %d\n",
            countShapes,countLive,countMasks);
    for (int i=0; i<2; i++) {
        fprintf(stderr,"%s: origin %d, joint %d, base %d, vary %d, survivors %d\n",
            i?"mixed":"single",origin[i],full[i],rejectedBase[i],rejectedVary[i],
            full[i]-rejectedBase[i]-rejectedVary[i]);
        assert(full[i]==(i?246:42));
    }
}
