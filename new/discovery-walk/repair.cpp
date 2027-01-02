#include "graph.h"
using M=__uint128_t;
int wt(M m){return __builtin_popcountll(U(m))+__builtin_popcountll(U(m>>64));}
int low(M m){return U(m)?__builtin_ctzll(U(m)):64+__builtin_ctzll(U(m>>64));}
M clause[4050];
long long calls,leaves,tot;
int hist[150],bound=135;
M best;
void solve(const vector<M>&R,M P,M N){
    calls++;
    if(wt(P)>=bound)return;
    if(R.empty()){leaves++;bound=wt(P);best=P;return;}
    M disjoint=0;int extra=0;
    for(auto r:R)if(!(r&P)){
        M m=r&~N;if(!m)return;
        if(!(m&disjoint)){disjoint|=m;extra++;}
    }
    if(wt(P)+extra>=bound)return;
    M c=0;int k=130;
    vector<M> Q;
    for(auto r:R)if(!(r&P)){
        M t=r&~N;Q.push_back(t);
        if(wt(t)<k){k=wt(t);c=t;}
    }
    if(!k)return;
    if(Q.empty()){bound=wt(P);best=P;leaves++;return;}
    while(c){
        M m=c&-c;
        solve(Q,P|m,N);
        N|=m;c^=m;
    }
}
int main(int argc,char **argv){
 build();
 ifstream paths(argv[1]);string w;
 while(paths>>w){
    tot++;int v=0;S bank=nodes[0].covered;
    for(char a:w){v=nodes[v].next[a-'0'];bank=join(bank,nodes[v].covered);}
    vector<int> labels;
    fill(clause,clause+4050,0);
    for(int a:axes)if(covers(bank,bitof[a])){
        M flag=M(1)<<labels.size();labels.push_back(a);
        for(int j=0;j<64;j++)for(U b=difference[a][j];b;b&=b-1)
            clause[64*j+__builtin_ctzll(b)]|=flag;
    }
    assert(labels.size()<128);
    M forced=0;
    for(auto &c:clause){assert(c);if(!(c&(c-1)))forced|=c;}
    hist[wt(forced)]++;
    if(wt(forced)>=bound)continue;
    vector<M> R;
    for(auto c:clause)if(!(c&forced))R.push_back(c);
    sort(R.begin(),R.end(),[](M a,M b){return wt(a)==wt(b)?a<b:wt(a)<wt(b);});
    R.erase(unique(R.begin(),R.end()),R.end());
    int before=bound;solve(R,forced,0);
    if(before!=bound){
       cout<<bound<<" "<<w;
       for(int j=0;j<(int)labels.size();j++)if(best>>j&1)cout<<" "<<labels[j];
       cout<<endl;
    }
 }
 cout<<"paths "<<tot<<" nodes "<<calls<<" improving "<<leaves<<" optimum "<<bound<<endl;
 for(int i=0;i<135;i++)if(hist[i])cout<<"singletons "<<i<<" "<<hist[i]<<endl;
}
