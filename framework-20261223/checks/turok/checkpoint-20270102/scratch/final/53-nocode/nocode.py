"""A pattern has no code if the all-ones word, which every doubly even self-dual code contains, sits next to a weight-4 word:
1 + t has weight 48 - wt(t) for every block word t, so the code then holds a word of weight 48 - max wt(T).  max wt(T) leaves
uncovered: 2 places per d_2k block with k odd (its words use an even number of pairs), 3 per e7 block (its words have weight 4),
0 per d block with k even and per e8 block, and every free place.  If that total is below 8, the complement of the heaviest
block word has weight 4 (or less) and is not a block word: no code exists."""
P=['d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d8+d8+d10','d4+d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d4+d8+d8+d10','d6+d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d6+d8+d8+d10',
   'd4+d4+d4+d8+e7+e7+e7+e7','d4+d6+d6+d10+d10+d10','d4+d4+d8+e7+e7+e7+e7','d6+d6+d10+d10+d10','d4+d4+e8+d10+d10+d10','d4+d6+d6+d6+d12+d14','d4+e8+d10+d10+d10','d6+d6+d6+d12+d14']
for p in P:
    b=p.split('+'); free=48-sum(7 if x=='e7' else 8 if x=='e8' else int(x[1:]) for x in b)
    gap=sum(2 for x in b if x.startswith('d') and (int(x[1:])//2)%2==1)+3*sum(1 for x in b if x=='e7')+free
    print('%-28s free %2d  uncovered by the heaviest block word: %2d  -> %s'%(p,free,gap,'no code (a weight-4 word outside the blocks)' if gap<8 else 'not ruled out by this'))
