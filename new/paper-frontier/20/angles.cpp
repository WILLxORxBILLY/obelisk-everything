// Only integer row operations. A zero row gives a necessary binary condition.
// No floating point, division of circle-valued equations, or modular pivot test.
#include <algorithm>
#include <cstdlib>
#include <cstdint>
using namespace std;
extern "C" int reduce_angles(int m,int n,int32_t *mat,uint32_t *flags){
    for(int i=0;i<m;){
        int p=-1,q=-1,best=INT32_MAX,weight=INT32_MAX;
        for(int j=i;j<m;j++){
            int32_t *r=mat+j*n;
            int ct=0,idx=-1,b=INT32_MAX;
            for(int k=0;k<n;k++)if(r[k]){
                ct++;
                if(abs(r[k])<b)idx=k,b=abs(r[k]);
            }
            if(idx>=0&&(b<best || (b==best&&ct<weight)))p=j,q=idx,best=b,weight=ct;
            if(best==1&&weight<=2)break;
        }
        if(p<0)return i;
        if(i!=p){swap_ranges(mat+i*n,mat+(i+1)*n,mat+p*n);swap(flags[i],flags[p]);}
        int32_t *r=mat+i*n;
        bool clear=true;
        for(int j=i+1;j<m;j++){
            int32_t *z=mat+j*n;
            if(!z[q])continue;
            int64_t d=z[q]/r[q];
            for(int k=0;k<n;k++){
                int64_t v=z[k]-d*r[k];
                if(v>100000000 || v< -100000000)return -1;
                z[k]=int32_t(v);
            }
            flags[j]^=(d&1)*flags[i];
            if(z[q])clear=false;
        }
        if(clear)i++;
    }
    return m;
}
