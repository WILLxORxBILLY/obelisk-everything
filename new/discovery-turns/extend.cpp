#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int wt(U t){return __builtin_popcountll(t);}
struct Flat{int v[15]; U exterior;};
struct Menu{U domain; vector<U> choices;};
Flat G[240]; Menu M[240][3];int num[256],axis[64];
bool P[256];
long long nodes,sol;
U weight;
bool basis(Flat &g,U bits){
    int b[8]={},n=0;
    for(int x:g.v)if(P[x]||(num[x]>=0&&(bits>>num[x]&1))){
        for(int i=7;i>=0;i--)if(x>>i&1){
            if(!b[i]){b[i]=x;n++;break;}
            x^=b[i];
        }
    }
    return n==4;
}
void prep(int i){
    auto &g=G[i];
    int h=0;for(int v:g.v)h+=P[v];
    for(auto &m:M[i]){m.domain=g.exterior;m.choices.clear();}
    for(U u=g.exterior;;u=(u-1)&g.exterior){
        int e=h+wt(u)-4;
        if(0<=e&&e<=2&&basis(g,u)) M[i][e].choices.push_back(u);
        if(!u)break;
    }
    for(auto &m:M[i])assert(!m.choices.empty());
}
Menu *m[240]; int need,id,a1,a2;
void solve(U yes,U no){
    nodes++;
    if(wt(yes)>need||wt(no)>64-need)return;
    int best=100; U pivot=0;
    do{
        U before=yes|no;
        best=100;
        for(auto p:m){
            U a=yes&p->domain,b=no&p->domain;
            if(!(a|b)&&p->choices.size()>1){
                if((int)p->choices.size()<best){
                    best=p->choices.size();pivot=p->domain;
                }
                continue;
            }
            U common=p->domain,any=0;
            int n=0;
            for(U v:p->choices)if(!(v&b)&&(v&a)==a){common&=v;any|=v;n++;}
            if(!n)return;
            yes|=common;no|=p->domain&~any;
            if(n>1&&n<best){best=n;pivot=any^common;}
        }
        if((yes|no)==before)break;
    }while(true);
    if(~(yes|no)==0){
        assert(wt(yes)==need);sol++;
        cout<<id<<" "<<weight<<" "<<axis[a1]<<" "<<axis[a2]<<" ";
        for(int i=0;i<256;i++)if(P[i]||(num[i]>=0&&(yes>>num[i]&1)))cout<<i<<" ";
        cout<<"\n";return;
    }
    assert(best<100 && pivot && !(pivot&(yes|no)));
    U v=pivot&-pivot;
    solve(yes|v,no);solve(yes,no|v);
}
int main(int argc,char **argv){
    int count;cin>>count;
    fill(num,num+256,-1);
    for(int i=0;i<64;i++){cin>>axis[i];num[axis[i]]=i;}
    for(auto &g:G){for(auto &v:g.v){cin>>v;if(num[v]>=0)g.exterior|=U(1)<<num[v];}assert(wt(g.exterior)==8);}
    for(id=0;id<count;id++){
        int h;cin>>h>>weight;need=38-h;memset(P,0,sizeof(P));
        while(h--){int v;cin>>v;P[v]=true;}
        assert(cin);
        if(argc==3&&(id<atoi(argv[1])||id>=atoi(argv[2])))continue;
        for(int i=0;i<240;i++)prep(i);
        for(a1=0;a1<64;a1++)for(a2=a1;a2<64;a2++){
            for(int i=0;i<240;i++){
                U d=G[i].exterior;
                m[i]=&M[i][((d>>a1)&1)+((d>>a2)&1)];
            }
            solve(0,0);
        }
        if(id%20==0)cerr<<id<<" "<<nodes<<" "<<sol<<endl;
    }
    cerr<<"nodes "<<nodes<<" solutions "<<sol<<endl;
}
