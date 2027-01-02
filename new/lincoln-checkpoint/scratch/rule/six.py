exec(open('/tmp/claude-0/s/717049487620/scratchpad/rule/rule.py').read().split("if __name__")[0])
D=table(4,[(0,1),(2,3)]); print('two silent pairs, the six things of the pairs:',search(4,D,tuple(sorted(set().union(*triples(4,D,[(0,1),(2,3)])))),10**6),'= 5*5')
D=table(2,[]); print('two silent start items, all three things:',search(2,D,(1,2,3),10**6),'of 8')
D=table(2,[(0,1)]); print('one pair: a,b,a+b',search(2,D,(1,2,3),10**6),'of 8 | only two of them',[search(2,D,q,10**6)[0] for q in ((1,2),(1,3),(2,3))],'of 4')
