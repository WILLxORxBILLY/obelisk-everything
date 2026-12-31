// Count maximum labelled untested graphs by marking one minimum-degree vertex.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
using namespace std;
using W=uint64_t;
int n,d,m,g[10];
W count_at[10],ex;
int pc(int x){return popcount((unsigned)x);}
bool allowed(int i){
    for(int j=0;j<i;j++)
        for(int k=0;k<j;k++)
            if(pc(g[i]&g[j]&g[k])>=3)return false;
    return true;
}
void search(int i,int e){
    if(i==n){
        if(e)return;
        ++count_at[count_if(g,g+n,[](int x){return pc(x)==d;})];
        if(!ex){
            int p=0;
            for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)
                ex|=W(1-((g[a]>>b)&1))<<p++;
        }
        return;
    }
    int sum=0;
    for(int j=i;j<n;j++){
        if(pc(g[j])+n-i-1<d)return;
        sum+=max(0,d-pc(g[j]));
    }
    if(e<0||2*e<sum||2*e>(n-i)*(n-i-1))return;
    int mask=((1<<n)-1)^((2<<i)-1);
    int lo=max({0,d-pc(g[i]),e-(n-i-1)*(n-i-2)/2});
    for(int y=mask;;y=(y-1)&mask){
        if(pc(y)>=lo&&pc(y)<=e){
            g[i]^=y;
            if(allowed(i)){
                for(int j=i+1;j<n;j++)if((y>>j)&1)g[j]^=1<<i;
                search(i+1,e-pc(y));
                for(int j=i+1;j<n;j++)if((y>>j)&1)g[j]^=1<<i;
            }
            g[i]^=y;
        }
        if(!y)break;
    }
}
int main(){
    int prev=10;
    for(n=6;n<=9;n++){
        // Restrict to each (n-1)-subset and count each edge n-2 times.
        for(m=n*prev/(n-2);m>=0;m--){
            W total=0;
            ex=0;
            for(d=max(0,m-prev);d<=2*m/n;d++){
                fill(g,g+n,0);
                fill(count_at,count_at+n+1,0);
                int bin=1;
                for(int j=1;j<=d;j++){
                    g[0]|=1<<j;g[j]=1;bin=bin*(n-j)/j;
                }
                search(1,m-d);
                for(int i=1;i<=n;i++){
                    W q=count_at[i]*n*bin;
                    if(q%i)return 2;
                    total+=q/i;
                }
            }
            if(total){
                cout<<n<<" "<<m<<" "<<(n*(n-1)/2-m)<<" "<<total<<" "<<ex<<endl;
                prev=m;
                break;
            }
        }
    }
}
