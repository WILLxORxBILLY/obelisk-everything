"""Random doubly even self-dual codes of length n (random turns x -> x + (x.u) u, wt(u) = 2 mod 4, starting from e8^(n/8));
for each: A4, A8, t (ordered pairs of weight-8 words sharing 4 places), t mod 3."""
import numpy as np, random, sys, collections
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
def start(n): return [b<<(8*i) for i in range(n//8) for b in h8]
def turn(B,u): return [x^u if bin(x&u).count('1')%2 else x for x in B]
def span(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    return D
def tcount(W):
    t=0
    for i in range(0,len(W),2000): t+=int((np.bitwise_count(W[i:i+2000,None]&W[None])==4).sum())
    return t
def run(n,seed,steps=60):
    rng=random.Random(seed); B=start(n)
    for _ in range(steps):
        while True:
            u=rng.getrandbits(n)
            if bin(u).count('1')%4==2: break
        B=turn(B,u)
    D=span(B); w=np.bitwise_count(D); W=D[w==8]; t=tcount(W)
    return int((w==4).sum()),len(W),t
if __name__=='__main__':
    for n in (24,32,40,48):
        res=[run(n,1000*n+s) for s in range(12 if n<48 else 16)]
        print('length %d: t mod 3 over %d random codes: %s; (A4, A8, t) examples: %s'%(n,len(res),sorted({r[2]%3 for r in res}),res[:3]),flush=True)
