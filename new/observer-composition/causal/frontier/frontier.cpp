// Every transition checks its own invertible change of coordinates.
#ifdef NDEBUG
#error Assertions are essential for this checker
#endif
#include <algorithm>
#include <array>
#include <bit>
#include <bitset>
#include <cassert>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Bits=bitset<13888>;
using Path=vector<int>;
struct Plane {int x,y,z;};
vector<Plane> planes;
int id[64][64],wedge[64][64];
vector<int> laws;
Bits ortho[64][64],iso[651][64];
struct Stats {int empty=0,forced=0,matched=0,open=0,residual=0,block=0,large=0;};
int quadratic(int v){
    int k=0,b=0;
    for(int x=1;x<64;x*=2)for(int y=x*2;y<64;y*=2,k++)
        if((v&x)&&(v&y))b|=1<<k;
    return b;
}
int B(int h,int x,int y){return popcount(unsigned(h&wedge[x][y]))&1;}
void build(){
    for(int x=1;x<64;x++)for(int y=1;y<64;y++){
        wedge[x][y]=quadratic(x)^quadratic(y)^quadratic(x^y);
        if(x<y&&y<(x^y)){
            auto z=x^y;
            id[x][y]=id[y][x]=id[x][z]=id[z][x]=id[y][z]=id[z][y]=planes.size();
            planes.push_back({x,y,z});
        }
    }
    assert(planes.size()==651);
    for(int h=0;h<(1<<15);h++){
        bool nd=true;
        for(int x=1;x<64;x++){
            int any=0;
            for(int y=1;y<64;y*=2)any|=B(h,x,y);
            if(!any){nd=false;break;}
        }
        if(nd)laws.push_back(h);
    }
    assert(laws.size()==13888);
    for(unsigned i=0;i<laws.size();i++)
        for(int x=1;x<64;x++)for(int y=1;y<64;y++)if(!B(laws[i],x,y))ortho[x][y].set(i);
    for(int i=0;i<651;i++)
        for(int t=1;t<64;t++)iso[i][t]=ortho[t][planes[i].x]&ortho[t][planes[i].y];
}
Bits prior(const Path& C){
    Bits S;S.set();
    for(int i:C)S&=ortho[planes[i].x][planes[i].y];
    return S;
}
bool together(const Path& C,int j,const Bits& T){
    // Only the new plane can complete a jointly isotropic pair.
    auto [a,b,c]=planes[j];
    for(int i:C){
        auto [x,y,z]=planes[i];
        if((a==x||a==y||a==z||b==x||b==y||b==z||c==x||c==y||c==z)
           && (T&iso[i][a]&iso[i][b]).any())return true;
    }
    return false;
}
bool block(const Path& C,int t,const Bits& T){
    vector<int> U{0};
    auto add=[&](int a){
        if(find(U.begin(),U.end(),a)==U.end())
            for(int k=0,n=U.size();k<n;k++)U.push_back(U[k]^a);
    };
    add(t);
    for(int i:C){add(planes[i].x);add(planes[i].y);}
    if(U.size()!=16)return false;
    for(unsigned i=0;i<laws.size();i++)if(T[i]){
        bool good=true;
        for(int x:U)if(x && none_of(U.begin(),U.end(),[&](int y){return B(laws[i],x,y);}))good=false;
        if(good)return true;
    }
    return false;
}
void roles(const Path& C,const Bits& T,Stats& p){
    for(int t=1;t<64;t++){
        if(any_of(C.begin(),C.end(),[&](int i){return (T&iso[i][t]).any();})){
            p.residual++;continue;
        }
        if(C.size()>=4 && block(C,t,T)){p.block++;continue;}
        if(C.size()==7 && T.count()>32){p.large++;continue;}
        cerr<<"Uncovered role at "<<t<<endl;
        assert(false);
    }
}
Path image(const Path& H,ifstream& input){
    unsigned char columns[6];
    assert(input.read(reinterpret_cast<char*>(columns),sizeof(columns)));
    int map[64]={};bitset<64> seen;seen.set(0);
    for(int i=1;i<64;i++){
        map[i]=map[i&(i-1)]^columns[countr_zero(unsigned(i))];
        assert(map[i]<64 && !seen[map[i]]);
        seen.set(map[i]);
    }
    assert(seen.all());
    Path R;
    for(int j:H)R.push_back(id[map[planes[j].x]][map[planes[j].y]]);
    sort(R.begin(),R.end());
    return R;
}
int main(int argc,char**argv){
    ifstream input(argc>1?argv[1]:"moves.bin",ios::binary);
    assert(input);build();
    set<Path> before{Path{}};
    cout<<"depth parents empty forced common open images role_with_plane role_with_block large"<<endl;
    for(int depth=1;depth<=7;depth++){
        set<Path> after;
        Stats p;
        for(auto& C:before){
            auto S=prior(C);
            assert(S.any());
            for(int j=0;j<651;j++){
                auto T=S&ortho[planes[j].x][planes[j].y];
                if(T.none()){p.empty++;continue;}
                if(T==S){p.forced++;continue;}
                if(together(C,j,T)){p.matched++;continue;}
                Path H=C;H.push_back(j);p.open++;
                if(depth==7)roles(H,T,p);
                else after.insert(image(H,input));
            }
        }
        for(auto& H:after)roles(H,prior(H),p);
        assert(p.empty+p.forced+p.matched+p.open==int(before.size())*651);
        assert(p.residual+p.block+p.large==63*(depth==7?p.open:int(after.size())));
        cout<<depth<<" "<<before.size()<<" "<<p.empty<<" "<<p.forced<<" "<<p.matched
            <<" "<<p.open<<" "<<after.size()<<" "<<p.residual<<" "<<p.block<<" "<<p.large<<endl;
        before=after;
    }
    assert(input.tellg()==120372 && input.peek()==EOF);
    cout<<"All polar prefixes and all first role addresses covered."<<endl;
}
