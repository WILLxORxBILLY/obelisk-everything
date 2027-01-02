#include <bits/stdc++.h>
using namespace std;
const int N=1<<21;
int W[N];int L[N];int stamp,choose4[4];
bool pick(vector<int> const& V,int n,int *s){
 for(int j=0;j<(int)V.size();j++){
    int m=V[j];
    choose4[n]=m;
    if(n==3)return true;
    int B=1<<n;
    for(int i=0;i<B;i++)s[B+i]=m^s[i];
    vector<int> U;
    for(int l=j+1;l<(int)V.size();l++){
        int x=V[l];bool ok=true;
        for(int i=B;i<2*B;i++)if((s[i]^x)<x || L[s[i]^x]!=stamp){ok=false;break;}
        if(ok)U.push_back(x);
    }
    if(U.size()>=3-n&&pick(U,n+1,s))return true;
 }
 return false;
}
int main(int argc,char **argv){
 int n=0;while(scanf("%d",&n)==1)W[n]++;
 for(int i=1;i<N;i*=2)for(int j=0;j<N;j++)if(!(j&i)){
    int a=W[j],b=W[j+i];W[j]=a+b;W[j+i]=a-b;
 }
 vector<int> all;for(int i=1;i<N;i++)if(W[i]>=-25&&W[i]<=-7)all.push_back(i);
 fprintf(stderr,"weights %d\n",int(all.size()));
 FILE*f=fopen(argv[1],"r");int a,b,c,d;
 while(stamp<atoi(argv[2])&&fscanf(f,"%d%d%d%d",&a,&b,&c,&d)==4){
    stamp++;
    int R[16]={0,a,b,a^b,c,c^a,c^b,c^a^b,d,d^a,d^b,d^a^b,d^c,d^c^a,d^c^b,d^c^a^b};
    int h[16];auto F=[](int *H){
        for(int i=1;i<16;i*=2)for(int j=0;j<16;j++)if(!(j&i)){
            int u=H[j],v=H[j+i];H[j]=u+v;H[j+i]=u-v;
        }
    };
    for(int i=0;i<16;i++)h[i]=W[R[i]];
    F(h);
    vector<int> V;
    for(int x:all){
        int B[16];B[0]=W[x];bool ok=true;
        for(int i=1;i<16;i++)if(abs(B[i]=W[x^R[i]])>9){ok=false;break;}
        if(!ok)continue;
        F(B);
        for(int j=0;j<16;j++)if(abs(B[j]+16)>240-h[j]){ok=false;break;}
        if(ok){V.push_back(x);L[x]=stamp;}
    }
    int s[16]={};
    if(pick(V,0,s)){
        printf("%d %d %d %d %d %d %d %d %d\n",stamp,a,b,c,d,choose4[0],choose4[1],choose4[2],choose4[3]);return 0;
    }
 }
 fprintf(stderr,"failed %d\n",stamp);
}
