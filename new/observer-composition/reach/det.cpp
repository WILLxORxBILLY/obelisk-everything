// Modular residues of positive-definite integer determinants.
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
U power(U a,U n,U p) {
    U v=1;while(n){if(n&1)v=v*a%p;n>>=1;a=a*a%p;}return v;
}
int main(){
    ios::sync_with_stdio(false);
    int n,m;
    while(cin>>n>>m){
        vector<U> primes(m);for(auto &p:primes)cin>>p;
        vector<int> src(n*n);for(auto &x:src)cin>>x;
        // LDL^T upper triangle. Skip primes for which a leading minor vanishes.
        for(auto p:primes){
            vector<U> data;
            data.reserve(n*n);
            for(int x:src)data.push_back(x<0?p-unsigned(-x):unsigned(x));
            U d=1;
            for(int k=0;k<n;k++){
                U *row=data.data()+k*n;
                d=d*row[k]%p;
                if(!d)break;
                U inv=power(row[k],p-2,p);
                for(int i=k+1;i<n;i++)if(row[i]){
                    U c=(p-row[i])*inv%p;
                    U *r=data.data()+i*n;
                    for(int j=i;j<n;j++)r[j]=(r[j]+c*row[j])%p;
                }
            }
            cout<<d<<" ";
        }
        cout<<endl;
    }
}
