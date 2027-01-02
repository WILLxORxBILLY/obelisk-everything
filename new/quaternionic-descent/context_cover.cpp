// Find ALL covers by seven further totally singular contexts of the 135 points.
// Input: complete list of spaces and initial masks from cover.py.
// Missing signs satisfy homogeneous binary equations. A free variable suffices.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=bitset<256>;
vector<Mask> spaces;
vector<int> via[256],chosen;
Mask points,charged,initial;
set<vector<int>> complete;
int nullity[136];
void record(){
    auto key=chosen;
    sort(key.begin(),key.end());
    if(!complete.insert(key).second)return;
    Mask row[256];
    int rank=0;
    auto add=[&](Mask v){
        for(int j=255;j>0;--j)if(v[j]){
            if(row[j].none()){row[j]=v;rank++;return;}
            v^=row[j];
        }
    };
    for(int j=1;j<256;j++)if(initial[j])add(Mask().set(j));
    for(auto i:key)for(int j=1;j<256;j++)if(spaces[i][j])
      for(int k=j+1;k<256;k++)if(spaces[i][k])add(Mask().set(j).set(k).set(j^k));
    assert(rank<=135);
    nullity[135-rank]++;
}
void search(Mask missing,int budget){
    if(missing.none()){record();return;}
    const int need=int(missing.count())-15*(budget-1);
    const int dual=int((missing & charged).count())-6*(budget-1);
    if(!budget || need>15 || dual>6)return;
    // Branch on the most constrained remaining point. A candidate with
    // insufficient new points of either kind cannot complete the cover.
    int count=271;
    int candidates[270],buffer[270];
    for(int j=1;j<256;j++)if(missing[j]){
        int n=0;
        for(int i:via[j]){
            Mask hits=spaces[i]&missing;
            if(int((hits&charged).count())>=dual && int(hits.count())>=need)
                buffer[n++]=i;
            if(n>=count)break;
        }
        if(n==0)return;
        if(n<count){count=n;copy_n(buffer,n,candidates);}
    }
    for(int j=0;j<count;j++){
        int i=candidates[j];chosen.push_back(i);
        search(missing & ~spaces[i],budget-1);
        chosen.pop_back();
    }
}
int main(){
    int n;
    cin>>points>>charged>>initial>>n;
    assert(n==270 && points.count()==135 && charged.count()==36 && initial.count()==67);
    for(int i=0;i<n;i++){
        Mask h;cin>>h;
        assert(cin && h.count()==15 && (h&charged).count()<=6 && (h&~points).none());
        spaces.push_back(h);
        for(int j=1;j<256;j++)if(h[j])via[j].push_back(i);
    }
    search(points & ~initial,7);
    assert(!complete.empty() && !nullity[0] && !nullity[1]);
    cout<<"extension covers "<<complete.size()<<" residual sign dimensions";
    for(int j=0;j<=135;j++)if(nullity[j])cout<<" "<<j<<"x"<<nullity[j];
    cout<<endl;
}
