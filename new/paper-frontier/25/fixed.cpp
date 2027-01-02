#include <bits/stdc++.h>
using namespace std;
static int data_[169][1023];
int main(){
 vector<int> W(169),Y;int g[]={288,576,1152,768,512,1025,2,1028,9,26,164};
 string w;cin>>w;assert(w.size()==169);
 for(int i=0;i<169;i++)W[i]=w[i]-48;
 for(int i=1;i<2048;i++)if(!__builtin_parity(1181&i))Y.push_back(i);
 for(int q=0;q<169;q++)for(int j=0;j<1023;j++){
   int x=0,s=0;
   for(int k=0;k<169;k++){
    int i=W[(k+q)%169];
    if(((Y[j]>>i)&1)^__builtin_parity(x&g[i])){
      s^=__builtin_parity((x&g[i])>>(i+1));x^=1<<i;
    }
   }
   assert(x==0);data_[q][j]=s;
 }
 vector<int> quality(169);mt19937 rnd(25);
 int best=22;
 for(int rep=0;rep<2000;rep++){
   vector<int>id(1023);vector<int> hist(2048);
   vector<int>used,aux(1023);
   int n=1;
   for(int d=0;d<best-1;d++){
    int lo=INT_MAX,choice=-1,nc=0;
    for(int i=0;i<169;i++){
     if(find(used.begin(),used.end(),i)!=used.end())continue;
     fill(hist.begin(),hist.begin()+2*n,0);int s=0;
     for(int k=0;k<1023;k++)s+=hist[2*id[k]+data_[i][k]]++;
     if(s<lo)lo=s,nc=0;
     if(s==lo&&rnd()%++nc==0)choice=i;
    }
    if(d<6&&rnd()%3==0){do choice=rnd()%169;while(find(used.begin(),used.end(),choice)!=used.end());}
    used.push_back(choice);fill(hist.begin(),hist.begin()+2*n,-1);n=0;
    for(int k=0;k<1023;k++){
     int &t=hist[2*id[k]+data_[choice][k]];if(t==-1)t=n++;
     id[k]=t;
    }
    if(n==1023){
     best=d+1;cout<<best;
     for(int t:used)cout<<" "<<t;
     cout<<endl;break;
    }
   }
 }
}
