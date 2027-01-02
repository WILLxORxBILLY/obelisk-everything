#define main computeLive
#include "live.cpp"
#undef main
using P=array<int,8>;
int applyGrade(int x,P p){int y=0;for(int i=0;i<8;i++)if(x>>i&1)y|=1<<p[i];return y;}
map<int,vector<int>> orbits;
int rep[12096];
P lift[12096];
void group(){
    map<F,int> idx;
    for(int i=0;i<12096;i++)idx[chart[i].v]=i;
    P p{0,1,2,3,4,5,6,7};vector<P> ps;
    do{
        bool ok=true;
        for(int j=0;j<8;j++)if(applyGrade(row[j],p)!=row[p[j]])ok=false;
        if(ok)ps.push_back(p);
    }while(next_permutation(p.begin(),p.end()));
    fill(begin(rep),end(rep),-1);
    for(int f=0;f<12096;f++)if(rep[f]<0)for(auto u:ps){
        F g=chart[f].v;for(int&x:g)x=applyGrade(x,u);
        sort(g.begin(),g.end());int j=idx.at(g);
        assert(liveSet[j]==liveSet[f]);
        if(rep[j]<0){rep[j]=f;lift[j]=u;if(liveSet[f])orbits[f].push_back(j);}
    }
    cerr<<ps.size()<<" automorphisms, "<<orbits.size()<<" viable orbits\n";
}
S full;H zero;
bool check(){
    resetDist();
    if(!can(full,zero,0,6))return false;
    for(auto &[f,v]:orbits)if(liveSet[f]&&!can(full,zero,f,5))return false;
    return true;
}
long long calls=0;
bool build(S s,H h,int f,int t,string &out){
    ++calls;
    if(!can(s,h,f,t))return false;
    if(h.count()==16&&liveSet[f]){out="null";return true;}
    vector<pair<int,int>> opts;
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];
        if(p.any()&&safe(s^p,p))opts.emplace_back(-int(p.count()),x);
    }
    sort(opts.begin(),opts.end());
    string l="null",r;
    for(auto [n,x]:opts){
        S p=s&hits[x];
        if((p==s||build(s^p,h,f,t,l))&&build(p,grow(h,x),f,t,r)){
            out="["+to_string(x)+","+(p==s?"null":l)+","+r+"]";
            return true;
        }
    }
    if(t)for(int i=0;i<8;i++){
        int g=chart[f].to[i];
        if(g!=f&&(h.count()!=16||distTo[g]<distTo[f])&&build(s,h,g,t-1,r)){
            out="["+to_string(-1-i)+","+r+"]";return true;
        }
    }
    return false;
}
int main(int argc,char**argv){
    setup();full.set();zero.set(0);
    ifstream inp(argv[1]);int i;while(inp>>i)liveSet[i]=true;
    group();
    assert(check());
    if(argc>2){
        bool changed;
        do{
            changed=false;
            for(auto it=orbits.rbegin();it!=orbits.rend();++it)if(liveSet[it->first]){
                for(int f:it->second)liveSet[f]=false;
                if(!check())for(int f:it->second)liveSet[f]=true;
                else changed=true;
            }
            cerr<<"remaining "<<count(begin(liveSet),end(liveSet),true)<<endl;
        }while(changed);
    }
    resetDist();
    for(i=0;i<12096;i++)if(i==0||liveSet[i]){
        cout<<i<<" "<<rep[i]<<" ";for(int j:lift[i])cout<<j;cout<<" ";
        for(int x:chart[i].v)cout<<x<<" ";
        if(rep[i]==i){
            string tree;
            bool ok=build(full,zero,i,i==0?6:5,tree);
            cerr<<i<<" "<<ok<<" "<<calls<<" "<<tests<<endl;
            assert(ok);cout<<tree;
        }
        cout<<"\n";
    }
}
