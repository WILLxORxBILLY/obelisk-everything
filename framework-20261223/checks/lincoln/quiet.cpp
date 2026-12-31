// All worlds of n things with two answers. D[a][b]: a is other to b. Asked: whenever u is other to v (one way is enough) some c is there with "a silent maker changes nothing":
//   left:  w-answers of c: if u is silent to w, c is to w what v is; if v is silent to w, c is to w what u is.     right: the same for what w is to c.
// Counted: with or without "nothing is other to itself"; is otherness the same both ways? is what is made other to both makers?
#include <cstdio>
#include <vector>
#include <cstdint>
using namespace std;
int main(){
  for(int n=2;n<=5;n++){ long cnt[2][2][2]={}, any[2][2]={}, notnew=0; int ex[3]={0,0,0}; int cells=n*(n-1);
    vector<pair<int,int>> C; for(int a=0;a<n;a++) for(int b=0;b<n;b++) if(a!=b) C.push_back({a,b});
    int full=(1<<n)-1;
    for(int selfm=0;selfm<(1<<n);selfm++){ if(n==5&&selfm) continue; if(selfm&(selfm+1)) continue; // self-others taken first, up to order
      for(uint32_t m=0;m<(1u<<cells);m++){ int row[5]={},col[5]={}; for(int a=0;a<n;a++) if(selfm>>a&1){row[a]|=1<<a;col[a]|=1<<a;}
        for(int i=0;i<cells;i++) if(m>>i&1){row[C[i].first]|=1<<C[i].second; col[C[i].second]|=1<<C[i].first;}
        if(!m&&!selfm) continue;
        bool two=true; for(int a=0;a<n;a++) if(row[a]!=col[a]) two=false;
        for(int mode=0;mode<3;mode++){ // 0 both sides, 1 left only, 2 right only
          bool ok=true; bool nw=true;
          for(int u=0;u<n&&ok;u++) for(int v=0;v<n&&ok;v++) if(row[u]>>v&1){ bool f=false,g=false;
            for(int c=0;c<n;c++){ bool L=((row[c]^row[v])&~row[u]&full)==0 && ((row[c]^row[u])&~row[v]&full)==0; bool R=((col[c]^col[v])&~col[u]&full)==0 && ((col[c]^col[u])&~col[v]&full)==0;
              if((mode==2||L)&&(mode==1||R)){ f=true; if((row[c]>>u&1)&&(row[c]>>v&1)&&(col[c]>>u&1)&&(col[c]>>v&1)) g=true; } }
            if(!f) ok=false; if(!g) nw=false; }
          if(!ok) continue;
          if(mode==0){ cnt[selfm!=0][two][nw]++; } else any[mode-1][two]+= !selfm;
          if(!two && !selfm && mode && !ex[mode]){ ex[mode]=1; printf("  %d things, %s only, one-way example:",n,mode==1?"left":"right"); for(int a=0;a<n;a++){printf(" "); for(int b=0;b<n;b++) printf("%d",row[a]>>b&1);} printf("\n"); }
          if(!two && selfm && mode==0 && !ex[0]){ ex[0]=1; printf("  %d things, both sides, something other to itself, one-way example:",n); for(int a=0;a<n;a++){printf(" "); for(int b=0;b<n;b++) printf("%d",row[a]>>b&1);} printf("\n"); }
        } } }
    printf("%d things. Nothing other to itself: both ways %ld (made thing other to both makers in %ld), one way somewhere %ld | something other to itself: both ways %ld, one way somewhere %ld | asked on one side only: both ways %ld, %ld, one way somewhere %ld, %ld\n",n,cnt[0][1][0]+cnt[0][1][1],cnt[0][1][1],cnt[0][0][0]+cnt[0][0][1],cnt[1][1][0]+cnt[1][1][1],cnt[1][0][0]+cnt[1][0][1],any[0][1],any[1][1],any[0][0],any[1][0]); } }
