// Undo the hypothetical next reading on every surviving pair, with no center pair assumed.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct S{
 int a[15],cut[15];
 U zone,changes[16];
};
S rows[240];
int ix[256],out[64],goal,key;
bool base[256];
long long nodes,found;
struct Data{
    unsigned short live[240];
    unsigned char spare[30];
};
int rowof[30][64],delta[30][64];
inline int size_of(U mask){return __builtin_popcountll(mask);}
inline int first(U mask){return __builtin_ctzll(mask);}
void search(const Data& d,U P,U banned){
    nodes++;
    if(size_of(P)==goal){
        for(auto v:d.live)if(v!=1)return;
        found++;
        cout<<key;
        for(int v=0;v<256;v++)if(base[v]||(ix[v]>=0 && (P>>ix[v]&1)))cout<<" "<<v;
        cout<<"\n";return;
    }
    for(int g=0;g<30;g++)if(!d.spare[g]){
        for(int k=g*8;k<g*8+8;k++){
            // Union of the external sign differences still needing separation.
            int v=d.live[k]-1; U avail=0;
            for(;v;v&=v-1){
                avail|=rows[k].changes[first(v)];
            }
            banned|=rows[k].zone&~avail;
        }
    }
    banned|=P;
    if(64-size_of(banned)<goal-size_of(P))return;
    int n=100; U options=0;
    for(int k=0;k<240;k++){
        int v=d.live[k]-1;
        for(;v;v&=v-1){
            U candidates=rows[k].changes[first(v)]&~banned;
            int c=size_of(candidates);
            if(!c)return;
            if(c<n){n=c;options=candidates;}
        }
    }
    assert(n!=100);
    while(options){
        int j=first(options);U bit=1ULL<<j;options^=bit;
        Data t=d;
        for(int g=0;g<30;g++){
            int k=rowof[g][j],v=t.live[k];
            t.live[k]&=~delta[g][j];
            if(t.live[k]==v){assert(t.spare[g]);t.spare[g]--;}
        }
        search(t,P|bit,banned);
        banned|=bit;
    }
}
int main(int argc,char**argv){
    fill(ix,ix+256,-1);
    for(int i=0;i<64;i++){cin>>out[i];ix[out[i]]=i;}
    int index=0;
    for(auto&r:rows){
        for(auto&v:r.a)cin>>v;
        for(auto&v:r.cut)cin>>v;
        for(int i=0;i<8;i++){
            int j=ix[r.a[i]];
            rowof[index/8][j]=index;delta[index/8][j]=r.cut[i];
            r.zone|=1ULL<<j;
            for(int a=1;a<16;a++)if(r.cut[i]>>a&1)r.changes[a]|=1ULL<<j;
        }
        index++;
    }
    assert(cin);
    ifstream in(argv[1]);int count;in>>count;
    for(int i=0,v;i<64+240*15;i++)in>>v;
    for(key=0;key<count;key++){
        int h,w;in>>h>>w;goal=38-h;
        memset(base,0,sizeof(base));while(h--){int a;in>>a;base[a]=true;}
        assert(in);
        if(argc==4&&(key<atoi(argv[2])||key>=atoi(argv[3])))continue;
        Data d;
        for(int k=0;k<240;k++){
            int live=65535;
            for(int i=8;i<15;i++)if(base[rows[k].a[i]])live&=~rows[k].cut[i];
            d.live[k]=live;
        }
        for(int g=0;g<30;g++){
            int r=goal;
            for(int k=g*8;k<g*8+8;k++)r-=__builtin_ctz(__builtin_popcount(d.live[k]));
            assert(r==2);
            d.spare[g]=r;
        }
        search(d,0,0);
        if(key%10==0)cerr<<key<<" "<<nodes<<" "<<found<<endl;
    }
    cerr<<"nodes "<<nodes<<" completions "<<found<<endl;
}
