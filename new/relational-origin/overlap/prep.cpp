// Breadth-first search on the labeled full eight-role comparison table.
// Goal: omit one idle role. Remaining seven form A7 or E6 with an attached tip.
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
void bfs(char bank,U g){
    vector<State> states{{g,-1,0}};
    unordered_set<U> seen{g};
    int found=0,low=0;
    for(int d=0;d<9;d++){
        int high=states.size();
        printf("%c depth %d layer %d\n",bank,d,high-low);fflush(stdout);
        for(int k=low;k<high;k++){
            U a=states[k].g;
            int deg=__builtin_popcountll(a);
            for(int idle=0;idle<8;idle++){
                if(deg-2*__builtin_popcount(row(a,idle))!=12)continue;
                int mask=255^(1<<idle);
                for(int t=0;t<8;t++){
                    int h=row(a,t)&mask;
                    if(t==idle||__builtin_popcount(h)!=1)continue;
                    int b=mask^(1<<t),leaves=0,middles=0,center=0,x=0,y=0;
                    for(int i=0;i<8;i++)if(b>>i&1){
                        int r=row(a,i)&b,n=__builtin_popcount(r);
                        if(n==1){leaves++;x|=1<<i;}
                        if(n==2)middles++;
                        if(n==3){center++;y=r;}
                    }
                    if(!(x&h))continue;
                    int type=0;
                    if(leaves==2&&middles==4)type=1;
                    if(leaves==3&&middles==2&&center==1&&__builtin_popcount(y&x)==1)type=2;
                    if(!type||(found&type)) continue;
                    int reach=h;
                    for(int i=0;i<6;i++)for(int j=0;j<8;j++)if(reach>>j&1)reach|=row(a,j)&b;
                    if(reach!=b)continue;
                    found|=type;
                    printf("%c %s depth %d idle %d target %d tip %d word",bank,type==1?"A6":"E6",d,idle,t,__builtin_ctz(h));
                    witness(states,k);printf("\n");fflush(stdout);
                    if(found==3)return;
                }
            }
        }
        for(int k=low;k<high;k++){
            U a=states[k].g;
            for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(row(a,i)>>j&1){
                U v=applyHit(a,i,j);
                if(seen.insert(v).second)states.push_back({v,k,i*8+j});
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
