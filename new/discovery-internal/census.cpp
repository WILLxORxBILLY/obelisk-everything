#include "../discovery-expend/geometry.h"
S exposed[12096];
int depth3(int f){
    int n=0;
    for(int j:chart[f].to)for(int k:chart[j].to)for(int l:chart[k].to)n+=(exposed[f]|exposed[j]|exposed[k]|exposed[l]).all();
    return n;
}
int main(){
    setup();
    for(int i=0;i<12096;i++)for(int x:chart[i].v)exposed[i]|=hits[x];
    vector<int> dist(12096,100),prev(12096),letter(12096);dist[0]=0;
    map<int,int> dists,good;int tot=0;
    for(int i=0;i<12096;i++){
        for(int a=0;a<8;a++){
            int j=chart[i].to[a];
            if(dist[j]>dist[i]+1){dist[j]=dist[i]+1;prev[j]=i;letter[j]=a;}
        }
        int n=depth3(i);dists[n]++;
        if(n){
            tot++;good[dist[i]]++;
            string w;
            for(int j=i;j;j=prev[j])w+=char(48+letter[j]);reverse(w.begin(),w.end());
            cout<<w<<" "<<i<<" "<<n<<"\n";
        }
    }
    cerr<<"frames "<<tot<<"\n";
    for(auto [i,n]:dists)cerr<<i<<":"<<n<<" ";cerr<<"\n";
    for(auto [i,n]:good)cerr<<i<<":"<<n<<" ";cerr<<"\n";
}
