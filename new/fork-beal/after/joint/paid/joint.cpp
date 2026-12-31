/* Stop after the first product escaping the demanded span. Test every possible
   one-dimensional enlargement. All truth tables are normalized at input zero. */
#include <cstdint>
#include <vector>
#include <map>
#include <iostream>
#include <cassert>
using namespace std;
using Word=uint64_t;
struct Mat{
    Word p[64]={}, q[64]={};
    Word red(Word x)const{
        for(int i=63;i>=0;--i)if((x>>i)&1)x^=p[i];
        return x;
    }
    // For dependent columns return the XOR of their payload vectors.
    Word relation(Word x,Word y){
        while(x){
            int i=63-__builtin_clzll(x);
            if(!p[i]){p[i]=x;q[i]=y;return 0;}
            x^=p[i];y^=q[i];
        }
        return y;
    }
    bool insert(Word x){
        while(x){
            int i=63-__builtin_clzll(x);
            if(!p[i]){p[i]=x;return true;}
            x^=p[i];
        }
        return false;
    }
};
vector<Word> closure(vector<Word>B,const Mat &target){
    Mat W;
    for(Word x:B)assert(W.insert(x));
    while(true){
        int m=B.size();
        assert(m<=18);
        vector<vector<Word>> T(m,vector<Word>(m));
        for(int i=0;i<m;i++)for(int j=0;j<m;j++) T[i][j]=target.red(B[i]&B[j]);
        Word a=0, cols[64]={};
        for(int k=1;k<(1<<m);k++){
            // Gray order for a, maintaining the matrix of b -> ab mod target.
            int i=__builtin_ctz(k);
            a^=B[i];
            Mat P;
            for(int j=0;j<m;j++){
                cols[j]^=T[i][j];
                Word b=P.relation(cols[j],B[j]);
                if(b && W.insert(a&b))B.push_back(a&b);
            }
        }
        if(int(B.size())==m)return B;
    }
}
int main(){
    vector<Word> axes;
    Mat target;
    for(int i=0;i<6;i++){
        Word x=0;
        for(int j=0;j<64;j++)x|=Word(j>>i&1)<<j;
        axes.push_back(x);assert(target.insert(x));
    }
    Word x;
    int extra=0;
    while(cin>>x){assert(!(x&1));extra+=target.insert(x);}
    assert(extra==11);
    auto bank=closure(axes,target);
    assert(bank.size()==9);
    vector<Word> values={0};
    for(Word t:bank){
        int s=values.size();
        for(int j=0;j<s;j++)values.push_back(t^values[j]);
    }
    map<Word,Word> candidates;
    for(Word t:values)for(Word u:values)if(t<u){
        Word z=t&u;
        Word v=target.red(z);
        if(v)candidates.emplace(v,z);
    }
    map<int,int> bins;
    for(auto &[v,g]:candidates){
        auto B=bank;B.push_back(g);
        auto T=target;assert(T.insert(g));
        int n=closure(B,T).size();
        assert(n<18);++bins[n];
    }
    cout<<"one-extra candidates "<<candidates.size()<<" | terminal ranks";
    for(auto [n,k]:bins)cout<<" "<<n<<"="<<k;
    cout<<"\n";
}
