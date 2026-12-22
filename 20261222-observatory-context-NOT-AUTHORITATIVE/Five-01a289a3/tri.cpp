#include <vector>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <array>
#include <algorithm>
using namespace std;
int main(){
 vector<map<int,set<int>>> G(82944);
 ifstream f("edges.bin",ios::binary);int e[4];
 while(f.read((char*)e,sizeof e))G[e[2]][e[3]].insert(e[1]);
 map<array<int,3>,array<int,3>> tri;
 for(int i=0;i<82944;i++)for(auto &[j,A]:G[i])for(auto &[k,B]:G[j])if(G[i].count(k)){
  auto&C=G[i][k];for(int a:A)for(int b:B)for(int c:C){array<int,3>t{a,b,c};sort(t.begin(),t.end());tri[t]={i,j,k};}
 }
 ofstream o("tri.txt");for(auto&[t,r]:tri)o<<t[0]<<" "<<t[1]<<" "<<t[2]<<" "<<r[0]<<" "<<r[1]<<" "<<r[2]<<"\n";
 cout<<tri.size()<<endl;
}
