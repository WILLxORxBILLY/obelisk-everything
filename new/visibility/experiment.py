"""Construct an optimal adaptive experiment on the entire profile space.
Only supplied probes are read. The test controller sees no target bits directly.
No copying operation is used. The external budget counts supplied equal starts.
"""
from collections import deque
from math import comb
from compile_state import row, dot, run, compile_state

def cap(d,r):
    return sum(comb(d,i) for i in range(min(r,d)+1))

def total(c,b,k,r):
    if r<1: raise ValueError("Count the original starting target in r")
    return (1<<c)*cap(b+k-c,r)-cap(k,max(0,r-b+c))+1

class Basis:
    def __init__(self):
        self.rows={}
    def extend(self,v):
        while v:
            i=v.bit_length()-1
            if i in self.rows:v ^= self.rows[i]
            else:self.rows[i]=v;return True
        return False
    def __len__(self):
        return len(self.rows)
    def copy(self):
        p=Basis();p.rows=self.rows.copy()
        return p

class Experiment:
    def __init__(self,D,turns,prods,probes):
        A,G,H=map(set,(turns,prods,probes))
        self.D=D
        self.H=tuple(sorted(H))
        self.plan=compile_state(D,A,G,H)
        rows={a:row(D,a) for a in A|G|H}
        # A basis of orbit pullbacks modulo a previously turn-stable span.
        # A second pass below starts at the complete C span.
        def orbit(roots,space):
            queue=deque((rows[i],i,()) for i in sorted(roots))
            while queue:
                t,i,w=queue.popleft()
                if not space.extend(t):continue
                yield t,i,w
                for a in sorted(A):
                    if dot(t,a):
                        queue.append((t^rows[a],i,(('T',a),)+w))
        C=Basis()
        self.scan=list(orbit(H,C))
        self.c=len(C)
        M=C.copy()
        self.rest=[(t,w+(('F',g),('F',g))+w[::-1]) for t,g,w in orbit(G,M)]
        # The distance order ensures all shorter rows are known to be
        # zero when a new trial is made on the all-zero branch.
        L=C.copy()
        self.trials=[]
        todo=deque((h,h,()) for h in self.H)
        seen=set(self.H)
        while todo:
            r,h,w=todo.popleft()
            if L.extend(rows[r]):self.trials.append((rows[r],h,w))
            for a in sorted((A|G)-seen):
                if dot(rows[r],a):
                    seen.add(a)
                    todo.append((a,h,(('T' if a in A else 'F',a),)+w))
        self.b,self.k=len(L),len(M)-len(L)
        assert self.b==len(self.plan.lit) and self.k==len(self.plan.extra)
        # Choose complementary tests for each possible first successful trial.
        self.completions=[]
        E=C.copy()
        for i in range(1+len(self.trials)):
            if i:assert E.extend(self.trials[i-1][0])
            B=E.copy()
            self.completions.append([w for t,w in self.rest if B.extend(t)])
            assert len(B)==len(M)

    def controller(self,r):
        """Yield a copy index and its next action. Send back all probe bits.
        An action of None requests just the initial observation."""
        assert r>=1
        j=0
        def ask(w,h):
            answer=yield j,None
            for move in w:answer=yield j,move
            bit=answer[self.H.index(h)]
            for move in reversed(w):yield j,move
            return bit
        witness=None
        for _,h,w in self.scan:
            if (yield from ask(w,h)):witness=(w,h)
        used=0
        if witness is None:
            for _,h,w in self.trials:
                used+=1
                if (yield from ask(w,h)):
                    witness=(w,h)
                    break
                j+=1
                if j==r:return
        if witness is None:return
        for w in self.completions[used]:
            for move in w:yield j,move
            if not (yield from ask(*witness)):
                j+=1
                if j==r:return

    def tape(self,x,r,loss_report=None):
        states=[x]*r
        p=self.controller(r)
        found=set()
        transcript=[]
        answer=None
        while True:
            try:j,move=p.send(answer)
            except StopIteration:return tuple(transcript)
            if j not in found:
                found.add(j)
                transcript.append((j,tuple(dot(row(self.D,h),states[j]) for h in self.H)))
            if move:
                old=states[j]
                states[j]=run(self.D,old,[move])
                if old and not states[j] and loss_report is not None:loss_report.add(j)
            answer=tuple(dot(row(self.D,h),states[j]) for h in self.H)
            if move:transcript.append((j,answer))

