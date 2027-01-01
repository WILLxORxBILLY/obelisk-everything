from late import *
from lanes import Lanes
class Shuffle(EarlyMask):
    policy=3
    term=Lanes.term
    indices=Lanes.indices
    def compile(self,name,g,view=lower):
        self.blocks=view(g)[0];self.cache={}
        return super().compile(name,g,view)
    def linear(self,rows,inputs):
        terms=[];tail=[]
        for offset,width,u in inputs:
            if offset in (0,32) and self.policy&(1<<(offset//32)):
                if any((r>>offset)&0xffffffff for r in rows):terms.append(self.term(rows,offset//32))
            else:tail.append((offset,width,u))
        if tail:
            if len(inputs)>=6 and inputs[-1][0]>150:
                terms.extend([Early.linear(self,rows,tail[:-1]),Early.linear(self,rows,tail[-1:])])
            else:terms.append(Early.linear(self,rows,tail))
        return self.xor(terms)
class Low(Shuffle):policy=1
class High(Shuffle):policy=2
def unit(programs):
    body=['#include <immintrin.h>','typedef __m512i V;'];names=[];plans={}
    for k,(cls,g) in programs.items():
        s,info=narrow(cls,k,g);names.append(k);body.append(s);plans[k]=info
    body.extend(['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT '+str(len(names)),'static fn fs[COUNT]={'+','.join(names)+'};'])
    return names,'\n'.join(body)+'\n',plans
def pilot(classes):
    g=readnet('third/g1/net.json')
    programs={'prior':(EarlyMask,readnet('../discovery-care/finals/ext3/net.json'))}
    programs.update({cls.__name__:(cls,g) for cls in classes})
    measure({},[],Path(os.environ['OUT']),lambda a,b:unit(programs))
if __name__=='__main__':pilot([EarlyMask,Low,High,Shuffle])
