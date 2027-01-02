def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/SixWaysScan.py'; s=open(p,encoding='utf8').read()
s=r(s,"print('3. the same things by odd and even, another choice of start: the corners of a cube, and arms 1 2 4 (after the sixty-first Ellis run)')","print('3. the same things by odd and even, another choice of start: the corners of a cube, and arms 1 2 4 (after the sixty-first Ellis run). In whole numbers with minus on every link; then with other signs on the links of the cube (after the Ellis and Maldacena sessions, step 192)')")
a="    m=made(A,False); print('  %s: by odd and even %d things; in whole numbers %s'%(nm,made(A,True),m if m<5000 else 'more than 5000, stopped'))\n"
s=r(s,a,a+'''links=[(a,a^(1<<k)) for a in range(8) for k in range(3) if a<a^(1<<k)]; faces=[(a,a^p,a^p^q,a^q) for p,q in ((1,2),(2,4),(1,4)) for a in range(8) if not a&p and not a&q]
at={e:i for i,e in enumerate(links)}; good=[]
for sg in itertools.product((1,-1),repeat=12):      # 1 stands for minus in the form, as in `net`
    B=np.zeros((8,8),int)
    for (i,j),x in zip(links,sg): B[i,j]=B[j,i]=x
    if np.linalg.eigvalsh(B)[-1]<2-1e-9 and np.linalg.eigvalsh(B)[0]>-2+1e-9: good.append(sg)
odd=lambda sg:all(sum(sg[at[tuple(sorted((f[i],f[(i+1)%4])))]]==-1 for i in range(4))%2 for f in faces)
B=np.zeros((8,8),int)
for (i,j),x in zip(links,good[0]): B[i,j]=B[j,i]=x
print('  the cube, 4096 ways to put signs on its links: %d in which it comes back; an odd number of pluses round every face in %d of them, and in %d of the others; things made with one such: %d'%(len(good),sum(map(odd,good)),sum(map(odd,itertools.product((1,-1),repeat=12)))-sum(map(odd,good)),made(B,False)))
''')
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
i=c.index("  - *The signs hang on which items one starts from.*"); j=c.index("    - *How many directions there are* is how many independent items",i)
c=c[:i]+"""  - *With more than one pair the signs have to be put on the links.* By odd and even the eight corners of a cube and a row with one branch, arms of 1, 2 and 4, are the same 120 things, chosen differently (sixty-first Ellis run). In whole numbers each link has a sign. On a start without loops it makes no difference which, for x and −x can change places. On a loop it does.
    - With minus on every link the row gives 240 things and comes back, and the cube has no end: more than 5,000 were made.
    - With an odd number of pluses round every face the cube too gives 240 and comes back. Of the 4,096 ways to put signs on its links just 128 come back, and they are these. [all computed, same scan; found by the Ellis and Maldacena sessions, step 192, which has it in Lean]
    - So the first form of this point was wrong. It said that the signs hang on which items one starts from. What is put in is whole numbers, 2 for a thing with itself, and that it comes back. Then the signs are fixed, but for the change of x and −x (step 192). These 240 are the roots of E₈.
    - For one pair nothing has to be chosen. Start from any two of x, y, x + y: with signs so that the third is their sum, it is the same six, up to which way is called plus. [plain]
    - *A large net can not have such signs.* On a net of cubes without end each place has six neighbours. Then for any signs some wave has at least √6, and that is more than 2. So the things have no end. [the Ellis session, on paper] So the ways must come from a small part, here one pair, and the places from the going on. The two must be kept apart.
"""+c[j:]
c=r(c,"That is the same for every choice of items that makes the same things (step 56).","That is the same for every choice of items that makes the same things (step 56). How many directions a drawn net has is another matter, and the register does not say it (run 61).")
c=r(c,"and with more than one pair the items they are counted from.","and with more than one pair that the whole-number things come back.")
open('CHAIN.md','w',encoding='utf8').write(c)
