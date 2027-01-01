// Search only. The certificate is verified independently, without an optimizer.
#include <bits/stdc++.h>
using namespace std;
mt19937 gen;
int pick(int n){return gen()%n;}
double rnd(){return double(gen())/4294967296.;}
int B(int x,int y){int r[]={22,41,73,134,97,146,148,104},z=0; for(int i=0;i<8;i++)if(x>>i&1)z^=r[i];return __builtin_parity(z&y);}
const int n=231;
string H[n];int par[n],z[n],cnt[256],old[n],dups;
vector<int> child[n],nbr[256],sub[n],order;
int best=n,protectedCount[256];
void add(int x){if(cnt[x]++)dups++;}
void pop(int x){if(--cnt[x])dups--;}
bool place(int v,int f,int g,double greed){
 int k=H[v].size();
 if(k==5){if(!B(f,100))return false;z[v]=f^100;add(z[v]);}
 else{
  int chosen=0;double highest=-1e8;
  for(int y:nbr[f]){
   if((k<=5 && (protectedCount[y] || (k==4 && protectedCount[y^100]))) || y==g||nbr[y].size()<=child[v].size()||(k==4&&(!B(y,100)||nbr[y^100].size()<child[child[v][0]].size())))continue;
   double w=rnd()-greed*((cnt[y]!=0)+(k==4&&cnt[y^100]!=0));
   if(w>highest){chosen=y;highest=w;}
  }
  if(!chosen)return false;
  z[v]=chosen;add(chosen);
 }
 if(k<=5)protectedCount[z[v]]++;order.push_back(v);
 for(int u:child[v])if(!place(u,z[v],f,greed))return false;
 return true;
}
int main(int argc,char**argv){
 gen.seed(atoi(argv[1]));for(int i=1;i<n;i++){cin>>H[i]>>par[i];child[par[i]].push_back(i);for(int v=i;v>0;v=par[v])sub[v].push_back(i);}
 for(int trial=0;trial<30000;trial++){
 vector<int> a{36,96,67,99};if(argc>2){a.resize(atoi(argv[2]));a.push_back(100);}
 while(a.size()<9){int x=1+pick(255);if(x!=100&&find(a.begin(),a.end(),x)==a.end())a.push_back(x);}
 for(int i=1;i<256;i++){nbr[i].clear();for(int r:a)if(B(r,i))nbr[i].push_back(i^r);}
 set<int> s{128};vector<int> st{128};for(int j=0;j<(int)st.size();j++)for(int y:nbr[st[j]])if(s.insert(y).second)st.push_back(y);
 if(s.size()!=255)continue;
 // Count distinct hot E pairs accessible within four paid calls.
 int d[256]; fill(d,d+256,99); d[128]=0;set<int> pairs;
 for(int i:st)if(d[i]<=4){
  if(B(i,100))pairs.insert(min(i,i^100));
  for(int y:nbr[i])d[y]=min(d[y],d[i]+1);
 }
 if(argc>2 && pairs.size()<24)continue;
 z[0]=128;bool ok=false;
 for(int rep=0;rep<(argc>2?8000:3000)&&!ok;rep++){
  memset(protectedCount,0,sizeof protectedCount);protectedCount[128]=1;memset(cnt,0,sizeof cnt);dups=0;add(128);order.clear();
  ok=place(1,128,0,2)&&place(2,128,0,2);
 }
 if(!ok)continue;
 for(int l=0;l<1200000;l++){
  int v;
  if(pick(3)){v=1+pick(n-1);for(int k=0;k<40&&cnt[z[v]]<2;k++)v=1+pick(n-1);
   while(par[v]&&pick(3))v=par[v];}
  else v=1+pick(n-1);
  if(l>200000&&dups>8)break;
  int before=dups;
  for(int i:sub[v]){old[i]=z[i];pop(z[i]);if(H[i].size()<=5)protectedCount[z[i]]--;}
  order.clear();
  double temp=.32-.29*(l%75000)/75000.;
  if(!place(v,z[par[v]],par[v]?z[par[par[v]]]:0,0.3+1.1*rnd())||(dups>before&&rnd()>exp((before-dups)/temp))){
   for(int i:order){pop(z[i]);if(H[i].size()<=5)protectedCount[z[i]]--;}
   for(int i:sub[v]){z[i]=old[i];add(z[i]);if(H[i].size()<=5)protectedCount[z[i]]++;}
  }
  if(dups<best){best=dups;cerr<<trial<<" "<<l<<" "<<best<<"\n";}
  if(dups==0){
   for(int x:a)cout<<x<<" ";
   cout<<"\n";for(int i=0;i<n;i++)cout<<z[i]<<" ";cout<<"\n";return 0;
  }
 }
 }
 return 1;
}
