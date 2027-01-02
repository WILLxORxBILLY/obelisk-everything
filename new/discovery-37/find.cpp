// Input only extensional answer differences, no coordinates or upper witness.
#include <array>
#include <cassert>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
struct entry {int index,mask;};
int main(){
    int n,m; cin>>n>>m;
    vector<vector<entry>> row(n),col(m);
    vector<vector<int>> raw(n,vector<int>(m));
    for(int j=0;j<m;++j)for(int i=0;i<n;++i){
        int d;cin>>d;raw[i][j]=d;
        if(d){row[i].push_back({j,d});col[j].push_back({i,d});}
    }
    assert(cin);
    mt19937 draw(0);
    long long inspections=0,local=0;
    int best=m+1;
    for(int trial=1;trial<=200000;trial++){
        vector<int> remaining(n,65535-1),panel,scores(m),ties;
        for(int j=0;j<m;j++)scores[j]=col[j].size();
        for(;;){
            int top=0;ties.clear();
            for(int j=0;j<m;j++){
                if(scores[j]>top){top=scores[j];ties.clear();}
                if(scores[j]==top)ties.push_back(j);
            }
            inspections+=m;
            if(!top)break;
            int x=ties[draw()%ties.size()];
            panel.push_back(x);
            for(auto [i,d]:col[x]){
                int before=remaining[i],after=before&~d;
                if(after==before)continue;
                for(auto [j,b]:row[i]){
                    local++;
                    if((before&b)&&!(after&b))scores[j]--;
                }
                remaining[i]=after;
            }
        }
        for(int v:remaining)assert(!v);
        // Reverse deletion tests. Rebuild only affected fibres.
        for(int k=int(panel.size())-1;k>=0;k--){
            int a=panel[k];
            bool needed=false;
            for(auto [i,d]:col[a]){
                int r=65534;
                for(int b:panel)if(a!=b){
                    // Read the original difference masks on this fibre.
                    r&=~raw[i][b];
                }
                if(r){needed=true;break;}
            }
            if(!needed)panel.erase(panel.begin()+k);
        }
        if(int(panel.size())<best){
            best=panel.size();
            cerr<<"trial "<<trial<<" size "<<best<<" score scans "<<inspections<<" updates tested "<<local<<endl;
        }
        if(best<=38){
            for(int a:panel)cout<<a<<" ";
            cout<<endl;return 0;
        }
    }
    return 1;
}
