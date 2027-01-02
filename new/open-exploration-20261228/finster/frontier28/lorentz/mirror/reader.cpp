// Standalone fixed-point bisection proof. No ledger or floating-point input.
// g++ -std=c++17 -O3 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all reader.cpp -o reader
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
using Z=std::int64_t;
using Point=std::array<Z,5>;
constexpr Z Q=10000000,P=50; // p runs over [0,12/50]
Z up(Z a,Z b){ return a/b+(a%b!=0); }
Z plus(Z x){return x>0?x:0;}
Z cost(Z c,Z t){ c=plus(c);return up(c*c,16*(Q+t)); }
constexpr int levels=12;
constexpr Z B=100*(Z(1)<<levels);
constexpr Z limit=Q*5/8-100; // stricter by 1e-5
struct Group{
    int n=0;
    Z s=0, t[5]{},h[5]{},h0=0,d[5]{};
    Z upper() const {
        // d_i <= Q*(200/49+40/7*s_R*s_i), h_i >= Q*(1.88-.42*s_i^2).
        // The neighbors' positive-part squares are convex in p. Use the chord
        // of their endpoint upper bounds and keep the central quadratic.
        Z ans=0,prev=0;
        const Z k=4*(Q+s);
        for(Z j=0;j<=12;++j){
            Z sum=0;
            for(int i=0;i<n;++i) sum+=cost(h[i]-d[i]*j/P,t[i]);
            Z val=P*P*sum+j*(P*h0-k*j); // units 1/(P^2 Q)
            ans=std::max(ans,val);
            if(j){
                // Local x in [0,1] on this interval. Maximize prev+b*x-k*x^2.
                Z b=val-prev+k;
                if(0<b && b<2*k) ans=std::max(ans,prev+up(b*b,4*k));
            }
            prev=val;
        }
        return up(ans,P*P);
    }
};
struct Affine{
    Point coeff{};
    Z constant=0;
    int group=-1;
};
template<bool two>struct Proof{
    // Coordinates of x in units 1/(K B), where B=100*4096.
    // Single: total and 4 gaps. Double: x0, total of x1..x4 and 3 gaps.
    // All blocks of ordered coordinates use increasing order.
    static constexpr int K=two?4:5, R=two?2:1;
    static constexpr Z base=K*B;
    Point lo{},hi{},factor{};
    Affine rows[16]{};
    Z count[5]{}, max_upper=0;
    int deepest=0;
    Proof(){
        lo[0]=two?-58:-130;
        hi[0]=two?58:60;
        if(two)hi[1]=116;
        for(int i=R;i<5;++i) hi[i]=82;
        for(int i=0;i<5;++i){
            factor[i]=(hi[i]-lo[i])*(Z(1)<<levels);
            lo[i]*=Z(1)<<levels;
            hi[i]*=Z(1)<<levels;
        }
        // Cauchy gives gap <= sqrt(2/3), total >= -sqrt(5/3),
        // |x0|<=sqrt(1/3), four-coordinate total <= sqrt(4/3).
        // Reflection (+...+) imposes total <= 3/5 for the single case.
        const auto zero=[](int i){return i==0;};
        int cnt=0;
        for(int w=0;w<32;++w){
            if(__builtin_popcount(w)%2) continue;
            int pos=cnt++;
            if(w==30 && two) pos=1;
            else if(pos>0 && two) ++pos;
            Affine &a=rows[pos];
            bool mirror=pos<R;
            a.constant=(mirror?3:7)*base;
            for(int i=0;i<5;++i){
                Z c=(mirror?-5:7)*(1-2*((w>>i)&1));
                if(two && zero(i)){a.coeff[0]+=4*c;continue;}
                a.coeff[two?1:0]+=c;
                for(int k=1;k<K;++k)
                    a.coeff[k+int(two)]+=c*(k-K*int(i-int(two)<k));
            }
            if(!mirror){
                if(__builtin_popcount(w)==4)a.group=0;
                if(two && __builtin_popcount(w^30)==4)a.group=1;
            }
        }
    }
    Z norm_bound() const{
        // Sum x_i^2 = block_total^2/K + sum_{i<j}(x_i-x_j)^2/K
        // (+ x0^2 if double). Differences are sums of nonnegative gaps.
        auto mindist=[this](int i){return std::max(lo[i],plus(-hi[i]));};
        Z t=mindist(int(two)),u=two?mindist(0):0;
        Z q=t*t+K*u*u;
        for(int i=0;i<K;++i){
            Z dif=0;
            for(int j=i+1;j<K;++j){
                dif+=lo[j+int(two)];
                q+=dif*dif;
            }
        }
        return K*q; // units base^-2
    }
    int test(){
        Z W=base*base-3*norm_bound();
        if(W<=0)return 1;
        const Z den=98*W;
        Z y[16];
        for(int i=0;i<16;++i){
            const Affine &a=rows[i];
            Z l=a.constant,u=l;
            for(int j=0;j<5;++j){
                Z c=a.coeff[j], low=c*lo[j], high=c*hi[j];
                l+=std::min(low,high);
                u+=std::max(low,high);
            }
            if(u<0)return 2;
            y[i]=plus(l); // s_i >= sqrt(3/(98 W))*y[i] on admissible points
        }
        auto scale=[den](Z z)->Z{
            // lower bounds for s_i^2 and s_i*s_R. Truncate at 5 from above.
            if(z>=2*den) return 5*Q;
            return std::min<Z>(5*Q,Z((__int128(z)*(3*Q))/den));
        };
        Z plain=0,indep=0;
        Group g[R]{};
        for(int i=0;i<16;++i){
            Z t=scale(y[i]*y[i]);
            Z h=188*Q/100-42*t/100;
            Z f=cost(h,t);
            indep+=f;
            if(i<R){g[i].s=t;g[i].h0=h;continue;}
            int r=rows[i].group;
            if(r<0){plain+=f;continue;}
            Group &a=g[r];int j=a.n++;
            a.t[j]=t;a.h[j]=h;
            a.d[j]=200*Q/49+(40*scale(y[i]*y[r]))/7;
        }
        if(indep<limit){max_upper=std::max(indep,max_upper);return 3;}
        if(plain>=limit)return 0;
        for(int i=0;i<R;++i){
            plain+=g[i].upper();
            if(plain>=limit)return 0;
        }
        max_upper=std::max(max_upper,plain);
        return 4;
    }
    void visit(int depth){
        auto t=test();++count[t];
        if(t){deepest=std::max(depth,deepest);return;}
        int j=0;
        for(int i=1;i<5;++i)
            if((hi[i]-lo[i])*factor[j]>(hi[j]-lo[j])*factor[i]) j=i;
        Z l=lo[j],h=hi[j],mid=(h+l)/2;
        if((h-l)%2 || mid<=l || mid>=h){
            std::fprintf(stderr,"unresolved at %d\n",depth);std::exit(1);
        }
        hi[j]=mid;visit(depth+1);hi[j]=h;
        lo[j]=mid;visit(depth+1);lo[j]=l;
    }
    void run(){
        visit(0);
        if(count[0]+1!=count[1]+count[2]+count[3]+count[4])std::abort();
        std::printf("reflections %d depth %d split %ld ball %ld sign %ld separate %ld chord %ld max %ld/%ld\n",R,deepest,count[0],count[1],count[2],count[3],count[4],max_upper,Q);
        std::fflush(stdout);
    }
};
int main(){Proof<false>().run();Proof<true>().run();}
