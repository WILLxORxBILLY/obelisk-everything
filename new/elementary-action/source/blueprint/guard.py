"""Blind three-site embedded observation. Monitor connections never follow the call."""
from phase import Tagged,code,actor
from emit import *
CASES={name:(II,1,0,mode) for name,mode in
       [('Guarded','live'),('Rewire','substitute'),('Decoy','shadow')]}
class Guard(Tagged):
    def tap(self,slot,i,dest,n):
        # Neither the requested site nor actual call target enters the scanner.
        for label in range(1,4):super().tap(8+label,label,dest,n)
def expect(name):
    frames,v=run(II)
    passed=int(name=='Guarded')
    ids=[code(t,k) for t,k in SCHEDULE]
    if name=='Rewire':ids[1]=17
    if name=='Decoy':ids[1]=0
    assert v[0]==v[1]==0
    fields=flat(v,WIDTH)+flat(ids,[10]*10)+[1,0]*10+[int(k==3) for _,k in SCHEDULE]
    fields+=[0]*60+[passed,passed,0]+bits(17*passed,10)+[0]
    return frames,v,fields,passed
def compile_case(name):return build(name,Guard,CASES,expect,actor)
if __name__=='__main__':
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS','1'))) as pool:
        for row in pool.map(lambda name:issue((name,sys.argv[1],'--record' in sys.argv),compile_case),CASES):
            print(*row,flush=True)
