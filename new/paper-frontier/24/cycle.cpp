#include "../20/action.hpp"
// Alternating gaps. Project five columns; prune by exact two-column suffix costs.
using I=uint32_t;
using Byte=uint8_t;
constexpr int N=1<<22,INF=200;
struct Solve:Action{
  U z[11][5][2048];int top=26;
  int cols[5]={4,128,1024,32,1};
  U goal=0;
  vector<Byte> D[5][27],T[5][27];
  Solve():Action("J?AA@AOU@I?"){
    for(int j=0;j<5;j++){
      if(parity(rad[0]&cols[j]))goal|=U(rad[0])<<(11*j);
      for(int i=0;i<n;i++)for(int x=0;x<M;x++)z[i][j][x]=U((cols[j]^mul(x))&(1<<i))<<(11*j);
    }
  }
  I pairkey(U x,int j){return (x&2047)|((x>>(11*j-11))&(2047<<11));}
  I move2(I x,int i,int j){return x^z[i][0][x&2047]^(z[i][j][x>>11]>>(11*j-11));}
  U step(U x,int i){
    for(int j=0;j<5;j++)x^=z[i][j][x>>(11*j)&2047];
    return x;
  }
  void back(int j){
    auto &d=D[j];auto &t=T[j];
    I goal2=pairkey(goal,j);
    d[0].assign(N,INF);d[0][goal2]=0;
    vector<I> cur{goal2},next;
    for(int r=1;r<=top;r++){
      t[r]=d[r-1];auto &w=t[r];
      for(int a=0;a<4;a++){
        int len=cur.size();
        for(int k=0;k<len;k++)for(int i:{2,7,10}){
          I x=cur[k],y=move2(x,i,j);
          if(w[y]==INF)cur.push_back(y);
          if(w[x]+1<w[y])w[y]=w[x]+1;
        }
      }
      auto &v=d[r];v.assign(N,INF);next.clear();
      auto relax=[&](I y,int p){if(v[y]>p){if(v[y]==INF)next.push_back(y);v[y]=p;}};
      for(I x:cur){
        I y=x;for(int i:{5,0,8,3,9})y=move2(y,i,j);
        for(int i:{1,4,6}){
          I a=move2(y,i,j);if(i!=6)relax(a,w[x]+6);
          for(int k:{1,4,6})if(i!=k){
            I b=move2(a,k,j);relax(b,w[x]+7);
            for(int l:{1,4,6})if(k!=l)relax(move2(b,l,j),w[x]+8);
          }
        }
      }
      cur.swap(next);
    }
    cout<<"pair "<<j;
    for(int r=1;r<=top;r++)cout<<" "<<int(d[r][0]);cout<<endl;
  }
  int limit=151;
  static constexpr U mask=(1ULL<<55)-1;
  struct Table{
   vector<U> a,slots;
   explicit Table(size_t n=1024):a(n){}
   void put(U x,int p){
    U key=((x^(x>>31))*0x9e3779b97f4a7c15ULL);
    U i=(key^(key>>35))&(a.size()-1);
    while(a[i]&&(a[i]&mask)!=x)i=(i+1)&(a.size()-1);
    U v=x|(U(p)<<55);
    if(!a[i]){slots.push_back(i);a[i]=v;}
    else if(a[i]>v)a[i]=v;
    if(10*slots.size()>7*a.size()){
     assert(a.size()<(1ULL<<27));
     Table b(a.size()*2);
     for(auto j:slots)b.put(a[j]&mask,a[j]>>55);
     swap(a,b.a);swap(slots,b.slots);
    }
   }
   int get(U x){
    U key=((x^(x>>31))*0x9e3779b97f4a7c15ULL);
    U i=(key^(key>>35))&(a.size()-1);
    while(a[i]&&(a[i]&mask)!=x)i=(i+1)&(a.size()-1);
    if(!a[i])return 999;
    return (a[i]>>55)-1;
   }
   bool contains(U x){for(auto i:slots)if((a[i]&mask)==x)return true;return false;}
  };
  int rounds=0; bool ok(U x,int r,int p,bool pre){
    if(!pre)p=max(p,limit-limit*r/rounds);
    for(int j=1;j<5;j++)if(p+(pre?T[j][r]:D[j][r])[pairkey(x,j)]>limit)return false;
    return true;
  }
  U word(U x,const string &s){for(auto c:s)x=step(x,c-'0');return x;}
  void run(bool positive,int low=19,int high=26){
    if(positive){
      top=10;goal=0;
      for(int j=0;j<10;j++)goal=word(goal,j%2?"4938057:":"61938052:");
      cout<<"control "<<goal<<" 85"<<endl;
    }
    for(int j=1;j<5;j++)back(j);
    for(int m=low;m<=min(top,high);m++){
     rounds=m;vector<Table> hist;
     Table cur;cout<<m;
     if(ok(0,m,0,false))cur.put(0,1);
     for(int r=m;r>=1&&!cur.slots.empty();r--){
      Table v;
      for(U entry:cur.slots){
       U packed=cur.a[entry],x=packed&mask;
       int price=(packed>>55)-1;
       auto relax=[&](U a,int w){
        int p=price+w+5;
        U q=step(step(step(step(step(a,9),3),8),0),5);
        if(!ok(q,r,p,true))return;
        auto test=[&](U b,int k){if(ok(b,r-1,p+k,false))v.put(b,p+k+1);};
        test(q,0);
        test(step(q,10),1);
        U y=step(q,2),z=step(q,7);
        test(step(y,10),2);test(step(z,10),2);
        y=step(y,7);z=step(z,2);
        test(step(y,10),3);test(step(z,10),3);
        test(step(step(y,2),10),4);
       };
       U y=step(step(x,6),1);
       relax(y,2);relax(step(y,4),3);
       // any start
       U z=step(x,1);relax(z,1);relax(step(x,4),1);relax(step(z,4),2);
      }
      hist.push_back(move(cur));cur=move(v);
      cout<<" "<<cur.slots.size()<<flush;
     }
     bool hit=cur.contains(goal);
     cout<<" | "<<hit<<endl;
     if(hit){
       U tot=0,full=0;
       auto dfs=[&](auto&& f,U a,int d,string suffix)->void{
        if(!d){
         assert(!a);
         int errors=0;
         for(int j=0;j<11;j++){
          int x=0;
          for(char c:suffix){
           int i=c-48;x^=((i==j)^parity(x&g[i]))<<i;
          }
          if(x!=((rad[0]>>j&1)*rad[0]))errors|=1<<j;
         }
         if(!tot||!errors)cout<<"witness "<<m<<" "<<suffix.size()<<" "<<errors<<" "<<suffix<<endl;
         tot++;if(!errors)full++;
         return;
        }
        for(string l:{"1","4","14","61","614"})for(string t:{"",":","2:","7:","27:","72:","272:"}){
         string w=l+"93805"+t;
         U x=a;for(auto it=w.rbegin();it!=w.rend();it++)x=step(x,*it-48);
         if(int(w.size()+suffix.size())*m<=limit*(m-d+1)&&hist[d-1].get(x)+int(w.size()+suffix.size())<=limit)f(f,x,d-1,w+suffix);
        }
       };
       dfs(dfs,goal,m,"");cout<<"lifts "<<m<<" "<<tot<<" "<<full<<endl;
      }
    }
  }
};
int main(int argc,char**argv){
 Solve a;a.limit=argc>1?atoi(argv[1]):151;a.run(false,argc>2?atoi(argv[2]):19,argc>3?atoi(argv[3]):26);
}
