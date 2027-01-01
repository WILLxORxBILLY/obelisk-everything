#pragma once
#include <algorithm>
#include <array>
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
using U=uint64_t;
typedef U Vec __attribute__((vector_size(32)));
Vec V[12], T[47], L[4096];
int top(Vec v){
 for(int j=3;j>=0;--j)if(v[j])return 64*j+63-__builtin_clzll(v[j]);
 return -1;
}
struct Basis{
 Vec v[231]; U mask[231],ker[64];int n=0,l=0,piv[231]; bool used[231]={};
 U reduce(Vec &z,U m=0)const{
  int p;
  while((p=top(z))>=0&&used[p]){z^=v[p];m^=mask[p];}
  return m;
 }
 void add(Vec z,U m=0){
  m=reduce(z,m);
  int p=top(z);
  if(p<0){if(m){assert(l<64);ker[l++]=m;}return;}
  used[p]=true;piv[n++]=p;v[p]=z;mask[p]=m;
 }
 void back(int count,int nulls){
  while(n>count)used[piv[--n]]=false;
  l=nulls;
 }
 int order[231];
 void prepareOrder(){int i=0;for(int p=230;p>=0;--p)if(used[p])order[i++]=p;assert(i==n);}
 Vec full(Vec z)const{
  for(int i=0;i<n;++i){int p=order[i];if(z[p/64]>>(p%64)&1)z^=v[p];}
  return z;
 }
};
