// Anonymous singleton readout, relations with loops. 0 means the losing trap.
#include <cstdio>
#include <array>
#include <cassert>
#include <set>
#include <algorithm>
#include <vector>
using namespace std;
static int alt(int m) {return m^(__builtin_parity((unsigned)m)?15:0);}
struct Move {int l,r,u,v;};
vector<Move> menu;
int solve(const int *N,int goal){
    // The first two supports consist of current possibilities. The other two
    // track still-unserved starting factors. Any such factor with a departure
    // could be stranded immediately and forever, so it must be paid at once.
    int value[65536]={};
    auto idx=[](int u,int v,int s,int t){return u|(v<<4)|(s<<8)|(t<<12);};
    int first=idx(15,15,goal==1?15:0,goal==1?15:0);
    vector<int> nodes={first};value[first]=-1;
    vector<vector<array<int,2>>> arrows;
    for(size_t k=0;k<nodes.size();k++){
        int i=nodes[k],u=i&15,v=(i>>4)&15,s=(i>>8)&15,t=i>>12;
        vector<array<int,2>> row;
        for(auto m:menu){
            if(goal==2&&((u&~m.l)||(v&~alt(m.l))))continue;
            int a=s&~m.l,b=t&~alt(m.l);
            if(N[16]&(a|b))continue;
            array<int,2> z{};
            for(int j=0;j<2;j++){
                int p=m.u^(j?0:15),q=m.v^(j?0:15);
                int U=N[u&p],V=N[v&q],S=a&p,T=b&q;
                if((!U||!V)&&!(S||T))continue;
                int h=idx(U,V,S,T);
                z[j]=h;
                if(!value[h]){nodes.push_back(h);value[h]=-1;}
            }
            row.push_back(z);
            if(!z[0]&&!z[1])break;
        }
        arrows.push_back(row);
    }
    for(int d=1;;d++){
        bool changed=false;
        for(size_t j=0;j<nodes.size();j++)if(value[nodes[j]]<0){
            for(auto e:arrows[j]){
                int a=value[e[0]],b=value[e[1]];
                if(a>=0&&b>=0&&a<d&&b<d){value[nodes[j]]=d;changed=true;break;}
            }
        }
        if(value[first]>=0)return d;
        if(!changed){
            for(size_t j=0;j<nodes.size();j++)if(value[nodes[j]]<0)
              for(auto e:arrows[j])assert(value[e[0]]<0||value[e[1]]<0);
            return 0;
        }
    }
}
int main(){
  set<array<int,3>> seen;
  for(int a=0;a<16;a++)for(int b=0;b<16;b++){
    int u=a&b,v=alt(a)&alt(b);
    if(seen.insert({a,u,v}).second)menu.push_back({a,b,u,v});
  }
  for(int r=0;r<65536;r++){
    if((r&0x1248)!=0x1248)continue;
    int N[17]={};
    for(int i=0;i<4;i++){
      int out=(r>>(4*(3-i)))&15;
      for(int s=1;s<16;s++)if(s>>i&1)N[s]|=out;
      if(out!=(1<<i))N[16]|=1<<i;
    }
    printf("%04x %d %d %d\n",r,solve(N,0),solve(N,1),solve(N,2));
  }
}
