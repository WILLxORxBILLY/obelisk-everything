#include <cassert>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <set>
using namespace std;
int main(){
 ifstream f("edges.bin",ios::binary),u("hint.txt");int h[180],e[4],n=0;
 for(auto&v:h)u>>v;
 vector<string> s;string t;while(u>>t){assert(t.size()==82944);s.push_back(t);}
 set<pair<int,int>> G;
 while(f.read((char*)e,sizeof e)){auto &x=s.at(h[e[1]]);assert(x[e[2]]!=x[e[3]]);G.emplace(e[2],e[3]);n++;}
 assert(n==12171776&&G.size()==429952);
 cout<<s.size()<<" codes cover "<<n<<" panel collisions, "<<G.size()<<" distinct pairs"<<endl;
}
