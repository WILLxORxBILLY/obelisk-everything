// Build edges directly from the original comparison rows. No chart or panel tables.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using R=array<int,10>;
using Bits=bitset<4050>;
struct Node{int edge[8];Bits can[3];};
vector<Node> graph;
map<R,int> ids;
int rows[8];
Bits cuts[256];
vector<U> answers[8];
long long prunes[8][3],nodes[8];
int target;
void search(int v,int n,Bits remaining,U path,int lane){
    ++nodes[lane];
    auto &z=graph[v];
    int k=target-n;
    remaining&=~z.can[0];
    if(!k){
        if(remaining.none())answers[lane].push_back(path);else prunes[lane][0]++;
        return;
    }
    if(k<=2&&(remaining&~z.can[k]).any()){prunes[lane][k]++;return;}
    for(int i=0;i<8;i++)if(z.edge[i]!=v)search(z.edge[i],n+1,remaining,(path<<3)|i,lane);
}
int main(int argc,char **argv){
    R root;for(int &b:rows)cin>>b;
    for(int &x:root)cin>>x;
    for(int k=0;k<4050;k++)for(int j=0;j<8;j++){int v;cin>>v;cuts[v].set(k);}
    assert(cin);
    sort(root.begin(),root.end());ids[root]=0;
    vector<R> q{root};
    for(size_t i=0;i<q.size();i++){
        Node a{};
        for(int v:q[i])a.can[0]|=cuts[v];
        for(int j=0;j<8;j++){
            R t=q[i];for(int&x:t)x^=(__builtin_parity(x&rows[j])<<j);
            sort(t.begin(),t.end());
            if(!ids.count(t)){ids[t]=q.size();q.push_back(t);}
            a.edge[j]=ids.at(t);
        }
        graph.push_back(a);
    }
    assert(q.size()==12096);
    for(int k=1;k<=2;k++)for(auto&z:graph){
        z.can[k]=z.can[k-1];
        for(int v:z.edge)z.can[k]|=graph[v].can[k-1];
    }
    target=atoi(argv[1]);
    #pragma omp parallel for schedule(dynamic,1)
    for(int a=0;a<8;a++)if(graph[0].edge[a])search(graph[0].edge[a],1,~graph[0].can[0],a,a);
    long long n=0,h=0,p[3]={};
    for(int a=0;a<8;a++){
        n+=nodes[a];h+=answers[a].size();
        for(int j=0;j<3;j++)p[j]+=prunes[a][j];
        for(U w:answers[a])cout<<oct<<w<<dec<<"\n";
    }
    cerr<<target<<" "<<n<<" "<<h<<" "<<p[0]<<" "<<p[1]<<" "<<p[2]<<endl;
}
