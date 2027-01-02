#include "../20/action.hpp"
// Alternating gaps. Project five columns; prune by exact two-column suffix costs.
using I=uint32_t;
using Byte=uint8_t;
constexpr int N=1<<22,INF=200;
struct Solve:Action{
  U z[11][5][2048];int top=24;
  int cols[5]={4,128,1024,32,1};
  U goal=0;
  vector<Byte> D[5][26],T[5][26];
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
  using Layer=unordered_map<U,int>;
  bool ok(U x,int r,int p,bool pre){
    for(int j=1;j<5;j++)if(p+(pre?T[j][r]:D[j][r])[pairkey(x,j)]>147)return false;
    return true;
  }
  void run(bool positive=false){
    if(positive){
      top=10;goal=0;int count=0;
      for(int j=0;j<5;j++){
        int x=0;
        for(int t=0;t<top;t++){
          vector<int> w={t%2?4:1,9,3,8,0,5,10,t%2?2:7};
          for(int i:w){
            if(!j)count++;
            x^=(((cols[j]>>i)&1)^parity(x&g[i]))<<i;
          }
        }
        goal|=U(x)<<(11*j);
      }
      cout<<"control "<<goal<<" "<<count<<endl;
    }
    for(int j=1;j<5;j++)back(j);
    for(int m=10;m<=top;m++){
      Layer v,tmp;cout<<m;
      if(ok(0,m,0,false))v.emplace(0,0);
      for(int r=m;r>=1&&!v.empty();r--){
        auto relax=[&](U x,int p){
          for(int i:{9,3,8,0,5})x=step(x,i);
          p+=5;if(!ok(x,r,p,true))return;
          auto [it,b]=tmp.emplace(x,p);
          if(!b)it->second=min(it->second,p);
        };
        tmp.clear();
        for(auto [x,p]:v)for(int i:{1,4,6}){
          U a=step(x,i);if(i!=6&&r!=m)relax(a,p+1);
          for(int k:{1,4,6})if(i!=k){
            U b=step(a,k);relax(b,p+2);
            for(int l:{1,4,6})if(k!=l)relax(step(b,l),p+3);
          }
        }
        if(tmp.size()>10800000){cout<<" cap"<<endl;exit(2);}v.clear();
        for(int j=0;j<4;j++){
          Layer next=tmp;
          for(auto [x,p]:tmp)for(int i:{2,7,10}){
            U y=step(x,i);if(!ok(y,r,p+1,true))continue;
            auto [it,b]=next.emplace(y,p+1);
            if(!b)it->second=min(it->second,p+1);
          }
          tmp.swap(next);
        }
        for(auto [x,p]:tmp)if(ok(x,r-1,p,false))v.emplace(x,p);
        cout<<" "<<v.size()<<flush;
      }
      if(positive)assert(v.count(goal)&&v[goal]<=80);
      cout<<" | "<<(v.count(goal)?v[goal]:0)<<endl;
    }
  }
};
int main(int argc,char**argv){Solve a;a.run(argc>1);}
