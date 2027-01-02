from pathlib import Path
def parent(f):return Path('../discovery-exact',f).read_text()
s=parent('hybrid.h').replace('#include "viability.h"','#include "../discovery-exact/viability.h"')
s=s.replace('int f,int b){\n if(distK[f]>b)','int f,int b,int t){\n int left=min(t,b);\n if(distK[f]>left)').replace('if(b<4&&!room(s,h,f,b))','if(left<4&&!room(s,h,f,left))').replace('indexKey(s,h,f,0,b)','indexKey(s,h,f,t,b)').replace('w<(b+1)*W','w<(left+1)*W').replace('paid(s,grow(h,x),f,b)','paid(s,grow(h,x),f,b,t)').replace('paid(s^p,h,f,b-1)','paid(s^p,h,f,b-1,t)').replace('paid(p,grow(h,x),f,b)','paid(p,grow(h,x),f,b,t)').replace('r>0&&b&&','r>0&&left&&').replace('distK[g]>=b','distK[g]>=left').replace('paid(s,h,chart[f].to[j],b-1)','paid(s,h,chart[f].to[j],b-1,t-1)')
Path('seven.h').write_text(s)
s=parent('target.h').replace('hybrid.h','seven.h').replace('paid(o.s,zero,d,17-o.k)','paid(o.s,zero,d,17-o.k,4)')
Path('cut.h').write_text(s)
s=parent('policy.cpp').replace('target.h','cut.h').replace('int f,int b){','int f,int b,int t){').replace('paid(s,h,f,b)','paid(s,h,f,b,t)').replace('indexKey(s,h,f,0,b)','indexKey(s,h,f,t,b)').replace('chart[f].to[j],b-1)','chart[f].to[j],b-1,t-1)').replace('printTree(s^p,h,f,b-1)','printTree(s^p,h,f,b-1,t)').replace('printTree(p,grow(h,x),f,b)','printTree(p,grow(h,x),f,b,t)').replace('chart[f].to[-x-1],b-1)','chart[f].to[-x-1],b-1,t-1)').replace('int x,f,b;S s;','int x,f,b,t;S s;').replace('x,j,b,p','x,j,b,7-i,p').replace('zero,x),j,b)','zero,x),j,b,7-i)').replace('-1-a,j,b,s','-1-a,j,b,7-i,s').replace('zero,path.back(),b)','zero,path.back(),b,8-int(path.size()))').replace('step.f,step.b)','step.f,step.b,step.t)').replace('    assert(v<BIG);','    if(v>=BIG){cerr<<"unresolved "<<f<<endl;abort();}')
Path('policy.cpp').write_text(s)
