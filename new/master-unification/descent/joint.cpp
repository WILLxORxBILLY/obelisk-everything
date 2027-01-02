// Deterministic search for simultaneous charged programs and two-erasure frames.
#include <iostream>
#include <random>
#include <algorithm>
#include <numeric>
using namespace std;
int parity(int x){return __builtin_parity(x);}
int main(){
 mt19937 R(371);
 for(int n : {12}){
   int H[15], z[256], a[256], key[12], u=0,v=0;
   for(int trial=0;trial<2000000;trial++){
     {
       int j=0;
       for(int i=1;i<16;i++) H[j++]=i;
       for(int i=14;i>0;i--)swap(H[i],H[R()%(i+1)]);
     }
     u=v=0;
     for(int i=0;i<n;i++){if(H[i]&1)u|=1<<i;if(H[i]&2)v|=1<<i;}
     int piv[16]={},res[16]={}, r=0;
     z[0]=0;
     for(int j=0;j<n;j++){
        int g=H[j],x=1<<j;
        // ordinary elimination by leading bit
        while(g){
          int top=1<<(31-__builtin_clz(g));
          if(!piv[top]){piv[top]=g;res[top]=x;break;}
          x^=res[top];g^=piv[top];
        }
        if(!g){if(r==8){r++;break;}for(int b=0;b<(1<<r);b++)z[b+(1<<r)]=z[b]^x;r++;}
     }
     if(r!=8) continue;
     auto area=[&](int x){int f=0;for(int h=x&v;h;h&=h-1)f^=parity(x&u&((h&-h)-1));return f;};
     int lookup[256];bool ok=true;
     for(int i=0;i<256;i++){a[i]=area(z[i]);lookup[i]=-1;}
     for(int i=0;i<256;i++){
        int p=0;for(int j=0;j<8;j++)p|=(a[i]^a[1<<j]^a[i^(1<<j)])<<j;
        if(lookup[p]!=-1){ok=false;break;}
        lookup[p]=i;
     }
     if(!ok) continue;
     int want=0;
     for(int i=0;i<n;i++){
       int p=0;for(int j=0;j<8;j++)p|=((z[1<<j]>>i)&1)<<j;
       int k=key[i]=lookup[p];if(!k){ok=false;break;}
       want|=(1^a[k])<<i;
     }
     if(!ok)continue;
     int w=0;
     int g[12]={},b[12]={};
     for(int i=0;i<n;i++){
       int x=z[key[i]],f=(want>>i)&1;
       while(x){
         int j=__builtin_ctz(x);
         if(!g[j]){g[j]=x;b[j]=f;break;}
         x^=g[j];f^=b[j];
       }
       if(!x&&f){ok=false;break;}
     }
     if(!ok)continue;
     for(int i=n-1;i>=0;i--)w|=(b[i]^parity(w&g[i]))<<i;
     int odd=0;
     for(int i=0;i<256;i++){
       int e=a[i]^parity(w&z[i]);odd+=e;
       if(e && __builtin_popcount(z[i])<=2)ok=false;
     }
     if(!ok||odd!=120)continue;
     // Polar response on a single corrupted bit, restricted to the clean code
     int misses=0;
     for(int j=0;j<n;j++){
        int p=0;
        for(int i=0;i<8;i++)p|=(area(z[1<<i]^(1<<j))^a[1<<i])<<i;
        int d=lookup[p];
        if(d && !(a[d]^parity(w&z[d])))misses++;
     }
     if(!ok)continue;
     if(misses>1)continue;
     cout<<n<<" "<<trial<<" "<<u<<" "<<v<<" "<<w;
     for(int j=0;j<8;j++)cout<<" "<<z[1<<j];
     cout<<endl;break;
   }
 }
}
