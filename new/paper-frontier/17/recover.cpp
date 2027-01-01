#include "quot.hpp"
int main(int argc,char **argv){
 Quot A(argv[1]);U a,b;cin>>a>>b;
 constexpr int M=1<<26;
 vector<U> K(M);vector<unsigned char> V(M);
 auto find=[&](U x){int j=hash64(x)&(M-1);while(K[j]&&K[j]!=x)j=(j+1)&(M-1);return j;};
 auto path=[&](U x){string w;while(V[find(x)]%16){int i=V[find(x)]%16-1;w+='0'+i;x=A.step(x,i);}return w;};
 vector<U> now{a,b},next;
 K[find(a)]=a;int j=find(b);K[j]=b;V[j]=16;
 string parts[2];
 for(int d=0;d<=19;d++){
  next.clear();
  for(auto x:now){
   int v=V[find(x)];
   for(int i=0;i<9;i++){
    U y=A.step(x,i);int k=find(y);
    if(!K[k]){K[k]=y;V[k]=(v&16)+i+1;next.push_back(y);}
    else if((V[k]^v)&16){
     auto w=path(x);reverse(w.begin(),w.end());w+=char(48+i);w+=path(y);
     if(v&16)reverse(w.begin(),w.end());
     if(parts[w.size()%2].empty())parts[w.size()%2]=w;
     if(parts[0].size()&&parts[1].size()){
      reverse(parts[1].begin(),parts[1].end());cout<<argv[1]<<" "<<parts[0]+parts[1]<<endl;return 0;
     }
    }
   }
  }
  now.swap(next);
 }
 abort();
}
