#include <cstdio>
#include <string>
#include <cstdint>
using namespace std;
// Test just entry (0,0) on hidden input e0, unused bit zero.
using u=uint64_t;
struct M{u a,b,c,d;};
constexpr M A[]={{21,7,13,8},{11,2,53,29},{5,16,9,7},{3,9,12,41}};
constexpr char alphabet[]="xXyYzZ";
struct S{
 u a[4]={1,1,1,1},c[4]={};
 S step(int l,int report,int pair)const{
 S r;int t=l/2;
 for(int j=0;j<4;j++){
 int h=t==pair?0:t<pair?(t==0?j/2:j%2):(t==1?j/2:j%2);
 auto m=A[2*((report>>t)&1)+(h^(l%2))];
 r.a[j]=m.a*a[j]+m.b*c[j];r.c[j]=m.c*a[j]+m.d*c[j];}
 return r;}
 bool hit()const{return a[0]+a[3]==a[1]+a[2];}
};
char w[18];u visits[18];
template<int omit> void visit(S st,int n,int report,int seen){
 ++visits[n];
 if(seen==3 && st.hit()){printf("%d %d %.*s\n",report,omit,n,w);return;}
 if(n==14)return;
 for(int i=0;i<min(6,2*seen+1);i++){
 w[n]=alphabet[i];visit<omit>(st.step(i,report,omit),n+1,report,max(seen,1+i/2));}}
int main(){
 // first x and y have distinct reports 0,1
 for(int report:{2,6}){
 visit<1>(S{},0,report,0);visit<0>(S{},0,report,0);
 // omit z separately as a split pair, by Split.md
 }
 for(int i=0;i<=14;++i)fprintf(stderr,"%d %llu\n",i,(unsigned long long)visits[i]);
}
