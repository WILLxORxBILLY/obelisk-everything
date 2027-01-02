#define LIBRARY
#include "short.cpp"
#include "../17/pack.cpp"
// Validate the ENTIRE extra matrix, not only its trace.
void audit(const Action &A,string w,const vector<int>&X){
 assert(!w.empty()&&w.size()<=159);
 for(int j=0;j<A.n;j++){
  int x=0;
  for(char c:w){int i=c-48;assert(i>=0&&i<A.n);
   x^=((i==j)^parity(A.g[i]&x))<<i;}
  assert(x==X[j]);
 }
}
vector<int> tensor(const Action&A,int r,int s=0){
 vector<int>X;
 for(int i=0;i<A.n;i++)X.push_back(s?((r>>i&1)*s)^((s>>i&1)*(r^s)):((r>>i&1)*r));
 return X;
}
int main(){
 string s;int h,loss,tr,odd,num,a,d;
 string w;map<string,int> hist;int mx=0;
 while(cin>>s>>h>>loss>>tr>>odd>>num>>a>>d){
  Pack A(s);A.roots();int n=A.n;
  int R[32]={};vector<int>rad;
  for(int i=1;i<1<<A.k;i++){
   R[i]=R[i&(i-1)]^A.rad[low(i)];
   if(!parity(i&h))rad.push_back(R[i]);
  }
  if(loss>1){
   Check C(s);init(n);C.grow();
   Space Z0;
   for(int i=1;i<A.M;i++)if(C.invisible(i)){assert(C.blind(i));Z0.add(Z[i]);}
   assert(C.a+Z0.r==m);
   for(int r:rad)assert(!A.Q(r));
   for(int r:rad)for(int t:rad)if(r<t){
    int best=999;
    for(int j=0;j<A.cnt;j++)for(int l=0;l<A.cnt;l++){
     int x=A.root[j],y=A.root[l];if(!parity(A.B[x]&y))continue;
     int cost=2*(A.dist[x]+A.dist[x^r]+A.dist[y]+A.dist[y^t]);
     if(cost<best){best=cost;string p=A.lift(x)+A.lift(x^r)+A.lift(y)+A.lift(y^t);w=p+p;}
    }
    auto X=tensor(A,r,t);
    for(int i=0;i<n;i++)X[i]^=(t>>i&1)*t;
    audit(A,w,X);mx=max(mx,best);
   }
   hist["alternating"]++;continue;
  }
  assert(tr&&odd);
  if(n==10&&A.cnt==90){
   int r=0,t=0;
   for(int x:rad)if(A.Q(x))r=x;else if(A.q(x))t=x;
   assert(r&&A.k==2);
   if(!t){hist["token parity"]++;continue;}
   string sol;
   auto rec=[&](auto&& self,int pos,int todo,int sum,string prefix)->bool{
    if(!todo){
     if(sum!=r&&sum!=(r^t))return false;
     sol=prefix;return true;
    }
    for(int j=pos;j<A.cnt;j++){
     int x=A.root[j];
     if(parity(A.B[x]&sum)||A.dist[x^t]==999||x>(x^t)||prefix.size()+A.dist[x]+A.dist[x^t]>159)continue;
     if(self(self,j+1,todo-1,sum^x,prefix+A.lift(x)+A.lift(x^t)))return true;
    }
    return false;
   };
   // The preceding sum comparison kills the entire block cross term.
   assert(rec(rec,0,5,0,""));
   audit(A,sol,tensor(A,r,t));mx=max(mx,(int)sol.size());hist["ten roots"]++;continue;
  }
  if(n-A.k==4){
   assert(n==8);
   int r=0,t=0;for(int x:rad)if(A.Q(x))r=x;else if(A.q(x))t=x;
   assert(r);
   if(!t){hist["parity"]++;continue;}
   int best=999;
   for(int j=0;j<A.cnt;j++)for(int l=0;l<j;l++){
    int x=A.root[j],y=A.root[l],z=x^y^r;
    if(parity(A.B[x]&y))continue;
    int cost=A.dist[x]+A.dist[x^t]+A.dist[y]+A.dist[y^t]+A.dist[z]+A.dist[z^t];
    if(cost<best){best=cost;w=A.lift(x)+A.lift(x^t)+A.lift(y)+A.lift(y^t)+A.lift(z)+A.lift(z^t);}
   }
   audit(A,w,tensor(A,r,t));mx=max(mx,best);hist["six"]++;continue;
  }
  int best=999,r=0;string out,type;
  for(int v:rad)if(A.Q(v)&&A.q(v)){
   int cost=A.plane(v,159,w);string c="seven";
   if(cost>159){cost=A.greedy(v,159,w);c="paired";}
   if(cost<best){best=cost;r=v;out=w;type=c;}
  }
  assert(best<=159);
  audit(A,out,tensor(A,r));hist[type]++;mx=max(mx,best);
 }
 for(auto [key,value]:hist)cout<<key<<" "<<value<<endl;
 cout<<"longest checked "<<mx<<endl;
}
