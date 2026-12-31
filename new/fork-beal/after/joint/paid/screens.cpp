/* Report 19. Exhaustive lower bounds for the six-bit Boolean interfaces.
   Inputs are truth tables of exactly the records in ../origin.json.
   No hashes, random choices, external solvers or nonlinear input features. */
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Word = uint64_t;
static int parity(Word v){return __builtin_parityll(v);}
static int wt(Word v){return __builtin_popcountll(v);}
static Word V[4096];
static int gates[8];
static Word H8,H11,F9,F10;
static uint64_t tot=0;
static int match8=0,match11=0,left8=0,left11=0;
static void axes(){
    for(int i=0;i<64;i++)
        for(int j=0;j<64;j++)V[i]|=Word(parity(i&j))<<j;
}
static vector<int> signature(Word f){
    int n[64]={};
    for(int i=0;i<64;i++) if(f>>i&1)
        for(int j=0;j<64;j++) if(f>>j&1)n[i^j]++;
    vector<int> result;
    for(int i=0;i<64;i++) if(f>>i&1){
        int a=0;
        for(int j=0;j<64;j++)if(f>>j&1)a+=n[i^j]*n[i^j];
        result.push_back(a);
    }
    sort(result.begin(),result.end());
    return result;
}
// Rank-six quadratic and odd-bit pairs. Test every prefix of three or four
// gates in the same normalized recursion. Discard affine terms in membership.
#include <unordered_set>
static unordered_set<Word> products;
static Word nonlinear(Word x){
    for(int j=0;j<6;j++)x^=(x<<(1<<j))&V[1<<j];
    return x&~Word(0x100010117ULL); // delete coefficients indexed 0,1,2,4,8,16,32
}
static int bent[5]={},preserved[5]={};
static Word quadratic=0;
static void rank_test(Word f,int out,int k){
    Word poly=nonlinear(f);
    if (poly & ~quadratic)return;
    for(int i=0;i<64;i++)if(abs(32-wt(f^V[i]))!=4)return;
    bent[k]++;
    // When k=4 no pair involving an affine wire can have odd weight.
    // The fourth gate is the sum of the quadratic and previous wires.
    int h=out>>6, n=1<<(k-1);
    Word X[16]={};
    for(int i=0;i<n;i++){X[i]=V[i<<6];X[i^h]=V[i<<6]^f;}
    if(k==4){
        bool odd=false;
        for(int i=1;i<=8;i*=2)for(int j=1;j<i;j*=2)odd|=parity(X[i]&X[j]);
        if(!odd)return;
    }
    preserved[k]++;
    vector<int> good;
    for(int i=1;i<2*n;i++)if(products.count(nonlinear(X[i])))good.push_back(i);
    for(int a:good)for(int b:good)for(int c:good)if((a^b^c)==h)return;
    assert(false && "no three parallel products found");
}

static void screen(Word f,int output){
    tot++;
    rank_test(f,output,4);
    /* Both coarsenings have a single Walsh peak at the constant mask.
       Removing an output affine offset moves this peak. */
    int freq[65]={};Word peak=0;
    for(int i=0;i<64;i++){
        Word v=f^V[i];
        int w=64-2*wt(v),a=abs(w);
        if(a!=0&&a!=4&&a!=8&&a!=12&&a!=36)return;
        if(a==36)peak=w<0?~v:v;
        freq[a]++;
    }
    if(freq[36]!=1)return;
    if(freq[4]==49&&freq[12]==14){
        match8++;
        if(signature(peak)==signature(~H8)){
            left8++;
            cout<<peak<<" "<<output;
            for(int x:gates)cout<<" "<<x;
            cout<<"\n";
        }
    }
    if(freq[0]==16&&freq[4]==21&&freq[8]==16&&freq[12]==10){
        match11++;
        if(signature(peak)==signature(~H11))left11++;
    }
}
static void enumerate4(int k,int r){
    // wires in this recursion use bits 0..5 for raw inputs, bit 6+j for gate j
    const int n=64<<k;
    for(int t=max(0,6-r-2*(3-k));t<=min(2,6-r);t++){
        for(int a=0;a<n;a++){
            if((a&63)>=(1<<r))continue;
            if(t>0 && (a&63))continue;
            if(t==0 && !a)continue;
            int u=a+(t>0?1<<r:0);
            for(int b=0;b<n;b++){
                if((b&63)>=(1<<r))continue;
                if(t==2 && (b&63))continue;
                if(t==0 && !(a<b && b<(a^b)))continue;
                if(t==1 && (!b || a>((a^b)&~63)))continue;
                int v=b+(t==2?2<<r:0);
                Word z=V[u]&V[v];
                gates[2*k]=u;gates[2*k+1]=v;
                if(k==3){
                    for(int h=0;h<n;h+=64)screen(z^V[h],n+h);
                }else{
                    for(int h=0;h<n;h++)V[n+h]=V[h]^z;
                    if(k==2 && r+t==6)for(int h=0;h<n;h+=64)rank_test(z^V[h],n+h,3);
                    enumerate4(k+1,r+t);
                }
            }
        }
    }
}

