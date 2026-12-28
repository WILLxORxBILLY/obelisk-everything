#define main previous
#include "choice.cpp"
#undef main
int a(int i){return 24*((i/576%24)/4)+((i%24)^(i/576%4));}
int main(){
 map<pair<int,int>,vector<int>> labels;
 ifstream f("edges.bin",ios::binary);Edge e;int n=0;
 while(f.read((char*)&e,sizeof e)){int x=a(e.i),y=a(e.j);labels[minmax(x,y)].push_back(e.c);n++;}
 assert(n==12171776);
 ofstream out("zw.txt");
 for(auto&[k,w]:labels){sort(w.begin(),w.end());w.erase(unique(w.begin(),w.end()),w.end());out<<k.first<<" "<<k.second;for(int i:w)out<<" "<<i;out<<endl;}
}
