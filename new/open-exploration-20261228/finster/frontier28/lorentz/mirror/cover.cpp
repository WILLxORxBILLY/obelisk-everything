// A whole box is accepted only on the strength of integer lower bounds.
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
int check(Box a,int e){
    I m=I(1)<<e,N=5*m,t=-7*m+10*a[0],v=t+10;
    I X[5]={}, W=5*sq(N)-3*sq(std::clamp(I(0),t,v));
    for(int i=0;i<5;i++){
        for(int j=1;j<5;j++) X[i]+=(j-5*(j>i))*a[j];
        W-=15*sq(X[i]);
    }
    if(W<=0)return 1;
    I den=490*W, R=pos(15*N-25*v);
    auto scaled=[den](I x){return std::min(5*Q,I((__int128(3)*Q*x)/den));};
    I s=scaled(sq(R)),H=cap(s),A=4*(Q+s),B=625*Q/1000-fee;
    I hs[5],ds[5],cs[5],b=0;
    for(int i=0;i<5;i++){
        if(5*N-3*t+10*X[i]+5*i*(i+1)<0)return 1;
        I p=7*pos(5*N-3*v+10*X[i]-5*(4-i)*(5-i));
        ds[i]=scaled(sq(p));
        hs[i]=cap(ds[i]);
        cs[i]=200*Q/49+40*scaled(p*R)/7;
        b+=f(hs[i],ds[i]);
        for(int j=0;j<i;j++){
            I y=5*N+t-10*(X[i]+X[j]),u=0,l=0;
            for(int k=1;k<5;k++){
                I c=2*k-5*((k>i)+(k>j));u+=pos(c);l+=pos(-c);
            }
            if(y+10*(1+l)<0)return 1;
            I r=scaled(sq(7*pos(y-10*u)));
            B-=f(cap(r),r);
        }
    }
    if(B<=b)return 0;
    if(B>b+f(H,s))return 2;
    I L=2500*(B-b);
    for(I j=1;j<=12;j++){
        I y=B;
        for(int i=0;i<5;i++)y-=f(hs[i]-cs[i]*j/50,ds[i]);
        I U=2500*y-50*j*H+j*j*A;
        if(U<=0)return 0;
        I h=A+L-U;
        if(0<h && h<2*A && __int128(4)*A*L<=__int128(h)*h)return 0;
        L=U;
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
