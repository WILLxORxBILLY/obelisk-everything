// Exact BFS modulo renaming on full eight-role tables. Goal is induced A6
// with both mobile rows in the stride-three orbit after the dependent cap.
#include <cstdio>
#include <vector>
#include <unordered_set>
#include <cstdint>
#include <algorithm>
using namespace std;
using U=uint64_t;
int row(U g,int i){return g>>(8*i)&255;}
U star[8][256];
U applyHit(U g,int i,int j){return g^star[j][row(g,i)^(1<<j)];}
struct State{U g; int parent,op;};
void witness(const vector<State>& states,int k){
    if(states[k].parent<0)return;
    witness(states,states[k].parent);
    printf(" %d%d",states[k].op/8,states[k].op%8);
}

// Pair canonicity: sort by degree then by neighbor degrees, enumerate every tie.
#include <array>
using A=array<int,8>;
U canon(U a){
    A f{},p{0,1,2,3,4,5,6,7},d{};
    for(int i:p)d[i]=__builtin_popcount(row(a,i));
    for(int i:p){
        f[i]=d[i]<<28;
        for(int j:p)if(row(a,i)>>j&1) f[i]+=1<<(3*d[j]);
    }
    sort(p.begin(),p.end(),[&](int i,int j){return f[i]!=f[j]?f[i]<f[j]:i<j;});
    U best=~U(0);
    for(;;){
        U tag=0;
        for(int i=1;i<8;i++)for(int j=0;j<i;j++)tag=(tag<<1)|((row(a,p[i])>>p[j])&1);
        best=min(best,tag);
        int j=8;
        while(j){
            int i=j-1;while(i && f[p[i-1]]==f[p[j-1]])--i;
            if(next_permutation(p.begin()+i,p.begin()+j))break;
            j=i;
        }
        if(!j)return best;
    }
}
int rot(int h,int s){return ((h<<s)|(h>>(7-s)))&127;}
bool eligible(int h){
    for(int s=0;s<7;s++)if(rot(27,s)==h)return true;
    return false;
}
void bfs(char bank,U g){
    vector<State> states{{g,-1,0}};
    unordered_set<U> seen{canon(g)};
    int low=0;
    for(int d=0;d<20;d++){
        int high=states.size();
        printf("%c depth %d layer %d\n",bank,d,high-low);fflush(stdout);
        for(int k=low;k<high;k++){
            U a=states[k].g;
            for(int x=0;x<8;x++)for(int y=x+1;y<8;y++){
                int b=255^(1<<x)^(1<<y), hx=row(a,x)&b, hy=row(a,y)&b;
                if(!hx||!hy)continue;
                int leaf=0,mid=0;
                for(int i=0;i<8;i++)if(b>>i&1){
                    int n=__builtin_popcount(row(a,i)&b);
                    if(n==1)leaf|=1<<i;
                    if(n==2)mid++;
                }
                if(mid!=4||__builtin_popcount(leaf)!=2)continue;
                int z=__builtin_ctz(leaf),seenMask=0,h=0,krow=0;
                for(int i=0;i<6;i++){
                    seenMask|=1<<z;
                    if(hx>>z&1)h|=1<<i;
                    if(hy>>z&1)krow|=1<<i;
                    int next=row(a,z)&b&~seenMask;
                    if(!next)break;
                    z=__builtin_ctz(next);
                }
                if(seenMask!=b)continue;
                h|=__builtin_parity(h)<<6;krow|=__builtin_parity(krow)<<6;
                if(!eligible(h)||!eligible(krow))continue;
                printf("%c depth %d x %d y %d word",bank,d,x,y);
                witness(states,k);printf("\n");fflush(stdout);return;
            }
        }
        for(int k=low;k<high;k++){
            U a=states[k].g;
            for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(row(a,i)>>j&1){
                U v=applyHit(a,i,j);
                if(seen.insert(canon(v)).second)states.push_back({v,k,i*8+j});
            }
        }
        low=high;
    }
    throw 1;
}
int main(){
    for(int j=0;j<8;j++)for(int m=0;m<256;m++)for(int k=0;k<8;k++)if(m>>k&1)
        star[j][m]^=(1ULL<<(8*j+k))^(1ULL<<(8*k+j));
    bfs('E',0x6894926186492916ULL);
    bfs('U',0x679b9d6e76b9d9e6ULL);
}
