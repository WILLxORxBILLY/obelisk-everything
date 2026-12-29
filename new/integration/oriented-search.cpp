#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <cassert>
using namespace std;
const int N=40320*128;
int x[8]={0,2,4,6,0,0,0,2}, y[8]={1,3,5,7,2,2,4,6};
int perm[40320][8], signs[128][8],P[40320][8];
int rankp(array<int,8> t) {
 int j=0;
 for(int i=0;i<8;i++){
 int v=0;for(int k=i+1;k<8;k++)v+=t[k]<t[i];
 j=j*(8-i)+v;}
 return j;
}
void init(){
 array<int,8> a={0,1,2,3,4,5,6,7};
 int j=0;do{
 for(int i=0;i<8;i++){
 P[j][i]=a[i];
 swap(a[x[i]],a[y[i]]);perm[j][i]=rankp(a);swap(a[x[i]],a[y[i]]);
 }
 j++;
 }while(next_permutation(a.begin(),a.end()));
 for(int i=0;i<128;i++)for(int k=0;k<8;k++){
 int b=i|(__builtin_parity(i)<<7);
 int m=((b>>x[k])^(b>>y[k])^(k==5))&1;
 signs[i][k]=(b^(m<<x[k])^(m<<y[k]))&127;
 }
}
int go(int s,int k){return perm[s>>7][k]*128+signs[s&127][k];}
int dista[N];unsigned long long num[N];
vector<int> bfs(){
 vector<int> q={0};num[0]=1;
 for(int i=0;i<(int)q.size();i++){
 int t=q[i];
 for(int k=0;k<8;k++){
 int v=go(t,k);
 if(!dista[v]&&v){dista[v]=dista[t]+1;q.push_back(v);}
 if(dista[v]==dista[t]+1)num[v]+=num[t];
 }}
 assert(q.size()==N);
 return q;
}
// Connector maps the sites after the left prefix to the sites after
// the right prefix with the required signs. Multiplication on the other
// side uses the inverse table. No queue cutoff except total length.
int inv[N], bank[40320][8],target[6],bound;
int seenBy[40320][6],inter[8];
long long nodes[90];
struct pending{
 int s[6]={}; // sign = owner, absolute value = length
 int a[6]={}; // first index
 char letters[6][64]={};
 bool extend(int side,int mask,int k){
    for(int i=0;i<6;i++) if(mask>>i&1){
       if(s[i]*side<0){
           if(letters[i][a[i]]!=k)return false;
           a[i]++;
       }else letters[i][a[i]+abs(s[i])]=k;
       s[i]+=side;
    }
    return true;
 }
};
string leftw,rightw;
void initInv(){
 for(int p=0;p<40320;p++){
   array<int,8> q;
   for(int j=0;j<8;j++)q[P[p][j]]=j;
   int r=rankp(q);
   for(int m=0;m<128;m++){
      int b=m|(__builtin_parity(m)<<7);
      int c=0;for(int j=0;j<8;j++)c|=((b>>j)&1)<<P[p][j];
      inv[p*128+m]=r*128+(c&127);
   }
 }
 for(int i=0;i<N;i++)assert(inv[inv[i]]==i && dista[inv[i]]==dista[i]);
}
void initBank(){
 for(int k=0;k<8;k++){
    inter[k]=0;
    for(int j=0;j<8;j++)
      if(__builtin_parity(((1<<x[k])|(1<<y[k]))&((1<<x[j])|(1<<y[j]))))inter[k]|=1<<j;
 }
 for(auto &row:seenBy)for(auto &entry:row)entry=0;
 for(int p=0;p<40320;p++)for(int k=0;k<8;k++){
   int m=0;
   for(int j=0;j<6;j++)
      m|=__builtin_parity(target[j]&((1<<P[p][x[k]])|(1<<P[p][y[k]])))<<j;
   assert(m);
   bank[p][k]=m;
   for(int j=0;j<6;j++)if(m>>j&1)seenBy[p][j]|=1<<k;
 }
}
void recurse(int L,int R,int t,int rem,const pending& z,int forbidL=0,int forbidR=0){
   nodes[bound-rem]++;
   int ahead=0,behind=0,la=0,lb=0;
   for(int i=0;i<6;i++){
      ahead+=z.s[i]>0;behind+=z.s[i]<0;
      la=max(la,z.s[i]);lb=max(lb,-z.s[i]);
   }
   if(la+lb>rem)return;
   if(!ahead&&!behind&&!t){
      cout<<"FOUND "<<leftw<<" "<<rightw<<endl;exit(1);
   }
   if(!rem)return;
   // Any outstanding list forces a further command on its lagging
   // side. With no outstanding lists both must stop or both continue.
   int okL=255^forbidL,okR=255^forbidR;
   for(int i=0;i<6;i++){
     if(z.s[i]>0)okR&=~seenBy[R][i]|(1<<z.letters[i][z.a[i]]);
     if(z.s[i]<0)okL&=~seenBy[L][i]|(1<<z.letters[i][z.a[i]]);
   }
   if((ahead&&!okR)||(behind&&!okL))return;
   int side=(!behind&&ahead)?-1:(!ahead&&behind)?1:
        (__builtin_popcount(okL)<=__builtin_popcount(okR)?1:-1);
   int p=side==1?L:R;
   int choices=side==1?okL:okR;
   while(choices){
      int k=__builtin_ctz(choices); choices&=choices-1;
      if(rem==bound){
         // A shortest witness over all placements has no removable
         // first letter. A noncommuting command must be able to precede
         // its match without being seen on its reporting channels.
         int allowed=inter[k];
         for(int j=0;j<6;j++)if((bank[p][k]>>j)&1)allowed&=~seenBy[p][j];
         if(!allowed)continue;
      }
      int u=side==1?inv[go(inv[t],k)]:go(t,k);
      if(dista[u]>=rem)continue;
      pending w=z;
      if(!w.extend(side,bank[p][k],k))continue;
      string& word=side==1?leftw:rightw;
      word.push_back('A'+k);
      // Carry lexicographically forbidden letters across only swaps
      // preserving every separate list. A future smaller letter that
      // can move left past this one would give a smaller word.
      int f=(side==1?forbidL:forbidR)|((1<<k)-1);
      f&=~inter[k];
      for(int j=0;j<6;j++)if(bank[p][k]>>j&1)f&=~seenBy[p][j];
      recurse(side==1?perm[L][k]:L,side==1?R:perm[R][k],u,rem-1,w,
              side==1?f:forbidL,side==1?forbidR:f);
      word.pop_back();
   }
}
int main(int argc,char** argv){
 init(); auto q=bfs();initInv();
 bound=argc>=2?stoi(argv[1]):24;
 assert(bound>=0 && bound<=60);
 cout<<q.size()<<" signed states. Diameter "<<dista[q.back()]<<endl;
 cout<<"all-sign reversal distance "<<dista[127]<<endl;
 if(argc>2 && string(argv[2])=="control"){
    // The shape 282 witness in logs/six19.txt
    int sets[]={5,17,10,40,136,160};
    copy(sets,sets+6,target);
    initBank();
    recurse(0,0,85,bound,pending{});
    cout<<"no collision within control bound"<<endl;
    return 0;
 }
 for(int type=0;type<2;type++){
   if(argc>2 && type!=stoi(argv[2]))continue;
   for(int i=0;i<6;i++)target[i]=type?((1<<(4*(i/3)))|(1<<(4*(i/3)+1+i%3))):1|(1<<(i+1));
   initBank();
   long long cumulative=0;
   for(int mask:{255}){
     if(!type && mask!=255)continue;
     if(type && mask==240)continue; // exchange the two stars
     fill(nodes,nodes+90,0);
     int cases=0;
     for(int p=0;p<40320;p++){
        // Normalize placements by permuting leaves.

        int t=0;
        array<int,8> pos;
        for(int j=0;j<8;j++){
           t|=((mask>>P[p][j])&1)<<j;
           pos[P[p][j]]=j;
        }
        // Tree automorphism simultaneously interchanges 1,3 and their arms.
        if(pos[0]==2||pos[0]==3||pos[0]>=6)continue;
        if(!type && !is_sorted(pos.begin()+1,pos.begin()+7))continue;
        if(type && (!is_sorted(pos.begin()+1,pos.begin()+4)||!is_sorted(pos.begin()+5,pos.end())))continue;
        t&=127;
        if(dista[t]>bound)continue;
        cases++;
        recurse(p,p,t,bound,pending{});
     }
     cumulative+=accumulate(nodes,nodes+90,0LL);
     cout<<type<<" mask "<<mask<<" bound "<<bound<<" placements "<<cases<<" cumulative nodes "<<cumulative<<endl;
   }
 }
}
