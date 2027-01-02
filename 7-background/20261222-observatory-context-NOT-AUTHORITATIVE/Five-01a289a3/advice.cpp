#define main previous
#include "choice.cpp"
#undef main
int main(){
 vector<vector<pair<int,int>>>C(180);ifstream f("edges.bin",ios::binary);Edge e;int n=0;
 while(f.read((char*)&e,sizeof e)){C[e.c].emplace_back(e.i,e.j);n++;}
 assert(n==12171776);
 for(auto&v:C){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 auto add=[&](DS&q,int a){for(auto [i,j]:C[a])if(!q.join(i,j))return false;return true;};
 vector<vector<int>> adj(180);DS r;int bad=0,edges=0;
 for(int i=0;i<180;i++){
  DS q;assert(add(q,i));
  for(int j=0;j<i;j++){DS t=q;if(!add(t,j)){edges++;bad+=!r.join(i,j);adj[i].push_back(j);adj[j].push_back(i);}}
 }
 cout<<"incompatible panel pairs "<<edges<<" parity conflicts "<<bad<<endl;
 vector<int> color;DS group[2];int issues=0;
 for(int i=0;i<180;i++){r.get(i);color.push_back(r.p[i]);issues+=!add(group[color.back()],i);}
 cout<<"2 groups failed additions "<<issues<<endl;
 for(auto v:color)cout<<v;cout<<endl;
 ofstream o("incompatible.txt");for(int i=0;i<180;i++)for(int j:adj[i])if(i<j)o<<i<<" "<<j<<"\n";
 if(!issues){
  ofstream u("advice.txt");for(auto v:color)u<<v;u<<endl;
  for(auto&g:group){for(int i=0;i<82944;i++){g.get(i);u<<g.p[i];}u<<endl;}
 }
 return 0;
}
