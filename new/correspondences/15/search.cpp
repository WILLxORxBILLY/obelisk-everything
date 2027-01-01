// Bounded construction only. Every returned witness checked independently.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <algorithm>
#include <string>
using namespace std;
using V=array<int,9>;
int B[]={22,41,73,134,97,146,148,104}, f[256];
int b(int a,int x){return __builtin_parity(f[a]&x);}
struct Node{int score,d;V v;string path;bool operator<(const Node&n)const{return tie(score,path)<tie(n.score,n.path);}};
int main(int argc,char**argv){
 for(int i=1;i<256;i++)f[i]=f[i&(i-1)]^B[__builtin_ctz(i)];
 int a,x;char tag;
 while(cin>>tag>>a>>x){
 V init=tag=='E'?V{1,96,100,8,16,99,36,x,67}:V{14,96,11,100,16,99,36,x,67};
 int d0=0;for(int i=0;i<9;i++)if(i!=7&& (init[i]==36||init[i]==96||init[i]==67||init[i]==99||init[i]==100))d0|=1<<i;
 vector<Node> q={{0,d0,init,""}};
 set<V> seen; string ans="-";
 for(int depth=0;depth<=24&&!q.empty()&&ans=="-";depth++){
    vector<Node> nxt;
    for(auto &u:q){
        if(!seen.insert(u.v).second)continue;
        int h[9];int count=0;
        for(int i=0;i<9;i++){h[i]=b(u.v[i],x)+2*b(u.v[i],init[a]);if(h[i]&&i!=7&&i!=a)count++;}
        if(count==1){
            for(int j=0;j<9;j++)if(j!=7&&h[j]==2)for(int i=0;i<9;i++)if(u.v[i]==(u.v[j]^x))ans=u.path+char(48+i)+char(48+j);
            if(ans!="-")break;
        }
        for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(j!=7&&j!=a&&b(u.v[i],u.v[j])){
            V w=u.v;w[j]^=w[i];
            int d=u.d^(((u.d>>j)&1)<<i);
            int c=count-(h[j]!=0)+((h[j]^h[i])!=0);
            int g=0,l=0;
            for(int k=0;k<9;k++)if(k!=a&&k!=7&&(d>>k&1)){
                int p=h[k]^(k==j?h[i]:0);
                g+=p==2;l+=!p;
            }
            int defects=abs(__builtin_popcount(d&~(128|1<<a))-2)+2*(1-(d>>7&1))+(d>>a&1);
            int score=c*7+defects*4+(!g)*3+(!l)*2;
            nxt.push_back({score,d,w,u.path+char(48+i)+char(48+j)});
        }
    }
    int cap=argc>1?atoi(argv[1]):700;
    if((int)nxt.size()>cap){nth_element(nxt.begin(),nxt.begin()+cap,nxt.end());nxt.resize(cap);}
    sort(nxt.begin(),nxt.end());q.swap(nxt);
 }
 cout<<tag<<" "<<a<<" "<<x<<" "<<ans<<endl;
 }
}
