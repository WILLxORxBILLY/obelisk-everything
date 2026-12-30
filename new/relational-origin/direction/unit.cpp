// Variant of exterior/direct.cpp with a unit positive link.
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
Bank D;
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
// Neither start, word nor length is used to decide a decoding step.
void recover(Row h,Row out,Key expected){
    Key result=0;
    int steps=0;
    for(;;){
        auto pos=std::min_element(h.begin(),h.end());
        int i=int(pos-h.begin());
        if(*pos==0){
            assert(h==D[i+1] && out==h && i==0 && result==expected && steps==8);
            return;
        }
        assert(*pos>0 && steps<8);
        if(std::count(h.begin(),h.end(),*pos)>1){
            assert(*pos==1 && std::count(h.begin(),h.end(),1)==2);
            if(out[i]==-1)i=int(std::find(pos+1,h.end(),1)-h.begin());
            assert(i<15 && out[i]==1);
        }
        result|=Key(i+1)<<(4*steps++);
        h=step(h,D,i+1,-1);
        out=step(out,D,i+1);
    }
}
std::vector<Key> words[16];
std::uint64_t visited,counts[16];
unsigned masks[16];
void visit(int depth,int x,unsigned possible,Key w){
    if(depth==8){
        visited++;
        if(possible==1){
            counts[x]++;
            if(x==1 || x==2 || x==4)words[x].push_back(w);
        }
        return;
    }
    for(int a:acts[x])visit(depth+1,x^a,possible&masks[a],(w<<4)|a);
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
        recover(column,row,w);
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
    for(int a=1;a<=15;a++){
        for(int z=0;z<16;z++)if(!B(a,z))masks[a]|=1u<<z;
        for(int b=1;b<=15;b++){
            if(B(a,b))acts[a].push_back(b);
            D[a][b-1]=a==b?0:2-B(a,b);
        }
    }
    visit(0,1,65535,0);
    assert(visited==16777216);
    std::cout<<"paths "<<visited<<"\n";
    for(int i=1;i<=15;i++)assert(counts[i]==(i==1?991872:B(i,1)?1053864:1075200));
    for(int x:{1,2,4})precision(x,words[x]);
}
