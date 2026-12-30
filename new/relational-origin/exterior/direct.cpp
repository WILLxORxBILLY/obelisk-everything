// Independent rank-four audit. No subspace inversion or probabilistic hashes.
// A record is checked by exact inverse, with no supplied duration to either inverse.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <algorithm>
#include <vector>
using I=std::int64_t;
using Row=std::array<I,15>;
using Key=std::uint32_t;
using Bank=std::array<Row,16>;
Bank D,S;
std::vector<int> acts[16];
int B(int i,int j){
    return ((i&1)*((j>>1)&1)+((i>>1)&1)*(j&1)+
            ((i>>2)&1)*((j>>3)&1)+((i>>3)&1)*((j>>2)&1))&1;
}
Row step(Row h,const Bank& K,int a,int direction=1){
    I pivot=h[a-1];
    for(int i=0;i<15;i++)h[i]+=direction*pivot*K[a][i];
    return h;
}
std::pair<int,Key> decode(Row h,bool strict) {
    Key code=0;int k=0;
    while(true){
        auto p=std::min_element(h.begin(),h.end());
        int i=int(p-h.begin())+1;
        if(strict?(*p==-2):(*p==0)){
            assert(h==(strict?S:D)[i]);
            return {i,code};
        }
        assert((strict?*p<0:*p>0)&&k<8);
        code|=Key(i)<<(4*k++);
        h=strict?step(h,S,i):step(h,D,i,-1);
    }
}
std::uint64_t visited,counted[16];
std::map<int,std::vector<Key>> bins,original;
void search(int depth,int x,unsigned possible,Key word,Key stack,const Row& d,const Row& s){
    if(depth==8){
        ++visited;
        // Mask of translations z such that starting at 1 XOR z also works.
        if(possible!=1)return;
        ++counted[x];
        if(x!=1 && x!=2 && x!=4)return;
        auto r=decode(d,false),t=decode(s,true);
        assert(r.first==1 && t.first==1 && r.second==word && t.second==stack);
        Row reduced=S[1];
        for(int q=28;q>=0;q-=4)if(int a=(stack>>q)&15)reduced=step(reduced,S,a);
        assert(reduced==s);
        for(int i=1;i<=15;i++)assert((d[i-1]&1)==B(i,x) && (s[i-1]&1)==B(i,x));
        bins[x].push_back(stack);
        original[x].push_back(word);
        return;
    }
    for(int a:acts[x]){
        unsigned mask=0;
        for(int z=0;z<16;z++)if(B(a,z)==0)mask|=1u<<z;
        auto next=(stack&15u)==Key(a)?(stack>>4):((stack<<4)|a);
        search(depth+1,x^a,possible&mask,(word<<4)|a,next,step(d,D,a),step(s,S,a));
    }
}
struct Profile {
    std::array<std::uint32_t,18> planes{};
    Key word;
    bool operator<(const Profile& rhs) const {
        return planes!=rhs.planes ? planes<rhs.planes : word<rhs.word;
    }
};
void precision(int x,const std::vector<Key>& words){
    std::vector<Profile> r(words.size());
    for(std::size_t i=0;i<words.size();i++){
        Key w=r[i].word=words[i];
        Row column=D[1],row=D[1];
        for(int j=28;j>=0;j-=4){
            int a=(w>>j)&15;
            column=step(column,D,a);
            row=step(row,D,a,-1);
        }
        // For every fixed endpoint the low bit of every link is already given.
        // Planes hold successive bits from bit 1 to bit 18 inclusive.
        for(int j=0;j<15;j++){
            assert((column[j]&1)==(row[j]&1));
            for(int k=1;k<=18;k++){
                r[i].planes[k-1]|=((std::uint64_t(column[j])>>k)&1u)<<j;
                r[i].planes[k-1]|=((std::uint64_t(row[j])>>k)&1u)<<(j+15);
            }
        }
    }
    for(auto mode:{"joint","in"}){
        if(mode[0]=='i')for(auto& u:r)for(auto& k:u.planes)k&=32767;
        std::sort(r.begin(),r.end());
        std::size_t first[20]{};
        int needed=1;
        Key left=0,right=0;
        for(std::size_t i=1;i<r.size();i++){
            int j=0;
            while(j<18 && r[i-1].planes[j]==r[i].planes[j])j++;
            assert(j<18);
            first[j+2]++;
            if(j+2>needed){
                needed=j+2;left=r[i-1].word;right=r[i].word;
            }
        }
        // At ten joint bits the positive fibre has only double collisions.
        if(x==2 && mode[0]=='j'){
            unsigned pairs=0;
            for(std::size_t j=1;j<r.size();j++){
                const auto& a=r[j].planes;
                if(std::equal(a.begin(),a.begin()+9,r[j-1].planes.begin())){
                    assert(j==1 || !std::equal(a.begin(),a.begin()+9,r[j-2].planes.begin()));
                    pairs++;
                }
            }
            assert(pairs==3);
        }
        std::size_t distinct=1;
        for(int b=1;b<=needed;b++){
            distinct+=first[b];
            std::cout<<"mod "<<x<<" "<<mode<<" "<<b<<" "<<distinct<<"\n";
        }
        assert(distinct==words.size());
        std::cout<<"witness "<<x<<" "<<mode<<" "<<needed-1<<" "<<std::hex<<left<<" "<<right<<std::dec<<"\n";
    }
}
int main(){
    for(int a=1;a<=15;a++)for(int b=1;b<=15;b++){
        if(B(a,b))acts[a].push_back(b);
        D[a][b-1]=a==b?0:2+B(a,b);
        S[a][b-1]=a==b?-2:2+B(a,b);
    }
    search(0,1,65535,0,0,D[1],S[1]);
    assert(visited==16777216);
    std::cout<<"paths "<<visited<<"\n";
    for(int i=1;i<=15;i++){
        assert(counted[i]==counted[i==1?1:B(1,i)?2:4]);
        std::cout<<"end "<<i<<" "<<counted[i]<<"\n";
    }
    for(auto& [x,v]:bins){
        assert(v.size()==counted[x]);
        precision(x,original[x]);
        std::sort(v.begin(),v.end());
        std::map<std::size_t,std::size_t> hist;
        for(std::size_t i=0,j=0;i<v.size();i=j){
            for(j=i;j<v.size()&&v[j]==v[i];j++){}
            hist[j-i]++;
        }
        for(auto [m,f]:hist)std::cout<<"class "<<x<<" "<<m<<" "<<f<<"\n";
    }
}
