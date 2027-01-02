#include "cut.h"
ofstream report;
Row counts;
void printTree(S s,H h,int f,int b,int t){
 if(s.none()){cout<<"null";return;}
 I v=paid(s,h,f,b,t);assert(v<BIG);
 int x=0;
 if(h.count()==16&&label[f]>=0&&v==bias[label[f]]){
   counts[label[f]]++;cout<<"null";return;
 }
 if(s.count()>1||h.count()<4)x=pay.at(indexKey(s,h,f,t,b)).a;
 else{
   for(int y:chart[f].v)if(!h[y]&&(s&hits[y]).any()){x=y;break;}
   if(!x)for(int j=0;j<8;j++)if(W+paid(s,h,chart[f].to[j],b-1,t-1)==v){x=-1-j;break;}
 }
 assert(x);
 cout<<"["<<x<<",";
 if(x>0){
    S p=s&hits[x];printTree(s^p,h,f,b-1,t);cout<<",";printTree(p,grow(h,x),f,b,t);
 }else{
    counts[N]+=s.count();printTree(s,h,chart[f].to[-x-1],b-1,t-1);
 }
 cout<<"]";
}
vector<int> cover(S s,S goal,int j,int budget){
 if(s==goal)return {};
 if(!budget)return {-1};
 int n=0,x=0;
 for(int y:chart[j].v)if((hits[y]&goal).none()){
    int k=(s&hits[y]).count();if(k>n)n=k,x=y;
 }
 assert(x);
 vector<int> ys=cover(s&~hits[x],goal,j,budget-1);ys.insert(ys.begin(),x);
 return ys;
}
struct Step{int x,f,b,t;S s;};
map<pair<int,int>,vector<int>> selected;
bool realize(vector<int> path,S goal,int left,I expected){
 vector<Step> trace;S s=full;I t=0;int b=left;
 for(int i=0;i+1<(int)path.size();i++){
    int j=path[i];S next=s;
    for(int y:chart[j].v)if((goal&hits[y]).none())next&=~hits[y];
    vector<int> probes;
    if(selected.empty()||path[0]==0)probes=cover(s,next,j,b);
    else probes=selected.at({path[0],i});
    for(int x:probes){
       if(x<0)return false;
       assert(chart[j].reach[0][x]&&(s&hits[x]).any());
       S p=s&hits[x];trace.push_back({x,j,b,6-i,p});
       I y=paid(p,grow(zero,x),j,b,6-i);if(y>=BIG)return false;
       t+=y;s^=p;b--;
    }
    assert(s==next);
    int a=0;while(a<8&&chart[j].to[a]!=path[i+1])a++;
    assert(a<8);trace.push_back({-1-a,j,b,6-i,s});t+=W*s.count();b--;
 }
 assert(s==goal);
 I z=paid(s,zero,path.back(),b,7-int(path.size()));
 if(z>=BIG)return false;
 t+=z;
 if(expected<BIG&&t!=expected){cerr<<"not tight "<<path[0]<<" remaining "<<b<<endl;return false;}
 counts.assign(N+1,0);
 for(auto step:trace){
    cout<<"["<<step.x<<",";if(step.x<0)counts[N]+=step.s.count();
 }
 printTree(s,zero,path.back(),b,7-int(path.size()));
 reverse(trace.begin(),trace.end());
 for(auto step:trace){
    if(step.x>0){cout<<",";printTree(step.s,grow(zero,step.x),step.f,step.b,step.t);}
    cout<<"]";
 }
 I price=counts[N]*W;for(int i=0;i<N;i++)price+=counts[i]*bias[i];
 assert(price==t&&accumulate(counts.begin(),counts.end()-1,0)==270);return true;
}
void header(int f){
 int r=f?roots[label[f]]:0;cout<<f<<" "<<r<<" ";for(int x:lift[f])cout<<x;cout<<" ";
 for(int x:chart[f].v)cout<<x<<" ";
}
void cold(){
 for(int a:chart[0].to)for(int b:chart[a].to)for(int c:chart[b].to)for(int d:chart[c].to){
    S rest=~(vis[0]|vis[a]|vis[b]|vis[c]);if((rest&~vis[d]).any())continue;
    if(realize({0,a,b,c,d},rest,21,BIG))return;
 }
 abort();
}
int main(int argc,char**argv){
 start("possible.ids",argv[1]);string path=argv[2];report.open(path+".choices");
 if(argc>3){
    ifstream inp(argv[3]);int f,j,n;
    while(inp>>f>>j>>n)for(int i=0,x;i<n;i++){inp>>x;selected[{f,j}].push_back(x);}
    assert(selected.size()==3*N);
 }
 vector<Row> rows;int changed=0;
 for(int f:roots){
    auto opts=candidates(f,false);Option o;
    I v=choose(f,o,false);
    if(v!=opts.front().estimate)v=choose(f,o,true);
    if(v>=BIG){cerr<<"unresolved "<<f<<endl;abort();}
    auto [a,b,c,d]=o.path;
    report<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<o.k<<" "<<o.s.count()<<" "<<v-opts.front().estimate<<" "<<v-o.estimate<<endl;
    header(f);
    if(!realize({a,b,c,d},o.s,20,v)){cerr<<"fail "<<f<<endl;abort();}
    cout<<endl;rows.push_back(counts);
#ifdef CERT
    assert((v-bias[label[f]]*270)==rate);
#else
    if(abs(v-270*(rate+bias[label[f]]))>1000)changed++;
#endif
 }
 for(int f=1;f<12096;f++)if(label[f]>=0&&roots[label[f]]!=f){header(f);cout<<"\n";}
 header(0);cold();cout<<endl;
 cerr<<"free tables "<<prices.size()<<" paid "<<pay.size()<<" viability "<<vm.size()<<" lower calls "<<lowercalls<<" changed "<<changed<<endl;
 val.resize(N+1);
 Q g=solve(rows);cerr<<"gain "<<setprecision(16)<<g.get_d()<<endl;
 ofstream out(path+".cost");out<<g<<" "<<unit<<" ";
 Z coldPrice=unit*counts[N];
 for(int i=0;i<N;i++)coldPrice+=val[i+1]*counts[i];
 out<<coldPrice<<"\n";
 for(int f:roots)out<<f<<" "<<val[label[f]+1]<<"\n";
}
