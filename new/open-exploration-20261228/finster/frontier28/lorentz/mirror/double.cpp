// Second reflected direction. Rows 1..4 sorted, nonnegative sum by symmetry.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
using I = int64_t;
using Box = std::array<I,5>;
constexpr I Q=1000000, fee=10;
constexpr I sq(I x){return x*x;}
I pos(I x){return x>0?x:0;}
I ceildiv(I a,I b){return (a+b-1)/b;}
I cap(I r){return pos(188*Q/100-42*r/100);}
I f(I h,I s){return ceildiv(sq(pos(h)),16*(Q+s));}
I counts[11][3]{},nodes=0;
I group(I s,I *d,I *c){
    I H=cap(s), A=4*(Q+s), h[4],hi=0;
    for(int i=0;i<4;i++)h[i]=cap(d[i]);
    I prev=0;
    for(I j=0;j<=12;j++){
        I v=50*j*H-j*j*A;
        for(int i=0;i<4;i++) v+=2500*f(h[i]-c[i]*j/50,d[i]);
        hi=std::max(hi,v);
        if(j>0){
            I t=A+v-prev;
            if(0<t && t<2*A)
                hi=std::max(hi,prev+ceildiv(t*t,4*A));
        }
        prev=v;
    }
    return ceildiv(hi,2500);
}
int check(Box a,int e){
    I m=I(1)<<e, N=20*m, x=24*a[0]-12*m,X=x+24, u=24*a[1],v=u+24;
    if(5*(x+u)>3*N)return 1;
    I b[4]{},W=sq(N)-3*sq(std::clamp(I(0),x,X))-3*sq(u/2);
    for(int i=0;i<4;i++){
        for(int j=1;j<4;j++) b[i]+=5*(j-4*(j>i))*a[j+1];
        W-=3*sq(b[i]);
    }
    if(W<=0)return 1;
    auto S=[W](I y){return std::min(5*Q,I((__int128(3)*Q*y)/(98*W)));};
    I B=625*Q/1000-fee;
    for(int i=0;i<4;i++)for(int j=0;j<i;j++){
        I lo=N+x-2*(b[i]+b[j]),hi=lo+24;
        for(int k=1;k<4;k++){
            I z=10*(2*k-4*((k>i)+(k>j)));
            lo-=pos(z);hi+=pos(-z);
        }
        if(hi<0)return 1;
        I r=S(sq(7*pos(lo)));
        B-=f(cap(r),r);
    }
    for(I k:{1,-1}){
        I R=pos(3*N-5*(X+(k==1?v:-u)));
        I d[4],c[4];
        for(int i=0;i<4;i++){
            I p=N-X+k*(2*b[i]-(k==1?v:u)/2),t=p+36;
            for(int j=1;j<4;j++){
                I z=k*10*(j-4*(j>i));
                p-=pos(-z);t+=pos(z);
            }
            if(t<0)return 1;
            I z=7*pos(p);
            d[i]=S(sq(z)); c[i]=200*Q/49+40*S(z*R)/7;
        }
        B-=group(S(sq(R)),d,c);
        if(B<=0)return 0;
    }
    return 3;
}
unsigned char word=0;
void visit(Box a,int e){
    if(e>10)std::abort();
    int k=check(a,e);
    word|=int(k!=0)<<(nodes%8);
    if(++nodes%8==0){putchar(word);word=0;}
    if(k){counts[e][k-1]++;return;}
    for(int mask=0;mask<32;mask++){
        Box b;
        for(int i=0;i<5;i++) b[i]=2*a[i]+((mask>>i)&1);
        visit(b,e+1);
    }
}
int main(){
    visit({},0);if(nodes%8)putchar(word);
    std::cerr<<"Nodes "<<nodes<<"   depth / outside / independent / joint\n";
    for(int e=0;e<=10;e++)std::cerr<<e<<" "<<counts[e][0]<<" "<<counts[e][1]<<" "<<counts[e][2]<<"\n";
    if(ferror(stdout))return 1;
}
