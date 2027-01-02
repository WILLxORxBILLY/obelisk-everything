#include "../20/action.hpp"
// Alternating gaps. Project five columns; prune by exact two-column suffix costs.
using I=uint32_t;
using Byte=uint8_t;
constexpr int N=1<<22,INF=200;
struct Solve:Action{
  U z[11][5][2048];int top=27;
  int cols[5]={4,128,1024,32,1};
  int aux[10]={0,0,0,0,0,1024^32,1024^1,32^1,1024^32^1,128^4};
  U goal=0;
  vector<Byte> D[10][28],T[10][28];
  Solve():Action("J?AA@AOU@I?"){
    for(int j=0;j<5;j++){
      if(parity(rad[0]&cols[j]))goal|=U(rad[0])<<(11*j);
      for(int i=0;i<n;i++)for(int x=0;x<M;x++)z[i][j][x]=U((cols[j]^mul(x))&(1<<i))<<(11*j);
    }
  }
  I pairkey(U x,int j){return (x&2047)|((x>>(11*j-11))&(2047<<11));}
  I move2(I x,int i,int j){if(j<5)return x^z[i][0][x&2047]^(z[i][j][x>>11]>>(11*j-11));
    return x^z[i][0][x&2047]^(((aux[j]^mul(x>>11))&(1<<i))<<11);}
  U step(U x,int i){
    for(int j=0;j<5;j++)x^=z[i][j][x>>(11*j)&2047];
    return x;
  }
  template<int i> inline U play(U x){
    constexpr U unit=1+(1ULL<<11)+(1ULL<<22)+(1ULL<<33)+(1ULL<<44);
    constexpr int edges[11]={288,576,1152,768,512,1025,2,1028,9,26,164};
    constexpr int cs[5]={4,128,1024,32,1};
    U t=0;
    for(int k=0;k<5;k++) t|=U(cs[k])<<(11*k);
    for(int m=edges[i];m;m&=m-1){
      int k=__builtin_ctz(m); t^=k>i?x>>(k-i):x<<(i-k);
    }
    return x^(t&(unit<<i));
  }
  void back(int j){
    auto &d=D[j];auto &t=T[j];
    I goal2=j<5?pairkey(goal,j):rad[0]|(parity(aux[j]&rad[0])?rad[0]<<11:0);
    d[0].assign(N,INF);d[0][goal2]=0;
    vector<I> cur{goal2},next;
    for(int r=1;r<=top;r++){
      t[r]=d[r-1];auto &w=t[r];
      int n=cur.size();
      for(int k=0;k<n;k++){
        auto x=cur[k];
        for(auto rword:{"",":",":2",":7",":72",":27",":272"}){
          auto y=x;int price=d[r-1][x];
          for(auto c= rword;*c;c++){y=move2(y,*c-48,j);price++;}
          if(w[y]==INF)cur.push_back(y);
          if(w[y]>price)w[y]=price;
        }
      }
      auto &v=d[r];v.assign(N,INF);next.clear();
      auto relax=[&](I y,int p){if(v[y]>p){if(v[y]==INF)next.push_back(y);v[y]=p;}};
      for(I x:cur){
        I y=x;for(int i:{5,0,8,3,9})y=move2(y,i,j);
        auto u=move2(y,1,j),v=move2(y,4,j),a=move2(v,1,j);
        if(r<=4&&r!=3){
          if(r==4)relax(v,w[x]+6);
          if(r==2||r==4)relax(a,w[x]+7);
          if(r==1)relax(move2(u,6,j),w[x]+7);
          if(r==1||r==2)relax(move2(a,6,j),w[x]+8);
          continue;
        }
        if(r!=3){
        relax(u,w[x]+6);relax(v,w[x]+6);relax(a,w[x]+7);
        relax(move2(u,6,j),w[x]+7);relax(move2(a,6,j),w[x]+8);
        }
        int k=move2(move2(move2(a,6,j),3,j),9,j);
        int e=move2(k,1,j);relax(e,w[x]+11);
        relax(move2(e,6,j),w[x]+12);relax(move2(move2(k,4,j),1,j),w[x]+12);
      }
      cur.swap(next);
    }
    cout<<"pair "<<j;
    for(int r=1;r<=top;r++)cout<<" "<<int(d[r][0]);cout<<endl;
  }
  int limit=151;
  static constexpr U mask=(1ULL<<55)-1;
  struct Table{
   vector<U> a;vector<unsigned> slots;
   explicit Table(size_t n=1024):a(n){}
   void put(U x,int p){
    U key=((x^(x>>31))*0x9e3779b97f4a7c15ULL);
    U i=(key^(key>>35))&(a.size()-1);
    while(a[i]&&(a[i]&mask)!=x)i=(i+1)&(a.size()-1);
    U v=x|(U(p)<<55);
    if(!a[i]){slots.push_back(i);a[i]=v;}
    else if(a[i]>v)a[i]=v;
    if(10*slots.size()>7*a.size()){
     assert(a.size()<(1ULL<<28));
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

    for(int j=1;j<5;j++)if(p+(pre?T[j][r]:D[j][r])[pairkey(x,j)]>limit)return false;
    U m=((x>>5)^x)&(4ULL*0x100200400801ULL);
    U sw=x^m^(m<<5);
    for(int j=2;j<5;j++){
      auto key=((sw>>11)&2047)|((sw>>(11*j-11))&(2047<<11));
      if(p+(pre?T[j][r]:D[j][r])[key]>limit)return false;
    }
    for(bool swapped:{false,true}){
      U a=swapped?sw:x;
      I l=!swapped?(x&2047):((a>>11)&2047);
      I h=a>>22,k=a>>33,v=a>>44;
      I args[]={h^k,h^v,k^v,h^k^v,I(a)^I(a>>11)};
      for(int j=5;j<10;j++){
        I q=l|((args[j-5]&2047)<<11);
        if(p+(pre?T[j][r]:D[j][r])[q]>limit)return false;
      }
    }
    return true;
  }
  U word(U x,const string &s){for(auto c:s)x=step(x,c-'0');return x;}
  void run(bool positive,int low=19,int high=26){
    if(positive){
      top=10;goal=0;
      for(int j=0;j<10;j++)goal=word(goal,j%2?"4938057:":"61938052:");
      cout<<"control "<<goal<<" 85"<<endl;
    }
    for(int j=1;j<10;j++)back(j);
    for(int m=low;m<=min(top,high);m++){
     vector<Table> hist;rounds=m;cout<<m;
     Table cur;if(ok(0,m,0,false))cur.put(0,1);
     for(int r=m;r>=1&&!cur.slots.empty();r--){
      Table v(max(1024ULL,(unsigned long long)(cur.a.size()/(r<m/2?2:1))));
      const int cap=0;
      for(U entry:cur.slots){
       U packed=cur.a[entry],x=packed&mask;
       int price=(packed>>55)-1;
       auto relax=[&](U a,int w){
        int p=price+w+5;
        U q=play<5>(play<0>(play<8>(play<3>(play<9>(a)))));
        if(!ok(q,r,p,true))return;
        auto test=[&](U b,int k){int h=max(cap,p+k);if(ok(b,r-1,h,false))v.put(b,h+1);};
        test(q,0);test(play<10>(q),1);
        U y=play<2>(q),z=play<7>(q);
        test(play<10>(y),2);test(play<10>(z),2);
        y=play<7>(y);z=play<2>(z);
        test(play<10>(y),3);test(play<10>(z),3);
        test(play<10>(play<2>(y)),4);
       };
       U y=play<1>(play<6>(x));
       if(r>4||r==1)relax(y,2);
       if(r>4||r<=2)relax(play<4>(y),3);
       U z=play<1>(x);if(r>4)relax(z,1);
       if(r>=4)relax(play<4>(x),1);
       if(r>=4||r==2)relax(play<4>(z),2);
       if(r<=4&&r!=3)continue;
       auto defect=[&](U b,int k){
         relax(play<4>(play<1>(play<6>(play<3>(play<9>(b))))),k+5);
       };
       defect(z,1);defect(play<4>(z),2);defect(y,2);
      }
      vector<unsigned>().swap(cur.slots);hist.push_back(move(cur));cur=move(v);cout<<" "<<cur.slots.size()<<flush;
     }
     bool hit=cur.contains(goal);
     cout<<" | "<<hit<<endl;
     if(hit){
       using M=__uint128_t;
       auto col=[&](M x,int i){
         M v=0;
         for(int m=g[i];m;m&=m-1)v^=x>>(11*::low(m));
         return x^(((v^(1<<i))&2047)<<(11*i));
       };
       auto column=[&](M x,int i){
         int b=0;for(int j=0;j<11;j++)b|=int(x>>(11*j+i)&1)<<j;
         return b;
       };
       M R=0;for(int i=0;i<n;i++)if(rad[0]>>i&1)R|=M(rad[0])<<(11*i);
       struct Hash{size_t operator()(M x)const{return (U(x)*0x9e3779b97f4a7c15ULL)^(U(x>>64)*0xd6e8feb86659fd93ULL);}};
       vector<unordered_map<M,int,Hash>> memo(m+1);
       vector<U> visits(m+1);
       int full=0;
       auto dfs=[&](auto&& f,M a,int d,int price)->void{
        auto &q=memo[d];auto [it,b]=q.emplace(a,price);
        if(!b&&it->second<=price)return;
        it->second=price;visits[d]++;
        if(!d){if(!a)full++;return;}
        for(string l:{"1","4","14","61","614","193614","1493614","6193614"})for(string t:{"",":","2:","7:","27:","72:","272:"}){
         string w=l+"93805"+t;int p=price+w.size();
         int r=m-d+1;
         if(r==4&&l!="4"&&l!="14")continue;
         if(r==3&&l.size()<4)continue;
         if(r==2&&l!="14"&&l!="614")continue;
         if(r==1&&l!="61"&&l!="614")continue;
         M x=a;for(auto it=w.rbegin();it!=w.rend();it++)x=col(x,*it-48);
         U y=0;for(int j=0;j<5;j++)y|=U(column(x,::low(cols[j])))<<(11*j);
         if(hist[d-1].get(y)+p<=limit)f(f,x,d-1,p);
        }
       };
       dfs(dfs,R,m,0);cout<<"full "<<m;for(auto &q:memo)cout<<" "<<q.size();cout<<" | "<<full<<endl;
      }
    }
  }
};
int main(int argc,char**argv){
 Solve a;a.limit=atoi(argv[1]);a.run(argc>4,atoi(argv[2]),atoi(argv[3]));
}