struct Space {
    Word row[64]={};
    int dim=0;
    Word rem(Word x)const{
        Word t=x;
        while(t){
            int i=__builtin_ctzll(t);
            Word mask=Word(1)<<i;
            x^=row[i];t=x&~(mask|(mask-1));
        }
        return x;
    }
    bool add(Word x){
        while(x){
            int i=__builtin_ctzll(x);
            if(!row[i]){row[i]=x;dim++;return true;}
            x^=row[i];
        }
        return false;
    }
    bool has(Word x)const{
        while(x){
            int i=__builtin_ctzll(x);
            if(!row[i])return false;
            x^=row[i];
        }
        return true;
    }
};

// Exact cost of reaching f after a four-product prefix. Test only 1 or 2 extra
// products. No operand constants need to be varied except the nested selector.
static constexpr int r=11;
static Word X[r];
static int extra(Word f,const Space &W,int r=11){
    int m=1<<r;
    Space two=W;
    for(int j=0;j<r;j++)for(int k=0;k<j;k++)two.add(X[j]&X[k]);
    // f is outside even the full quadratic span: this excludes one product
    // and two products evaluated independently.
    assert(!two.has(f));
    for(int i=1;i<m;i++) if(!(i&64)){
        Space P=W;
        for(int j=0;j<r;j++)P.add(V[i]&X[j]);
        Word t=P.rem(f);
        for(int b=0;b<=1;b++){
            Word M=V[i|(b<<6)];
            Space zero;
            for(int k=0;k<r;k++)zero.add((~M)&X[k]);
            if(!zero.has(f&~M))continue;
            vector<array<Word,11>> A(m);
            for(int j=0;j<r;j++)for(int k=0;k<r;k++)
                A[1<<j][k]=P.rem(M&X[k]&X[j]);
            for(int j=1;j<m;j++) if(!(j&64)){
                Space D;
                for(int k=0;k<r;k++){
                    if(j&(j-1))A[j][k]=A[j&(j-1)][k]^A[j&-j][k];
                    D.add(A[j][k]);
                }
                if(D.has(t))return 2;
            }
        }
    }
    return 3; // lower bound
}
int main(int argc,char**argv){
    axes();
    assert(cin>>H8>>H11>>F9>>F10);
    if(argc==1){
        for(int i=0;i<64;i++)if(wt(i)==2)quadratic|=Word(1)<<i;
        for(int i=1;i<64;i++)for(int j=1;j<i;j++)products.insert(nonlinear(V[i]&V[j]));
        assert(products.size()==651);
        enumerate4(0,0);
        cerr<<"rank-six quadratic at gate 3: "<<bent[3]<<", at 4: "<<bent[4]<<", odd-capable: "<<preserved[4]<<"; all reorderable"<<endl;
        cerr<<"four-gate candidates "<<tot<<", spectrum "<<match8<<" "<<match11
            <<", incidence "<<left8<<" "<<left11<<"\n";
        assert(tot==31193600 && match8==39424 && match11==4224 && left8==34688 && left11==0);
    }else{
        // Input now includes a constant at bit 6. Bit 7+j denotes gate j.
        for(int i=0;i<6;i++)X[i]=V[1<<i];
        X[6]=~Word(0);
        bool one=string(argv[1])=="one";
        int lim=one?10:11;
        int n=0,s9=0,s10=0;
        int a,b;
        while(cin>>a){
            Space W;
            for(int i=0;i<lim;i++){
                if(i>=7){
                    if(i>7)assert(cin>>a);
                    assert(cin>>b);
                    assert(a>=0 && b>=0 && a<(1<<i) && b<(1<<i));
                    X[i]=V[a]&V[b];
                }
                assert(W.add(X[i]));
                for(int j=0;j<(1<<i);j++)V[(1<<i)+j]=V[j]^X[i];
            }
            assert(W.has(H8));
            n++;
            if(one){assert(extra(F9,W,10)==3);continue;}
            s9+=extra(F9,W)==2;
            s10+=extra(F10,W)==2;
        }
        if(one){assert(n==1120);cout<<"1120 decompositions of 17, no two-gate finish for 1"<<endl;return 0;}
        assert(n==1066 && s9==0 && s10>0);
        cout<<"aligned spans "<<n<<", two-extra successes "<<s9<<" "<<s10<<"\n";
    }
}
