"""A place that keeps a record by itself has three directions at least (CHAIN step 618). Agent-written, Jan 2, 2027. Proof: PlaceKeeps.lean.
One place of the net of step 490 in d directions, with its 2 d links, and all sets of steps there, as the words of step 602.
1. For d = 1 to 4: is "other" between two sets what the count |A| |B| - |A and B| says? How many different sets can be silent to each other, no one of them made up of the rest? Is there a record: one act other to three different things that are silent to each other?
2. How many sets have the charge 1, and how many if the charge is turned by the whole turn, all steps at the place? And is the whole turn made, by its charge?
3. For d = 3: which records are there, with the three things being to go straight through in each direction? Is there a record among the sets that are made, by the charge of steps and by the charge turned by the whole turn? And how many records and kinds of record are there in all, by how many steps are in the writer and in the three?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from StepWritesScan import Words
one=lambda x: bin(x).count('1')
def silent(n,oth): # greatest number of sets, silent to each other, none made up of the rest: add one after the other. All ways end at the same number if the whole is told apart, so one way is enough; it is checked with three
    best=[]
    for order in (range(1,1<<n),reversed(range(1,1<<n)),sorted(range(1,1<<n),key=lambda x:(one(x)%2,x))):
        span={0}; k=0; B=[]
        for x in order:
            if x not in span and all(not oth(x,b) for b in B): B.append(x); span|={x^y for y in span}; k+=1
        best.append(k)
    return sorted(set(best))
if __name__=='__main__':
    for d in (1,2,3,4):
        n=2*d; w=Words(n+1,[(0,i) for i in range(1,n+1)]); word=[0]*(1<<n)
        for a in range(1,1<<n):
            e=a.bit_length()-1; word[a]=word[a^(1<<e)]^w.step(e)
        oth=lambda a,b: (one(a)*one(b)-one(a&b))&1; ok=all(w.other(word[a],word[b])==oth(a,b) for a in range(1<<n) for b in range(1<<n)) if n<8 else all(w.other(word[a],word[b])==oth(a,b) for a in range(0,1<<n,3) for b in range(0,1<<n,5)); rec=None; S=range(1,1<<n)
        for c in S:
            N=[a for a in S if oth(a,c)]
            rec=next(((c,a,b,x) for a,b in itertools.combinations(N,2) if not oth(a,b) for x in N if x>b and not oth(a,x) and not oth(b,x)),None)
            if rec: break
        ch=lambda a: one(a)*(one(a)+1)//2%2; t=(1<<n)-1; print('1.',d,'direction(s),',n,'links : the count is right',ok,'; most sets silent to each other',silent(n,oth),'; a record',rec is not None); print('2.   sets',t,', with the charge 1',sum(ch(a) for a in S),', turned by the whole turn',sum(ch(a)^oth(a,t) for a in S),', the whole turn has the charge',ch(t))
    oth=lambda a,b: (one(a)*one(b)-one(a&b))&1; go=(9,18,36); C=[c for c in range(1,64) if all(oth(c,g) for g in go)]; print('3. writers of the three straight goings',len(C),', by how many steps',{k:sum(one(c)==k for c in C) for k in sorted({one(c) for c in C})}); kinds={}
    for c in range(1,64):
        N=[a for a in range(1,64) if oth(a,c)]
        for a,b,x in itertools.combinations(N,3):
            if not (oth(a,b) or oth(a,x) or oth(b,x)): z=(one(c),tuple(sorted(map(one,(a,b,x))))); kinds[z]=kinds.get(z,0)+1
    for nm,T in (('with the charge 1',[a for a in range(1,64) if one(a)*(one(a)+1)//2%2]),('turned by the whole turn',[a for a in range(1,64) if one(a)*(one(a)+1)//2%2^oth(a,63)])): print('   the',len(T),nm,', by how many steps',{k:sum(one(a)==k for a in T) for k in range(1,7)},', a record with its act and its three things among them',any(not (oth(a,b) or oth(a,x) or oth(b,x)) for c in T for a,b,x in itertools.combinations([a for a in T if oth(a,c)],3)))
    print('   all records',sum(kinds.values()),', kinds (steps in the writer, steps in the three)',len(kinds))
