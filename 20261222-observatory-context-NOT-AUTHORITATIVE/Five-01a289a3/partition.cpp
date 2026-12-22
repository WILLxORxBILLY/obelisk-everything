#define main previous
#include "choice.cpp"
#undef main
#include <random>
int main(){
 vector<vector<pair<int,int>>>C(180);ifstream f("edges.bin",ios::binary);Edge e;int n=0;
 while(f.read((char*)&e,sizeof e)){C[e.c].emplace_back(e.i,e.j);n++;}
 assert(n==12171776);
 for(auto&v:C){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 vector<int>a(180);iota(a.begin(),a.end(),0);mt19937 rng(205);int best=181;
 for(int t=0;t<70;t++){
 vector<DS> ds;vector<int>z(180);
 for(int k:a){
  bool add=false;
  for(int i=0;i<ds.size();i++){
   DS q=ds[i];bool pass=true;for(auto [x,y]:C[k])if(!q.join(x,y)){pass=false;break;}
   if(pass){ds[i]=move(q);add=true;z[k]=i;break;}
  }
  if(!add){z[k]=ds.size();ds.emplace_back();for(auto [x,y]:C[k])assert(ds.back().join(x,y));}
 }
 if(ds.size()<best){best=ds.size();cout<<t<<" "<<best<<endl;ofstream o("hint.txt");for(int i:z)o<<i<<" ";o<<endl;
 for(auto&d:ds){for(int i=0;i<82944;i++){d.get(i);o<<d.p[i];}o<<endl;}}
 if(best<=3)break;
 shuffle(a.begin(),a.end(),rng);
 }
}
