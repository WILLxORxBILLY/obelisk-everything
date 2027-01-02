// Exact 4/5-column searches. Fold states related by the target involution.
// Retain depth and side. An opposite-side match prices a full projected path.
#include "../20/action.hpp"
using I=uint32_t;
constexpr U mask=(1ULL<<50)-1;
constexpr I mod=(1u<<29)-1;
struct Packed:Action{
 using Action::Action;
 I *pool;
 unordered_map<U,I> extra;
 int goal=999;
 int put(U code,I side,int t){
   // low 29 address bits, high 21 tag bits, 3 bits of probe number
   I val=(side<<31)|((t+1)<<24);
   for(I j=0;j<8;j++){
     I tag=(code>>29)|(j<<21);
     I *bucket=pool+4*((I(code)+j*0x1783327u)&mod);
     for(int s=0;s<4;s++){
       I w=bucket[s];
       if(!w){bucket[s]=tag|val;return 1;}
       if((w&0xffffffu)==tag){
         if((w>>31)!=side)goal=min(goal,t+int((w>>24)&127)-1);
         return 0;
       }
     }
   }
   auto [it,added]=extra.emplace(code,val);
   if(!added&&(it->second>>31)!=side)goal=min(goal,t+int((it->second>>24)&127)-1);
   return added;
 }
 void run(int r,int last,int limit){
  assert(n==11&&k==1&&rad[0]==r&&r==1181&&Q(r)&&q(r));
  const int input[]={4,128,1024,32,last};
  I H[5][2048];U step[11][32];
  auto pack=[&](I x){return x^((x>>10)*r);};
  for(int j=0;j<5;j++){
    int y=input[j];if(j&&parity(y&r))y^=4;
    for(int i=0;i<2048;i++)H[j][i]=y^mul(i);
  }
  for(int i=0;i<11;i++)for(int z=0;z<32;z++){
    U v=(z&1)<<i;for(int j=1;j<5;j++)if(z>>j&1)v|=U(pack(1u<<i))<<(1+10*j);
    step[i][z]=v;
  }
  auto hash=[&](U x){
   U y=((x>>11)<<10)|pack(x&2047);
   y^=y>>23;y=(y*0x9e3779b97f4a7c15ULL)&mask;
   return y^(y>>24);
  };
  pool=(I*)calloc(1ULL<<31,4);assert(pool);
  put(0,0,0);deque<U> q{0};U total=1;
  cout<<r<<" "<<last<<endl;
  constexpr int B=128;
  U codes[B],states[B];int z=0;
  for(int t=1;t<=limit;t++){
    assert(t<126);size_t count=q.size();
    auto flush=[&](){
      for(int j=0;j<z;j++)if(put(codes[j],(states[j]>>10)&1,t))q.push_back(states[j]);
      z=0;
    };
    for(size_t a=0;a<count;a++){
      U x=q.front();q.pop_front();
      I u=H[0][x&2047],v=H[1][x>>11&1023],w=H[2][x>>21&1023],y=H[3][x>>31&1023],l=H[4][x>>41&1023];
      for(I b=u|v|w|y|l;b;b&=b-1){
        int i=low(b);
        U Y=x^step[i][(u>>i&1)|((v>>i&1)<<1)|((w>>i&1)<<2)|((y>>i&1)<<3)|((l>>i&1)<<4)];
        U c=hash(Y);codes[z]=c;states[z++]=Y;
        __builtin_prefetch(pool+4*(c&mod),1,1);
        if(z==B)flush();
      }
    }
    flush();total+=q.size();
    cout<<t<<" "<<q.size()<<" "<<total<<" "<<extra.size()<<" "<<(goal<999?goal:0)<<endl;
    if(goal<999||total>1450000000)break;
  }
 }
};
int main(int argc,char**argv){Packed p("J?AA@AOU@I?");p.run(1181,atoi(argv[1]),atoi(argv[2]));}
