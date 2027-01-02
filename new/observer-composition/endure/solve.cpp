// Enumerate alternating pullbacks compatible with grade equalities along a word.
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <vector>
#include <sstream>
#include <string>
using namespace std;
using Mask=uint32_t;
const int M[]={22,41,73,134,97,146,148,104};
const int U[]={14,13,11,7,16,32,64,128};
Mask wedge[256][256];
int B(int x,int y){
    int w=0;
    for(int i=0;i<8;i++)if((x>>i)&1) w^=M[i];
    return __builtin_parity(w&y);
}
struct Equations{
    Mask row[28]={};
    int rank=0;
    bool add(Mask m,bool v){
        while(m){
            int i=31-__builtin_clz(m);
            if(!row[i]){
                row[i]=m|(Mask(v)<<28); ++rank; return true;
            }
            m^=row[i]&((1u<<28)-1); v^=row[i]>>28;
        }
        return !v;
    }
    bool vanishes(int x){
        if(!x)return true;
        for(int i=1;i<=128;i*=2)if(!add(wedge[x][i],0))return false;
        return true;
    }
    Mask solution()const{
        Mask n=0;
        for(int i=0;i<28;i++)if(__builtin_parity(row[i]&n)!=(int)(row[i]>>28))n|=1u<<i;
        return n;
    }
};
struct Contact{int a,b,old;};
vector<Contact> events;
int pos[8],coef[1000];
bool valid;
Mask wanted;
uint64_t nodes,leaves;
bool verify=false;
void visit(int k,const Equations &F){
    if(!valid)return;
    ++nodes;
    if(k==(int)events.size()){
        Mask q=F.solution();
        ++leaves;
        if(verify)cout<<"leaf rank "<<F.rank<<" first solution "<<q<<"\n";
        if(F.rank<28||(q!=0&&q!=wanted))valid=false;
        return;
    }
    auto [i,j,t]=events[k];
    int a=coef[pos[i]],b=coef[pos[j]],prior=pos[j];
    for(int e=0;e<=1;e++){
        Equations H=F;
        if(!H.add(wedge[a][b],e))continue;
        int v=b^(a*e);
        if(t>=0&&!H.vanishes(v^coef[t]))continue;
        pos[j]=8+k; coef[8+k]=v;
        visit(k+1,H);
        pos[j]=prior;
    }
}
int main(int argc,char**argv){
    verify=argc>1&&string(argv[1])=="verify";
    for(int a=0;a<256;a++)for(int b=0;b<256;b++){
        int n=0;
        for(int i=0;i<8;i++)for(int j=i+1;j<8;j++,n++)
            wedge[a][b]|=Mask(((a>>i&b>>j)^(a>>j&b>>i))&1)<<n;
    }
    string line;
    while(getline(cin,line)){
        istringstream in(line); char bank;
        if(!(in>>bank))continue;
        assert(bank=='E'||bank=='U');
        int g[8],seen[256];fill(seen,seen+256,-1);
        events.clear(); wanted=0;
        for(int i=0;i<8;i++){
            g[i]=bank=='E'?(1<<i):U[i];
            pos[i]=i;coef[i]=1<<i;seen[g[i]]=i;
            for(int j=0;j<i;j++)if(B(g[i],g[j]))wanted|=wedge[1<<i][1<<j];
        }
        string z;
        while(in>>z){
            assert(z.size()==2&&z[0]>='0'&&z[0]<='7'&&z[1]>='0'&&z[1]<='7');
            int i=z[0]-'0',j=z[1]-'0';
            if(!B(g[i],g[j])){events.push_back({i,j,seen[g[j]]});continue;}
            g[j]^=g[i];
            int &t=seen[g[j]];
            events.push_back({i,j,t});
            if(t<0)t=7+int(events.size());
        }
        assert(events.size()<990);
        nodes=leaves=0;valid=true;
        visit(0,Equations{});
        if(valid&&leaves==2){
            cout<<line<<"\n";
            if(verify)cout<<"visited "<<nodes<<" nodes. Only zero and "<<wanted<<" remain.\n";
            cout.flush();
            if(!verify)break;
        }else if(verify){cerr<<"Ambiguous "<<line<<"\n";return 1;}
    }
}
