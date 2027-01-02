def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:100]); return s.replace(a,b)
s=open('checks/NoSign.lean',encoding='utf8').read()
s=r(s,"inductive Kind | x | y | z\n","""/-- which set goes first is only a name: to begin with B is the same as to begin with A, with the two seats of each place renamed before and after -/
theorem first_is_a_name (s : Int) : A (B s) = A (B (A (A s))) := by rw [A_back]
inductive Kind | x | y | z
""")
s=s.rstrip('\n')+"\n#print axioms NoSign.first_is_a_name\n"; open('checks/NoSign.lean','w',encoding='utf8').write(s)
p=open('checks/NoSignScan.py',encoding='utf8').read().rstrip('\n')
p=r(p,"(5 and 6 after the Maldacena session)\"\"\"","(5 and 6 after the Maldacena session) 7. Each row picks for itself which of its two sets of links goes first (after the Ellis session)\"\"\"")
p+='''
for nm,n,e,L in (('pair',2,[(0,1)],24),('row of three',3,[(0,1),(1,2)],12)):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; ax=tuple(range(n)); num=np.arange(L**n).reshape((L,)*n); other=np.zeros((L,)*n,int)      # bit k: the row of meaning k here begins with the second set
    for k in range(m):
        i=num.copy()
        for _ in range(L): i=np.minimum(i,np.roll(i,tuple(V[k]),ax))
        other|=rng.integers(0,2,L**n)[i]<<k
    M=other|(other<<m); mix=lambda a,b:(a&~M)|(b&M); x0=rng.integers(0,1<<N,(L,)*n); x=mix(x0,first(x0,m)); y=x0.copy(); same=True      # x: every row begins with the first set, seats renamed on the rows that do not in y
    for _ in range(100): x=second(first(act[x],m),V,m); z=act[y]; z=mix(first(z,m),second(z,V,m)); y=mix(second(z,V,m),first(z,m)); same&=(mix(x,first(x,m))==y).all()
    print('7. %s: each row begins with the set it picks, by chance, 100 beats: the same crowd, seats renamed on those rows: %s'%(nm,yes(same)))
'''
open('checks/NoSignScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("The sign has gone from the thing to the place where it is. What that buys","The sign has gone from the thing to two others: the seat where it is, and which link of the row went first. Turn that order round, and all go the other way. So it is not gone from the world, but it is gone from the law and from what things mean. (The Ellis session; it fits step 26a, where a sign comes from the order of an act.) What that buys")
i=c.index("  - *What is still supplied, for a round wave of crowding in two directions or three, in full:*"); j=c.index("    Beside these only the register's turn is used.",i)
c=c[:i]+"""  - *Taking turns is an order, and it can stand in the start.* (The Ellis session's review.) At a seat two links end, the one within the place and the one to the next. By step 176 both are ready, and they share a seat, so they are other to each other. "All of it" would fire both. That the one goes and then the other is neither in decision 1 nor in step 176. But the law need not say it again and again. Put in once, at the start of each row, which of its two sets of links goes first. After that the waiting keeps it so by itself, as in the forty-third Ellis run. And each row may pick for itself: to begin with the other set only renames the two seats at each place (`first_is_a_name`), and the crowd is the same. [rows that pick by chance, same scan]
  - *What is still supplied, for a round wave of crowding in two directions or three, in full:*
    - *In the start:* one row for each meaning through each place, with two seats on it, and so a net that is chosen. With it come the directions. On each row, that one set of links goes first, no matter which. A crowd in the seats, by chance, and at most one in each. That there is never more than one is then kept by itself, for each act changes over what is in seats.
    - *In the law:* that a place and its links wait for each other, so that each acts once in a cycle. That what is turned gives way to what it becomes (F18); by decision 2 its makers stay. That the number and the whole at a place go before \"all of it\" (step 234).
""".replace('\\"','"')+c[j:]
rep("Now it is four: a start, turns taken, that things give way, and what goes before \"all of it\". The start is the largest, for the rows and where they cross are in it.","Now it is a start, and three things in the law: waiting for each other, that things give way, and what goes before \"all of it\". The start is the largest, for the rows, the seats, where they cross and which link goes first are in it.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"even_goes_on, odd_goes_back, other_way_round,","even_goes_on, odd_goes_back, other_way_round, first_is_a_name,"); t=r(t,"\tthe start of crossing rows, that a place and its links take turns, that what is turned gives way,","\tthe start (crossing rows with two seats at a place, on each row that one set of links goes first, a chance crowd), that a place and its links wait for each other, that what is turned gives way,")
open('STATUS.tsv','w',encoding='utf8').write(t)
