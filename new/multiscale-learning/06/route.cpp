// Deterministic two-layer orthogonal router. Congested grid sites accrue history cost.
#include <algorithm>
#include <iostream>
#include <queue>
#include <set>
#include <string>
#include <vector>
using namespace std;
struct Net {string name;vector<int> p; set<int> tree; vector<pair<int,int>> seg;};
int W,H,N,S;
int main(){
 cin>>W>>H>>N; ++W;++H;S=W*H;
 vector<int>pad(S,-1),noVia(S),used(2*S),hist(2*S);
 vector<Net> ns(N);
 for(int y=0;y<H;y++)for(int x=0;x<W;x++)
   if(min(x,W-1-x)<2||min(y,H-1-y)<2||
   ((min(x,W-1-x)-4)*(min(x,W-1-x)-4)+(min(y,H-1-y)-4)*(min(y,H-1-y)-4)<=9))pad[x+W*y]=-2;
 for(int i=0;i<N;i++){
  int n,x,y;cin>>ns[i].name>>n;
  while(n--){cin>>x>>y; int p=x+y*W;if(pad[p]!=-1)return 2;
   ns[i].p.push_back(p);pad[p]=i;
   for(int j:{0,-1,1,W,-W})noVia[p+j]=1;
  }
 }
 for(int iter=0;iter<90;iter++){
  for(int i=0;i<N;i++){
   auto& n=ns[i];
   if(iter && none_of(n.tree.begin(),n.tree.end(),[&](int a){return used[a]>1;}))continue;
   for(int a:n.tree)used[a]--;
   n.tree.clear();n.seg.clear();
   n.tree.insert(n.p[0]);n.tree.insert(n.p[0]+S);
   set<int> targets(n.p.begin()+1,n.p.end());
   while(!targets.empty()){
    vector<int>d(2*S,100000000),pred(2*S,-1);
    priority_queue<pair<int,int>> pq;
    for(int a:n.tree){d[a]=0;pq.push({0,a});}
    int goal=-1;
    while(!pq.empty()){
     auto [w,a]=pq.top();pq.pop();if(-w!=d[a])continue;
     if(targets.count(a%S)){goal=a;break;}
     for(int delta:{1,-1,W,-W,(a>=S?-S:S)}){
      bool via=abs(delta)==S;
      if(via&&noVia[a%S])continue;
      int b=a+delta;
      if(pad[b%S]!=-1&&pad[b%S]!=i)continue;
      int cost=(via?155:10)+hist[b]+used[b]*(60+iter*50);
      if(!via&&pred[a]!=-1&&a-pred[a]!=delta)cost+=9;
      if(!via && ((abs(delta)==1)==(a<S)))cost+=2;
      if(d[b]>d[a]+cost){d[b]=d[a]+cost;pred[b]=a;pq.push({-d[b],b});}
     }
    }
    if(goal<0)return 3;
    targets.erase(goal%S);n.tree.insert(goal%S);n.tree.insert(goal%S+S);
    for(int a=goal;pred[a]!=-1;){
     int b=pred[a],dd=b-a;
     n.tree.insert(a);
     while(pred[b]!=-1 && pred[b]-b==dd){n.tree.insert(b);b=pred[b];}
     n.seg.push_back({a,b});a=b;
    }
   }
   for(int a:n.tree)used[a]++;
  }
  int clashes=0;
  for(int a=0;a<2*S;a++)if(used[a]>1){clashes++;hist[a]+=80*(used[a]-1);}
  cerr<<iter<<" : "<<clashes<<"\n";
  if(!clashes){
   for(auto& n:ns)for(auto [a,b]:n.seg)
    cout<<n.name<<" "<<a%W<<" "<<a%S/W<<" "<<a/S<<" "<<b%W<<" "<<b%S/W<<" "<<b/S<<"\n";
   return 0;
  }
 }
 return 4;
}
