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
static void screen(Word f,int output){
    tot++;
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
static constexpr int r=11, m=1<<r;
static Word X[r];
static int extra(Word f,const Space &W){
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
            vector<array<Word,r>> A(m);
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
        enumerate4(0,0);
        cerr<<"four-gate candidates "<<tot<<", spectrum "<<match8<<" "<<match11
            <<", incidence "<<left8<<" "<<left11<<"\n";
        assert(tot==31193600 && match8==39424 && match11==4224 && left8==34688 && left11==0);
    }else{
        // Input now includes a constant at bit 6. Bit 7+j denotes gate j.
        for(int i=0;i<6;i++)X[i]=V[1<<i];
        X[6]=~Word(0);
        int n=0,s9=0,s10=0;
        int a,b;
        while(cin>>a){
            Space W;
            for(int i=0;i<r;i++){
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
            s9+=extra(F9,W)==2;
            s10+=extra(F10,W)==2;
        }
        assert(n==1066 && s9==0 && s10>0);
        cout<<"aligned spans "<<n<<", two-extra successes "<<s9<<" "<<s10<<"\n";
    }
}
