// Multi-input parity programs with fixed alternating product boundaries.
#include <bits/stdc++.h>
using namespace std;
using Row=vector<int>;
struct Node { Row r; int type; }; // 0 input, 1 helper, 2 output, 3 product
using Net=vector<Node>;
mt19937 rng;
int pick(int n){return rng()%n;}
bool has(const Row&r,int a){return find(r.begin(),r.end(),a)!=r.end();}
void flip(Row&r,int a){
 auto it=find(r.begin(),r.end(),a);
 if(it==r.end())r.push_back(a); else {*it=r.back();r.pop_back();}
}
void add(Row&r,const Row&s){for(int a:s)flip(r,a);}
int price(const Net&g){
 int cost=0;
 for(auto&n:g)if((n.type==1||n.type==2)&&n.r.size())cost+=n.r.size()-1;
 return cost;
}
vector<Row> users(const Net&g){
 vector<Row> us(g.size());
 for(int i=0;i<(int)g.size();++i)for(int a:g[i].r)us[a].push_back(i);
 return us;
}
bool marked(const Net&g,int i,const vector<Row>&us){
 if(g[i].type!=1)return true;
 for(int j:us[i])if(g[j].type==3)return true;
 return false;
}
void drop(Net&g,int i,const Row&us){
 for(int j:us){
  flip(g[j].r,i);add(g[j].r,g[i].r);
 }
 g[i].r.clear();
}
void compact(Net&g){
 Net out;Row id(g.size(),-1);
 for(int i=0;i<(int)g.size();++i)if(g[i].type!=1||g[i].r.size()){
  id[i]=out.size();out.push_back(move(g[i]));
 }
 for(auto&t:out)for(int&j:t.r){j=id[j];assert(j>=0);}
 g.swap(out);
}
void squeeze(Net&g){
 for(;;){
  auto us=users(g); bool changed=false;
  for(int i=0;i<(int)g.size();++i)if(g[i].type==1&&!g[i].r.empty()&&us[i].size()<=1&&!marked(g,i,us)){
   if(us[i].size()&&g[us[i][0]].r.empty())continue;
   if(!us[i].empty()&&!has(g[us[i][0]].r,i))continue;
   drop(g,i,us[i]);changed=true;
  }
  if(!changed)break;
 }
 compact(g);
}
bool reaches(const Net&g,int i,int j){
 if(i==j)return true;
 static int mark[5000],tick=0;tick++;
 Row todo={i};
 while(todo.size()){
  int k=todo.back();todo.pop_back();
  for(int a:g[k].r){if(a==j)return true;if(mark[a]!=tick){todo.push_back(a);mark[a]=tick;}}
 }
 return false;
}
long long examined=0;
int improve(Net&g,bool ties){
 // Add any earlier parity identity with a majority of its terms present.
 int n=g.size();auto us=users(g);
 Row order; for(int i=0;i<n;i++)if(g[i].type==1||g[i].type==2)order.push_back(i);
 shuffle(order.begin(),order.end(),rng);
 int changed=0;
 for(int i:order){
  auto&r=g[i].r;
  if(r.size()<2)continue;
  static int hits[5000];
  Row labels;
  auto hit=[&](int k){if(g[k].type==1&&k!=i){if(!hits[k]++)labels.push_back(k);}};
  for(int a:r){hit(a);for(int j:us[a])hit(j);}
  int best=0,k=-1;
  for(int j:labels){
   int gain=2*hits[j]-1-(int)g[j].r.size();hits[j]=0;
   if(gain<best||(!gain&&(!ties||pick(5))))continue;
   examined++;
   if(!reaches(g,j,i)){best=gain;k=j;}
  }
  if(k>=0){
   // Recount after earlier edits. Update the reverse lists.
   Row q=r;flip(q,k);add(q,g[k].r);
   if(!q.empty()&&q.size()<=r.size()){
    for(int a:r){auto&u=us[a];u.erase(find(u.begin(),u.end(),i));}
    for(int a:q)us[a].push_back(i);
    r.swap(q);changed++;
   }
  }
 }
 return changed;
}
int pairup(Net&g){
 auto us=users(g);
 struct Pair{int a,b,n;};vector<Pair> cand;
 int N=g.size();static int count[5000];
 for(int a=0;a<N;a++){
  Row keys;
  for(int i:us[a])if(g[i].type!=3)
   for(int b:g[i].r)if(b>a){if(!count[b]++)keys.push_back(b);}
  for(int b:keys){if(count[b]>=2)cand.push_back({a,b,count[b]});count[b]=0;}
 }
 shuffle(cand.begin(),cand.end(),rng);
 sort(cand.begin(),cand.end(),[](auto&a,auto&b){return a.n>b.n;});
 int delta=0;
 for(auto [a,b,n]:cand){
  Row use;
  for(int j:us[a])if(g[j].type!=3&&has(g[j].r,a)&&has(g[j].r,b))use.push_back(j);
  if(use.size()<2)continue;
  int id=g.size();g.push_back({{a,b},1});
  for(int j:use){auto&r=g[j].r;flip(r,a);flip(r,b);r.push_back(id);}
  delta+=use.size()-1;
 }
 return delta;
}
void read(Net&g){
 int m;cin>>m;
 for(int i=0;i<15;i++)g.push_back({{},0});
 for(int i=0;i<m;i++){int a,b,t;cin>>t>>a>>b;g.push_back({{a,b},t});}
 for(int i=0;i<64;i++){int a;cin>>a;g.push_back({{a},2});}
}
void save(const Net&g,const char*path){
 ofstream out(path);
 for(auto&[r,t]:g){out<<t;for(int a:r)out<<' '<<a;out<<'\n';}
}
int main(int argc,char**argv){
 rng.seed(atoi(argv[1]));Net g;read(g);squeeze(g);
 int init=price(g),best=init;save(g,argv[3]);
 int rounds=atoi(argv[2]);Net record=g;
 for(int r=0;r<rounds;r++){
  Net w=g;
  if(r){
   auto us=users(w);Row ids;
   for(int j=0;j<(int)g.size();j++)if(!marked(g,j,us)&&us[j].size()<=3)ids.push_back(j);
   shuffle(ids.begin(),ids.end(),rng);
   int left=pick(12);
   for(int i:ids){
    if(!left--)break;
    bool ok=true;for(int j:us[i])if(!has(w[j].r,i))ok=false;
    if(ok&&w[i].r==g[i].r)drop(w,i,us[i]);
   }
  }
  squeeze(w);
  for(int h=0;h<6;h++){
   int step=improve(w,h==0&&r);
   step+=pairup(w);
   squeeze(w);
   if(!step)break;
  }
  int v=price(w);
  if(v<best){best=v;record=w;save(w,argv[3]);cerr<<r<<" "<<v<<"\n";}
  int d=v-price(g);
  if(d<=0||pick(1000)<(int)(1000*exp(-d/0.5)))g=move(w);
  if(price(g)>best+4)g=record;
 }
 cout<<init<<" "<<best<<" "<<examined<<"\n";
 return 0;
}
