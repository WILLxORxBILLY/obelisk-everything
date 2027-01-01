// Prove lower bounds on periodic probe schedules, after translating one tap to zero.
#include <array>
#include <iostream>
#include <cstdint>
using U=uint64_t;
using Row=std::array<U,8>;
Row miss[512],good[512];
long long examined;
int best,track[8],solution[8];
bool search(Row rem,int left,int start){
    if(left==1){
        ++examined;
        Row choices;choices.fill(~U(0));
        for(int k=0;k<8;k++)for(U r=rem[k];r;r&=r-1){
            auto &a=good[64*k+__builtin_ctzll(r)];U any=0;
            for(int t=0;t<8;t++)any|=(choices[t]&=a[t]);
            if(!any)return false;
        }
        for(int i=start;i<best;i++)if(choices[i/64]>>(i%64)&1){
            best=i;track[1]=i;for(int k=1;k<8;k++)solution[k]=track[k];return true;
        }
        return false;
    }
    for(int i=start;i+left<=best;i++){
        track[left]=i;
        Row sub;
        for(int t=0;t<8;t++)sub[t]=rem[t]&miss[i][t];
        search(sub,left-1,i+1);
    }
    return false;
}
int main(){
    std::string line;if(!(std::cin>>line)||line.size()!=512)return 1;
    for(int i=0;i<512;i++)for(int j=0;j<512;j++)
        if(line[(i+j)%512]=='1')good[i][j/64]|=U(1)<<(j%64);
        else miss[j][i/64]|=U(1)<<(i%64);
    for(int k=2;k<=7;k++){
        examined=0;best=512;
        search(miss[0],k-1,1);
        std::cout<<" cap "<<k<<" examined "<<examined<<" minimum "<<best<<"\n";
        if(best<512){std::cout<<"0";for(int i=k-1;i>0;i--)std::cout<<" "<<solution[i];std::cout<<"\n";}
    }
}
