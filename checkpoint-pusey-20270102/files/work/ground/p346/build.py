import textwrap
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
pl=open(G+'p346/place.py').read(); rm=open(G+'p346/room.py').read(); b=open(G+'keep330/BendScan.py').read()
i=b.index('    nm,J,st,B,X,K'); j=b.index("    links=[(a,b) for a in range(5,N2)",i); setup=textwrap.dedent(b[i:j])
body=pl[pl.index('T3=ends[4]-ends[3]'):pl.index("if __name__=='__main__':")]; body=r(body,"def run(a):","def joined(a):"); c=body.index('vec={}'); d=body.index('def past(n,rng):'); body=body[:c]+body[d:]
room=rm[rm.index('def steps(s):'):rm.index('for s,ns,R in ((3')]
room=r(room,"def run(s,ns,R,seed=346):\n    rng=np.random.default_rng(seed)","def room(a):\n    s,ns,R=a; rng=np.random.default_rng(346)"); room=r(room,"    print('side',s,","    return ('side',s,"); room=r(room,",out,flush=True)",",out)")
head='''"""Places in a past, and room in the start (CHAIN step 346; after Ellis's run 85 and a question of the framework session). Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
1. Two linked pairs. Links of depth 4 between the 3,568 things of depth 3, in the past of single things by lot. "Round a link" is taken as joined to both ends by an act in this past, and not as other to both ends. Rings of four with one twin on every link, the sum of their signs, and how alike the sums are for two links whose ends have the same two meanings. And the part of all pairs of places that are within two steps of joining.
2. A start with room: points on a closed net of side s in three directions, one start thing for each link. A thing is [u, v] with u from a to b and v from b to c, a not c; it means its two ends (run 85, two_ends). Things of depth n are drawn evenly: numbers by depth and ends from the exact recursion, both makers of the depth just before. How often does one thing use each start link that it uses at all? All seeds fixed."""
import os, sys, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
'''
main='''if __name__=='__main__':
    with Pool(4) as Po:
        print('1. joined to both ends: (depth, part of the pairs of places joined, things joined to both ends, own rings round a link, root mean square of the bend, two links with the same meanings at their ends: mean product over mean square, pairs of places within two steps)')
        for n,R in ((20,4),(22,4),(23,8),(24,12),(25,8),(26,8),(27,4)):
            o=Po.map(joined,[(n,1000*n+q) for q in range(R)]); s2=[];cr=[];N=[];C=[]
            for _,_,out,_ in o:
                for row in out: x=np.array(row); N+=list(x[:,1]); C+=list(x[:,2]); s2+=list(x[:,0]**2); cr+=[x[a,0]*x[b,0] for a in range(len(x)) for b in range(a)]
            print('  ',(n,round(float(np.mean([x[1] for x in o])),3),round(float(np.mean(C)),1),round(float(np.mean(N)),1),round(math.sqrt(np.mean(s2)),1),round(float(np.mean(cr)/np.mean(s2)),2) if np.mean(s2)>.1 else None,round(float(np.mean([x[3] for x in o])),2)))
        print('2. a start with room')
        for x in Po.imap(room,[(3,(4,6,8,10,12),12),(5,(4,6,8,10,12),8),(8,(4,6,8,10,12),4),(10,(6,8,10,11),3)]): print('  ',*x)
'''
open(G+'p346/PlaceScan.py','w').write(head+setup+body+room+main)
