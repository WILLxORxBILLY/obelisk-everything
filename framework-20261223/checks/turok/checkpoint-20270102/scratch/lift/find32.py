"""Find the two length-32 codes (blocks d6^4 and d4^6 d8) by the same walks as walk32.py, and save their bases."""
import numpy as np, json, walk32 as wk
targets={'d6^4':('d6','d6','d6','d6'),'d4^6 d8':('d4','d4','d4','d4','d4','d4','d8')}; found={}
for seed in range(8):
    rng=np.random.default_rng(seed); e8=[0b11110000,0b11001100,0b10101010,0b11111111]; cur=[b<<(8*i) for i in range(4) for b in e8]
    for st in range(3000):
        u=int(rng.integers(1,1<<32))
        while bin(u).count('1')%4!=2: u=int(rng.integers(1,1<<32))
        nxt=wk.basis_from(wk.turn(cur,u))
        if len(nxt)!=16: continue
        cur=nxt
        if st%5==0:
            W4,pc=wk.words4(cur); k=wk.block_names(W4,32)
            for nm,t in targets.items():
                if k==t and nm not in found: found[nm]=[int(x) for x in cur]
    if len(found)==2: break
json.dump(found,open('pair32.json','w')); print('found:',sorted(found))
