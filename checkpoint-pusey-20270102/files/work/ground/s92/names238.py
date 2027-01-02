def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:100]); return s.replace(a,b)
s=open('checks/NoSign.lean',encoding='utf8').read()
s=r(s,"theorem one_set_only {S : Type}","""/-- (the Maldacena session) If the things at a place act before and after the turn within the place, the second act undoes the first. So they must act once in each cycle, and not whenever they can. -/
theorem twice_undoes {S : Type} (A C : S → S) (c : ∀ s, C (C s) = s) (blind : ∀ s, C (A s) = A (C s)) (s : S) : C (A (C s)) = A s := by rw [blind, c]
/-- **No frame that all share.** Let each place use names of its own: `n p` renames what is at place p. If the act does not see any such renaming, then acting by the own names is acting. -/
theorem own_names {P S : Type} (n back : P → S → S) (C : S → S) (nb : ∀ p s, back p (n p s) = s) (blind : ∀ p s, C (n p s) = n p (C s)) (p : P) (s : S) : back p (C (n p s)) = C s := by rw [blind, nb]
theorem one_set_only {S : Type}""")
s=s.rstrip('\n')+"\n#print axioms NoSign.twice_undoes\n#print axioms NoSign.own_names\n"; open('checks/NoSign.lean','w',encoding='utf8').write(s)
p=open('checks/NoSignScan.py',encoding='utf8').read().rstrip('\n')
p=r(p,"3. One set of links left out. 4. The law run backwards.\"\"\"","3. One set of links left out. 4. The law run backwards. 5. Names of its own at each place, and seats named by chance: does the act see it? 6. The things at a place act before and after the turn within the place (5 and 6 after the Maldacena session)\"\"\"")
p+='''
for nm,n,e,L in (('pair',2,[(0,1)],24),('row of three',3,[(0,1),(1,2)],12)):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; K=[tuple(int(a)%2 for a in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; O=(V@G@V.T)[:m,:m]%2; add=lambda i,j: ix[tuple((a+b)%2 for a,b in zip(K[i],K[j]))]
    ren=[q for q in itertools.permutations(range(m)) if all(O[q[i],q[j]]==O[i,j] for i in range(m) for j in range(i)) and all(q[add(i,j)]==add(q[i],q[j]) for i in range(m) for j in range(i) if O[i,j])]
    T=np.array([sum((((s>>k)&1)<<(q[k]+m*((f>>k)&1)))|(((s>>(k+m))&1)<<(q[k]+m*(1-((f>>k)&1)))) for k in range(m)) for q in ren for f in range(1<<m)]); inv=np.argsort(T,1)
    print('5. %s: %d namings of the rows and seats at a place; the act sees none of them: %s'%(nm,len(T),yes(all((act[t]==t[act]).all() for t in T))))
    x=rng.integers(0,1<<N,(L,)*n); y=x.copy(); own=rng.integers(0,len(T),(L,)*n); same=True
    for _ in range(100): x=second(first(act[x],m),V,m); y=inv[own,act[T[own,y]]]; y=second(first(y,m),V,m); same&=(x==y).all()
    print('5. %s: each place with names of its own, by chance, 100 beats: the same crowd: %s'%(nm,yes(same)))
    x0=rng.integers(0,1<<N,(L,)*n); x=x0.copy(); y=x0.copy()
    for _ in range(50): x=second(act[first(act[x],m)],V,m); y=second(first(y,m),V,m)
    print('6. %s: acting before and after the turn within the place, 50 beats, is no act at all: %s'%(nm,yes((x==y).all())))
'''
open('checks/NoSignScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("The row of a meaning is the same one at every place: one frame for all. With the start come the directions.","With the start come the directions.")
rep("  - *Run backwards it is the same law* (`backwards`).","""  - *No frame that all share.* Step 226 had to say that x at one place is the same step as x at every other. That falls away. The act names nothing, and it sees no seat. So each place may have names of its own for its rows and seats, and the crowd is the same (`own_names`). [all namings: 48 for a pair, 1,536 for a row of three; crowds with names by chance at each place, same scan] What must hold is only that along each row the turns within a place and between places alternate. (For the seats: the Maldacena session, in its review.)
  - *Once in each cycle.* The things at a place must act once between two turns of its links, and not whenever they can. If they act before and after the turn within the place, the second act undoes the first (`twice_undoes`), and it is as if there were no act. In the runs above a place that has acted waits till its links have. (The Maldacena session's review.)
  - *Run backwards it is the same law* (`backwards`).""")
rep("    2. That a place and its links take turns, and which set of links is first.","    2. That a place and its links take turns, each once in a cycle, and which set of links is first.")
rep("    - *The act at a place sees the seats.* Then it reads what stands for the sign, and the law run backwards is another. That is the price of the cure in step 234.","    - *The act at a place sees the seats.* Then it reads what stands for the sign, and the law run backwards is another. All places must then agree on their names. That is the price of the cure in step 234.")
rep("[Mine: the question, the seat for the sign, the three acts.","[Mine: the question, the seat for the sign, the three acts. That seats may be named by chance and that an act done twice is lost are the Maldacena session's, which has also rebuilt the crowd and found it the same, seat for seat, with the sound and the sums of step 230.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"no beat that all share is needed, only that a place and its links take turns;","no beat that all share is needed, only that a place and its links take turns, each once in a cycle, and no frame that all share, for each place may have names of its own;"); t=r(t,"backwards, one_set_only, either_order, link_is_at);","backwards, twice_undoes, own_names, one_set_only, either_order, link_is_at);")
open('STATUS.tsv','w',encoding='utf8').write(t)
