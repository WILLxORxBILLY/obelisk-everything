// Read installed contacts only. Compare every lap with the original bilinear rule.
#include <array>
#include <vector>
#include <map>
#include <cassert>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <sstream>
using namespace std;
using U=unsigned;
struct Rod {int a,b,t;};
array<vector<Rod>,54> cam;
int row[]={22,41,73,134,97,146,148,104};
int col[]={1,2,64,128,20,73,40,146};
U unpack[256],pack[256],mask_[256];
int main(int argc,char **argv){
    ifstream in(argc>1?argv[1]:"pins.csv");string line;getline(in,line);
    for(int j=0;j<48;j++){
        getline(in,line);replace(line.begin(),line.end(),',',' ');
        istringstream f(line);int id,x,y;Rod r;
        f>>id>>r.a>>r.b>>r.t>>x>>y;assert(f && id==j);
        cam.at(x).push_back(r);cam.at(y).push_back(r);
    }
    for(U x=0;x<256;x++){
        for(int i=0;i<8;i++)if(x>>i&1){unpack[x]^=col[i];mask_[x]^=row[i];}
        pack[unpack[x]]=x;
    }
    for(U x=0;x<256;x++)assert(pack[unpack[x]]==x);
    constexpr U N=1<<24;
    vector<U> next(N),extra(N);
    vector<bool> done(N);
    unsigned long long hits=0;
    int peak=0;
    for(U v=0;v<N;v++){
        U bits=v,hi=0;
        U ref[]={unpack[v&255],unpack[(v>>8)&255],unpack[v>>16]};
        int count=0;
        for(int k=0;k<54;k++){
            U fire=0;
            for(auto r:cam[k])fire|=(((bits>>r.a)&(bits>>r.b)&1)<<r.t);
            hi^=bits&fire;bits^=fire;count+=__builtin_popcount(fire);
            if(k%18==17){
                int i=k/18,j=(i+1)%3;
                if(__builtin_parity(mask_[ref[i]]&ref[j]))ref[j]^=ref[i];
                for(int p=0;p<3;p++)assert(((bits>>(8*p))&255)==pack[ref[p]]);
            }
        }
        hits+=count;peak=max(count,peak);
        next[v]=bits;extra[v]=hi;
    }
    map<pair<int,int>,int> hist;
    map<pair<int,int>,U> sample;
    for(U v=0;v<N;v++)if(!done[v]){
        U t=v,h=0;int n=0;
        do{
            assert(!done[t]);done[t]=true;h^=extra[t];t=next[t];n++;
        }while(t!=v);
        pair<int,int> key={n,h?2*n:n};
        hist[key]+=n;sample.emplace(key,v);
    }
    cout<<"{\n \"triples\": "<<N<<", \"turns\": "<<3*N<<", \"total_hits\": "<<hits<<", \"max_hits\": "<<peak<<",\n \"grade_period,marked_period,starts,seed\": [";
    bool b=false;for(auto [key,n]:hist){
        U x=sample[key];if(b)cout<<",";b=true;
        cout<<"\n  ["<<key.first<<","<<key.second<<","<<n<<",["<<unpack[x&255]<<","<<unpack[x>>8&255]<<","<<unpack[x>>16]<<"]]";
    }
    cout<<"\n ]\n}\n";
}
