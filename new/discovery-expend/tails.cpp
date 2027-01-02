#define main raw_main
#include "raw.cpp"
#undef main
using Vect=array<uint16_t,10>;
using SetV=vector<Vect>;
unordered_map<Set,SetV,Hash> table;
bool le(const Vect&a,const Vect&b){
 for(int i=0;i<10;i++)if(a[i]>b[i])return false;
 return true;
}
void insertv(SetV&v,const Vect&x){
 for(const Vect&y:v)if(le(y,x))return;
 v.erase(remove_if(v.begin(),v.end(),[&](auto&y){return le(x,y);}),v.end());
 v.push_back(x);
}
SetV tails(const Set&s,int f,int d){
 Set key;
 if(d>1){
    key=s;key.push_back(f);key.push_back(d);
    auto it=table.find(key);if(it!=table.end())return it->second;
 }
 vector<pair<int,uint16_t>> a;a.reserve(s.size());
 for(int i:s){
    int k=0;for(int x:frames[f].f)k=3*k+V[i][x];
    a.emplace_back(k,i);
 }
 sort(a.begin(),a.end());
 SetV z(1);
 for(int lo=0,hi;lo<(int)a.size();lo=hi){
    hi=lo+1;while(hi<(int)a.size()&&a[hi].first==a[lo].first)hi++;
    if(hi-lo==1)continue;
    for(auto&x:z)x[d-1]+=hi-lo;
    if(d==1)continue;
    Set group;group.reserve(hi-lo);
    for(int j=lo;j<hi;j++)group.push_back(a[j].second);
    SetV opts;
    for(int g:frames[f].next){
        for(auto&b:tails(group,g,d-1))insertv(opts,b);
        if(opts[0]==Vect{})break;
    }
    SetV next;
    for(auto&x:z)for(auto&y:opts){
        Vect sum=x;for(int i=0;i<d;i++)sum[i]+=y[i];insertv(next,sum);
    }
    z.swap(next);
 }
 if(d>1)table.emplace(move(key),z);
 return z;
}
int main(){
 Frame root;for(int&x:root)cin>>x;
 for(auto&r:permu)for(int&x:r)cin>>x;
 for(auto&r:V)for(int&x:r)cin>>x;assert(cin);
 map<Frame,int> id;id[root]=0;vector<Frame> q{root};
 for(int i=0;i<(int)q.size();i++){
    Chart c;c.f=q[i];int j=0;
    for(auto&p:permu){
        Frame g=c.f;for(int&x:g)x=p[x];sort(g.begin(),g.end());
        if(!id.count(g)){id[g]=q.size();q.push_back(g);}
        c.next[j++]=id.at(g);
    }
    frames.push_back(c);
 }
 Set s(4320);iota(s.begin(),s.end(),0);
 for(int d=6;d<=9;d++){
    SetV z=tails(s,0,d);
    cerr<<d<<" "<<table.size()<<" "<<z.size()<<"\n";
    sort(z.begin(),z.end());
    int maxlast=0;
    for(auto&v:z){cout<<d;for(int i=d-1;i>=0;i--)cout<<" "<<v[i];cout<<"\n";maxlast=max(maxlast,int(v[0]));}
    if(!maxlast)break;
 }
}
