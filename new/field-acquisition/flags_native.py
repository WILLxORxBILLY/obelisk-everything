"""The same two transpositions with disjoint or simultaneous missing columns."""
from scale_native import clean,integer_check,verify,Path,json,replay
from flags import optimal_return,plan,eye,total,mul,inverse
replay.OUTPUT=Path("flags-native")
replay.OUTPUT.mkdir(exist_ok=True)
plans={}
for tag,b,Y in [('Prime',2,[1,4,8,16,32]),('Dyadic',63,[1,2,4,8,16])]:
    X=[b]+Y
    F=mul(inverse(X),[b^total(Y),Y[1],Y[0],Y[3],Y[2],Y[4]])
    for case,D,extra in [('Apart',Y,1),('Together',[Y[i] for i in (0,2,1,3,4)],2)]:
        cert=optimal_return(F,b,D)
        assert cert['extra']==extra
        frames=[eye(6)]+cert['frames']+[eye(6)]
        p=plan(6,b,frames,list(range(len(frames))),list(range(1,6)))
        p.update({key:v for key,v in cert.items() if key not in ('frames','turns')})
        p['return_turns']=cert['turns']
        assert p['turns']==2*len(p['blocks'][0])+cert['turns']
        verify(p)
        integer_check(p)
        plans[tag+case]=p
        clean(p,tag+case)
Path('flags-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
Path('flags.json').write_text(json.dumps(plans,indent=2)+'\n')
