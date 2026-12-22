// Independent pass through all 2^26 menus. Compact table lookups are compared to
// upward closure of minimal failures and downward closure of maximal successes.
#include <iostream>
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
bool tetra(unsigned m){
    auto has=[m](int i){return (m>>(i-1))&1;};
    if(!(has(10)&&has(11)&&has(13)&&has(15)&&has(16)&&has(17)&&has(19)&&has(25)))return false;
    bool A=has(1)||has(7)||has(24),B=has(2)||has(22),C=has(3),D=has(4),
        E=has(5)||has(20)||has(21),F=has(6)||has(18),G=has(8),H=has(9),I=has(23),J=has(26);
    bool red=(D&&J)||(F&&I), blue=(D&&F)||(I&&J),gold=(D&&I)||(F&&J);
    return (B&&E)||(C&&G)||(A&&G&&(H||gold))||
        (A&&B&&(red||(H&&blue)))||(((B&&C)||(E&&G))&&(blue||(H&&red)));
}
int main(){
    array<unsigned,26> masks;
    for(auto& x:masks)cin>>x;
    array<unsigned,20> maximal;
    for(auto& x:maximal)cin>>x;
    array<unsigned,85> minimal;
    for(auto& x:minimal)cin>>x;
    array<unsigned,101> classes;
    for(auto& x:classes)cin>>x;
    assert(cin && is_sorted(classes.begin(),classes.end()));
    constexpr unsigned N=1u<<26;
    array<int,4096> id;id.fill(-1);
    for(int i=0;i<101;i++)id[classes[i]]=i;
    unsigned halves[2][8192];
    for(int j=0;j<2;j++){
        halves[j][0]=(1<<20)-1;
        for(unsigned m=1;m<8192;m++)halves[j][m]=halves[j][m&(m-1)]&masks[13*j+__builtin_ctz(m)];
    }
    // Two bits per menu. Propagate lower and upper witnesses in opposite directions.
    vector<uint8_t> status(N);
    for(auto m:maximal)status[m]|=1;
    for(auto m:minimal)status[m]|=2;
    for(unsigned b=1;b<N;b*=2)
      for(unsigned i=0;i<N;i+=2*b)for(unsigned j=i;j<i+b;j++){
          status[j]|=status[j+b]&1; status[j+b]|=status[j]&2;
      }
    array<unsigned,25856> states={};
    array<unsigned,27> costly={};
    unsigned high=0;
    for(unsigned m=0;m<N;m++){
        unsigned b=halves[0][m&8191]&halves[1][m>>13];
        assert(status[m]==(b?1:2)); assert(tetra(m)==(b==0));
        int top=id[b>>8];assert(top>=0);
        states[top*256+(b&255)]++;
        if(!b){high++;costly[__builtin_popcount(m)]++;}
    }
    assert(high==219012 && *min_element(states.begin(),states.end())>0);
    cout<<N<<" menus. "<<(N-high)<<" at dimension 8. "<<high<<" at dimension 16. All "<<states.size()<<" records attained.\n";
    cout<<"All menus agree with both monotone closures and the tetrahedron formula.\n";
    for(int i=0;i<=26;i++)if(costly[i])cout<<i<<" "<<costly[i]<<"\n";
}
