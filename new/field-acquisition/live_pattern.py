"""Execute a historical online policy on actual announced row masks."""
from pathlib import Path
from tailgame import pivots,targets
from ordered import *
from bridge import OLD

class Live:
    def __init__(self,b):
        self.S,self.F=pivots(b)
        self.b=b
        self.buf=Path('policy'+str(b)+'.bin').read_bytes()
        self.rows=[b]
        self.duals=[b&-b]
        self.K=[1]
        self.M=eye(6)
        self.index=0
        self.i=0
        self.path=None

    def step(self,a):
        """Submit one row. The final extra step must be the fixed sensor."""
        if not 0<a<64 or self.i>10:raise ValueError('unexpected request')
        i=self.i
        if i<10 and self.F[i]>len(self.K):
            j=len(self.K)
            bits=pack(dot(a,v) for v in self.duals)
            fresh=a^row(bits,self.rows)
            if not fresh:raise ValueError('announced generator is dependent')
            self.rows.append(fresh)
            self.duals.append(solve(self.rows,[0]*j+[1]))
            self.K.append((1<<j)|bits)
            self.index|=bits<<(j*(j-1)//2)
        expected=row(row(self.S[(i+1)%11],self.K),self.rows)
        if a!=expected:raise ValueError('violated public dependency')
        base=8*self.index
        if i<5:
            # Index uses zero fill for digits not disclosed yet.
            v=self.buf[base+i]
            d=row(self.S[i]^self.S[i+1],self.K)
            N=plus(self.M,outer(v,d,6))
        else:
            if i==5:
                D=[row(x,self.K) for x in edge(self.S)[5:]]
                self.path=targets(self.M,D,self.buf[base+5:base+8])
            N=self.path[i-4]
        ops=factor(self.M,N)
        # On early prefixes the actor coordinates are supported on known pivots.
        assert all(max(u,v)<1<<len(self.K) for u,v in ops)
        physical=[(row(u,self.rows),row(v,self.duals)) for u,v in ops]
        self.M=N
        self.i+=1
        return physical

def execute(b,requests):
    machine=Live(b)
    masks=[b,*requests,b]
    blocks=[machine.step(a) for a in masks[1:]]
    return dict(sensor=b,n=6,masks=masks,blocks=blocks,turns=2*sum(map(len,blocks)),
                index=machine.index)
if __name__=='__main__':
    print(json.dumps([execute(b,OLD) for b in (2,63)],indent=2))
