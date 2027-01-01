// Exact minimum among seven-leaf commuting plane trees with common transports.
#include "pack.cpp"
struct Tree:Pack{
 using Pack::Pack;
 vector<uint8_t> D3;
 int pc[2048],u[2048],tri[2048],cube[2048];
 int ix(int a,int b,int c) const {
    if(a>b)swap(a,b);if(b>c)swap(b,c);if(a>b)swap(a,b);
    return a+tri[b]+cube[c];
 }
 int cost(int x,int y,int z)const{return D3[ix(pc[x],pc[y],pc[z])];}
 int split(int x,int y,int z){return min({dist[x]+get(y,z),dist[y]+get(x,z),dist[z]+get(x,y)});}
 void triples(){
  for(int i=0;i<=cnt;i++){tri[i]=i*(i-1)/2;cube[i]=tri[i]*(i-2)/3;if(i<cnt){u[i]=root[i];pc[root[i]]=i;}}
  D3.assign(cube[cnt],255);
  vector<vector<unsigned>> Q(256);
  auto put=[&](int x,int y,int z,int d){
   int a=pc[x],b=pc[y],c=pc[z],k=ix(a,b,c);
   assert(d<255);
   if(D3[k]>d){D3[k]=d;Q[d].push_back(a+(b<<10)+(c<<20));}
  };
  for(int i=0;i<cnt;i++)for(int j=0;j<i;j++){
   int x=u[i],y=u[j];if(parity(y&B[x]))continue;
   for(int l=0;l<j;l++){
    int z=u[l];if(!parity(z&B[x])&&!parity(z&B[y]))put(x,y,z,split(x,y,z));
   }
  }
  long long seen=0;
  for(int d=3;d<254;d+=2){
   for(auto v:Q[d]){
    int x=u[v&1023],y=u[v>>10&1023],z=u[v>>20];
    if(cost(x,y,z)!=d)continue;
    seen++;
    for(int b=B[x]|B[y]|B[z];b;b&=b-1){
     int e=b&-b;
     put(x^(B[x]&e),y^(B[y]&e),z^(B[z]&e),d+2);
    }
   }
   vector<unsigned>().swap(Q[d]);
  }
  assert(seen==1LL*cnt*(cnt/2-1)*(cnt/4-2)/6);
 }
 string tripleword(int x,int y,int z){
   int d=cost(x,y,z);
   if(d==dist[x]+get(y,z))return lift(x)+pairword(y,z);
   if(d==dist[y]+get(x,z))return lift(y)+pairword(x,z);
   if(d==dist[z]+get(x,y))return lift(z)+pairword(x,y);
   for(int b=B[x]|B[y]|B[z];b;b&=b-1){
    int e=b&-b,a=x^(B[x]&e),v=y^(B[y]&e),w=z^(B[z]&e);
    if(cost(a,v,w)==d-2){char c='0'+low(e);return c+tripleword(a,v,w)+c;}
   }
   abort();
 }
 void solve(string s){
   roots();assert(k==1&&cnt==M/2-1&&q(rad[0])&&Q(rad[0]));
   pairs();triples();
   int best=999;string answer;long long np=0;
   vector<array<int,7>> perms;vector<int> types;
   array<int,7> w={0,1,2,3,4,5,6};
   do{
    auto [a,b,c,d,e,f,g]=w;
    if(a<b&&b<c&&d<e&&e<f&&a<d){perms.push_back(w);types.push_back(1);}
    if(a<b&&b<c&&d<e&&f<g&&d<f){perms.push_back(w);types.push_back(2);}
   }while(next_permutation(w.begin(),w.end()));
   assert(perms.size()==175);
   planes(rad[0],[&](array<int,7> p){
    np++;
    for(int i=0;i<175;i++){
     auto [a,b,c,d,e,f,g]=perms[i];
     int z=cost(p[a],p[b],p[c]);if(z+4>=best)continue;
     z+=types[i]==1?cost(p[d],p[e],p[f])+dist[p[g]]:get(p[d],p[e])+get(p[f],p[g]);
     if(z<best){
      best=z;answer=tripleword(p[a],p[b],p[c])+(types[i]==1?tripleword(p[d],p[e],p[f])+lift(p[g]):pairword(p[d],p[e])+pairword(p[f],p[g]));
     }
    }
    return false;
   });
   assert(np==1LL*cnt*(cnt/2-1)*(cnt/4-3)/168);
   assert(answer.size()==best);
   for(int j=0;j<n;j++){
    int x=0;
    for(char c:answer){int i=c-48;x^=((j==i)^parity(g[i]&x))<<i;}
    assert(x==((rad[0]>>j&1)*rad[0]));
   }
   cout<<s<<" "<<rad[0]<<" "<<np<<" "<<best<<" "<<answer<<endl;
 }
};
int main(){string s;while(cin>>s){Tree t(s);t.solve(s);}}

