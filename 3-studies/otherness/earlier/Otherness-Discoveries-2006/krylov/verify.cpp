// Independent finite-field witness. Translation of ProductChannel.lean:62,324,520-565.
// c++ -O3 -std=c++17 verify.cpp -o verify && ./verify 25
#include <algorithm>
#include <iostream>
#include <fstream>
#include <stdexcept>
#include <vector>
#include <map>
#include <tuple>
#include <cstdint>
using namespace std;
using F = int64_t;
using Row = vector<F>;
using M = vector<Row>;
#ifndef MODULUS
#define MODULUS 1000003
#endif
constexpr F P = MODULUS;
static_assert(P>201 && P<10000000,"prime must avoid denominators and allow products in int64");
static F mod(F x){x%=P;return x<0?x+P:x;}
static F inv(F x){
    if(!x)throw runtime_error("division by zero");
    F y=1;
    for(F a=P-2;a;a/=2,x=x*x%P)if(a%2)y=y*x%P;
    return y;
}
// Order the accepted raw rows by their pivot column. Eliminating the
// entries to the left of each pivot (subtracting multiples of smaller
// pivot rows) is determinant preserving. The selected pivot columns in
// increasing order give an upper triangular minor whose diagonal entries
// before normalization are multiplied below.
struct Basis {
    M piv;
    vector<int> source;
    int rank=0,candidate=0;
    F product=1;
    explicit Basis(int d):piv(d),source(d,-1){}
    bool insert(Row a){
        int id=candidate++,d=int(a.size());
        for(int i=0;i<d;++i)if(F x=a[i]){
            if(piv[i].empty()){
                F t=inv(x);
                product=product*x%P;
                for(int j=i;j<d;++j)a[j]=a[j]*t%P;
                piv[i]=a;source[i]=id;rank++;return true;
            }
            for(int j=i;j<d;++j)a[j]=mod(a[j]-x*piv[i][j]);
        }
        return false;
    }
    void witness(ostream& os,int n,const char* kind)const{
        os<<P<<'\t'<<n<<'\t'<<kind<<'\t'<<rank<<'\t'<<product<<'\t';
        bool first=true;
        for(int id:source)if(id>=0){os<<(first?"":",")<<id;first=false;}
        os<<'\t';first=true;
        for(int j=0;j<int(source.size());++j)if(source[j]>=0){os<<(first?"":",")<<j;first=false;}
        os<<"\n";
    }
};
struct Pair {
    int n, d;
    M R;
    vector<vector<pair<int,F>>> jumps;
    explicit Pair(int size,bool ring=true):n(size),d(n*(n+1)),R(n,Row(d)),jumps(d){
        map<tuple<int,int,int>,int> idx;
        for(int s=0;s<2;s++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)
            if(s?i<=j:j<=i){int a=int(idx.size());idx[{s,i,j}]=a;}
        if(int(idx.size())!=d)throw runtime_error("site count");
        for(auto entry:idx){
            int a=entry.second,s,i,j;tie(s,i,j)=entry.first;
            R[i][a]+=1;R[j][a]+=1; // multiply entire sensor by two
            auto add=[&](int x,int y,F rate){
                auto b=idx.find({s,x,y}); if(b==idx.end())return;
                jumps[a].emplace_back(b->second,mod(rate*(i==j?2:1)));
            };
            add(i+1,j,ring?2*(i+1)*inv(2*i+1):1);
            add(i-1,j,ring?2*i*inv(2*i+1):1);
            add(i,j+1,1);add(i,j-1,1);
        }
    }
    Row advance(const Row& u)const{ // row u times L, in amount coordinates
        Row v(d);
        for(int a=0;a<d;++a){
            F t=0;
            for(auto [b,r]:jumps[a])t+=r*(u[b]-u[a]);
            v[a]=mod(t);
        }
        return v;
    }
    // One row orbit beginning after one application of L.
    // On two blocks, an orbit of length d-2 with full rank rules out
    // every shared nonzero eigenvalue (see README).
    int orbit(ostream& os)const{
        Basis basis(d);
        Row u(d);
        F x=17;
        for(auto& t:u){x=(x*48271)%P;t=x;}
        for(int k=1;k<=d-2;k++){
            u=advance(u);
            if(!basis.insert(u))break;
        }
        basis.witness(os,n,"orbit");
        return basis.rank;
    }
    vector<int> ranks(int limit,ostream& os)const{
        M rows=R;
        Basis basis(d);
        vector<int> out;
        for(int k=0;k<=limit;k++){
            for(auto& row:rows){
                basis.insert(row);
                row=advance(row);
            }
            out.push_back(basis.rank);
            if(basis.rank==d)break;
        }
        basis.witness(os,n,"pooled");
        return out;
    }
};
int main(int argc,char **argv){
    for(F i=2;i*i<=P;i++)if(P%i==0)throw runtime_error("not prime");
    int top=argc==2?stoi(argv[1]):25;
    if(top>100||top<2)return 2;
    ofstream os("minors-"+to_string(P)+".tsv");
    os.exceptions(ios::failbit|ios::badbit);
    os<<"prime\tn\ttest\torder\tdeterminant_mod_prime\tordered_row_ids\tordered_column_ids\n";
    cout<<"n\tsites\tobserved_rows_k0_to_last\tlast_power\tlower_bound\tpenultimate_rank_mod_p\tfinal_rank_mod_p\tmodulus\torbit_rank_mod_p\trank_sequence_mod_p\n";
    for(int n=2;n<=top;n++){
        Pair op(n);
        auto r=op.ranks(n+2,os);
        for(int k=0;k<=n+2;k++)
            if(r.at(k)!=min(op.d,n+k*(n-1)))throw runtime_error("staircase mismatch");
        int orbit=op.orbit(os);
        if(orbit!=op.d-2)throw runtime_error("no full orbit");
        if(r.back()!=op.d)throw runtime_error("no full-rank witness");
        cout<<n<<'\t'<<op.d<<'\t'<<r.size()*n<<'\t'<<r.size()-1<<'\t'<<n+2<<'\t'<<r[r.size()-2]<<'\t'<<r.back()<<'\t'<<P<<'\t'<<orbit<<'\t';
        for(size_t i=0;i<r.size();i++)cout<<(i?",":"")<<r[i];
        cout<<endl;
    }
}
