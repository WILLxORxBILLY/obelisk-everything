from pathlib import Path
s=Path('cost.h').read_text().replace('#include "fibres.h"','#include "viability.h"')
s=s.replace(' abort();',' assert(h.count()==2);return I(s.count())*(W+minCost);').replace('I terminal','I minCost;I terminal').replace(' for(int f=0;f<12096;f++)terminal',' minCost=*min_element(bias,bias+N);assert(*max_element(bias,bias+N)-minCost<W);\n for(int f=0;f<12096;f++)terminal')
s=s.replace(' normalize(s,h,f);\n U k',' U k').replace(' if(n==1)',' if(n==1&&r>=2)').replace(' if(b&&cost>w)',' if(r>0&&b&&cost>w)').replace('       I l=m+lowerPrice(s,h,g);','       I l=m+lowerPrice(s,h,g);\n       if(r==1&&l<cost&&!feasible(s,h,g,b-1))continue;')
s=s.replace(' I w=lowerPrice(s,h,f);',' if(r<2&&!feasible(s,h,f,b)){pay[k]={BIG,0};return BIG;}\n I w=lowerPrice(s,h,f);')
Path('trial-hybrid.h').write_text(s)
