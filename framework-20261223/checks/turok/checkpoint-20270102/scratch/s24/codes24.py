"""The nine 24-place spaces of bits (doubly even, self-dual), reached from one of them by the record's turn  x -> x + B(x,a)a.
B(x,a) = parity of the overlap.  A turn keeps the rule 'every weight is a multiple of 4' when a has weight 2 mod 4."""
import numpy as np, itertools, math, json
from fractions import Fraction as F
rng=np.random.default_rng(1); pc=np.array([bin(i).count('1') for i in range(1<<12)],np.uint8); wt=lambda v:pc[v&4095]+pc[(v>>12)&4095]
def span(B):
    v=np.zeros(1,np.int64)
    for b in B: v=np.concatenate([v,v^b])
    return v
def basis(vs):
    piv={}
    for v in vs:
        v=int(v)
        while v and (h:=v.bit_length()) in piv: v^=piv[h]
        if v: piv[v.bit_length()]=v
    return list(piv.values())
def name(words):
    t=words[wt(words)==4]; comp=[]
    for w in map(int,t):
        hit=[c for c in comp if c[0]&w]; m=w;n=1
        for c in hit: m|=c[0]; n+=c[1]; comp.remove(c)
        comp.append((m,n))
    out=[]
    for m,n in comp:
        k=bin(m).count('1'); out.append({(7,7):'e7',(8,14):'e8'}.get((k,n)) or ('d%d'%k if n==math.comb(k//2,2) else '?%d,%d'%(k,n)))
    return ' '.join(sorted(out,key=lambda s:(-int(s[1:]),s))) or 'golay',len(t)
def main():
    h8=[0b11110000,0b11001100,0b10101010,0b11111111]; start=[b<<(8*i) for i in range(3) for b in h8]
    FULL=(1<<24)-1; seen={}; todo=[start]; turn_ok=True
    def turn(B,a): return [b^a if wt(np.int64(b&a))&1 else b for b in B]
    while todo:
        B=todo.pop(); W=span(B); nm,a4=name(W)
        if nm in seen: continue
        # every other space that shares half the words with this one: one for each half that holds the all-ones word
        # a word a of weight 2 mod 4 picks a half (overlap even) and its turn gives the other space
        halves={}; tries=0
        Bn=basis([FULL]+B); assert len(Bn)==12
        row={}; first={}
        while len(halves)<2047:
            a=rng.integers(0,1<<24,4096); a=a[wt(a)%4==2]
            par=np.zeros(len(a),np.int64)
            for i,b in enumerate(Bn): par|=(wt(a&b).astype(np.int64)&1)<<i
            for p,x in zip(par.tolist(),a.tolist()):
                if p and p not in halves: halves[p]=x
            tries+=1; assert tries<400
        for p,x in halves.items():
            N=turn(Bn,x); WN=span(N); assert (wt(WN)%4==0).all(); k=name(WN)[0]; row[k]=row.get(k,0)+1; first.setdefault(k,N)
        seen[nm]=dict(A4=a4,row=row,B=[int(b) for b in B]); todo+=[b for k,b in first.items() if k not in seen]
    order=sorted(seen,key=lambda k:(-seen[k]['A4'],k)); n=len(order); print('spaces reached by turns from one of them:',n)
    K=[[seen[a]['row'].get(b,0) for b in order] for a in order]
    for a,r in zip(order,K): print('%-14s words of weight 4: %2d   one turn away: %s'%(a,seen[a]['A4'],r))
    # labelled copies: detailed balance  M_a K_ab = M_b K_ba
    M={order[0]:F(1)}
    while len(M)<n:
        for i,a in enumerate(order):
            for j,b in enumerate(order):
                if a in M and b not in M and K[i][j]: M[b]=M[a]*F(K[i][j],K[j][i])
    assert all(M[a]*K[i][j]==M[b]*K[j][i] for i,a in enumerate(order) for j,b in enumerate(order))
    tot=2*math.prod(2**i+1 for i in range(1,11)); s=sum(M.values()); L={a:M[a]*tot/s for a in order}
    print('balance holds for every pair; golay copies = 24!/|M24|:',L['golay']==F(math.factorial(24),244823040),'; all counts whole:',all(v.denominator==1 for v in L.values()))
    for a in order: print('   %-14s copies %.4e  share %.4f  symmetries %d'%(a,float(L[a]),float(L[a]/tot),math.factorial(24)/L[a]))
    ev=np.sort(np.linalg.eigvals(np.array(K,float)).real)[::-1]; print('turn table, fixed numbers:',np.round(ev,6).tolist())
    json.dump({a:seen[a]|{'copies':int(L[a])} for a in order},open('codes.tmp','w')); import os; os.replace('codes.tmp','codes.json')
if __name__=='__main__': main()
