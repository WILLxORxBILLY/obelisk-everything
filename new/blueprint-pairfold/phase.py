"""Native variant. Bind phase into the actual change and gate the data copy."""
from emit import *
from machine import mul
CASES={label:(BASE,0,1,mode) for label,mode in [('Tagged','live'),('Shift','shift'),('Mute','bypass')]}
def code(t,k):
    y=1+4*(t-1)
    return y+16*mul(k,y)
assert all((code(t,k)>>2&15)==(t-1)+4*k for t,k in SCHEDULE)
class Tagged(Walk):
    def __init__(self):
        super().__init__()
        self.low,self.highbit=self.word(2)
    def tick(self,last,w):
        if w>7:
            self.op(self.highbit,self.low)
            self.op(self.low,1)
        return super().tick(last,w)
    def expected(self,t,k):return code(t,k)
    def actor(self,h,mode):
        if h==10:return self.ef
        if mode=='bypass':return 0
        a=self.add(self.ef,self.to_axis(self.low,6),self.to_axis(self.highbit,7))
        if mode=='shift':self.op(a,7)
        return a
    def sample(self,h,k,r,orig):
        m=self.mark()
        ack=self.probe(self.add(r,orig),4)
        v=self.word(WIDTH[h])
        self.read_value(SCHEDULE[h][0],k,v[0])
        end=len(self.cmd)
        for d,s in enumerate(v):self.cc(DATA[h]+d,ack,s)
        self.clear(m,end)
def actor(h,mode):
    if h==10:return 17
    t,k=SCHEDULE[h]
    return 17+64*((t-1)^int(h==1 and mode=='shift'))
def expect(name):
    frames,v=run(BASE)
    passed=int(name=='Tagged')
    ids=[code(2 if h==1 and name=='Shift' else t,k) for h,(t,k) in enumerate(SCHEDULE)]
    count=[1]*10
    replies=[int(k!=1) for t,k in SCHEDULE]
    if name=='Mute':v[1]=ids[1]=count[1]=replies[1]=0
    fields=flat(v,WIDTH)+flat(ids,[10]*10)+flat(count,[2]*10)+replies+[0]*60+[passed,0,passed]+bits(33*passed,10)+[passed]
    return frames,v,fields,2*passed
def compile_case(name):return build(name,Tagged,CASES,expect,actor)
if __name__=='__main__':
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS','1'))) as pool:
        for row in pool.map(lambda name:issue((name,sys.argv[1],'--record' in sys.argv),compile_case),CASES):
            print(*row,flush=True)
